import 'package:flutter_test/flutter_test.dart';
import 'package:media_tracking/data/database.dart';
import 'package:media_tracking/data/export.dart';
import 'package:media_tracking/data/library_repository.dart';
import 'package:media_tracking/domain/library_entry.dart';
import 'package:media_tracking/domain/models.dart';

import 'support/fixtures.dart';

void main() {
  late LibraryRepository repo;
  late TestClock clock;

  setUp(() => (repo, clock) = testRepository());
  tearDown(() => repo.db.close());

  Future<List<LibraryEntry>> library() => repo.watchLibrary().first;
  Future<LibraryEntry> only() async => (await library()).single;
  Future<List<EpisodeView>> episodes(int id) =>
      repo.watchEpisodes('tv:$id').first;
  Future<EpisodeRow> episode(int id, int season, int number) async =>
      (await episodes(id))
          .firstWhere(
            (e) => e.episode.season == season && e.episode.number == number,
          )
          .episode;

  test('marking an episode starts the series and moves next on', () async {
    await repo.cacheDetails(series(1, seasons: [3, 2]));
    await repo.watchEpisode(await episode(1, 1, 1));
    final entry = await only();
    expect(entry.item.status, WatchStatus.watching);
    expect(entry.nextEpisode!.id, 'tv:1:s1:e2');
    expect((entry.watchedEpisodes, entry.totalEpisodes), (1, 5));
    expect((entry.nextSeasonWatched, entry.nextSeasonTotal), (1, 3));
    expect(entry.remainingMinutes, 200);
  });

  test('next episode follows the furthest watched, then fills gaps', () async {
    await repo.cacheDetails(series(1, seasons: [3]));
    await repo.watchEpisode(await episode(1, 1, 2));
    expect((await only()).nextEpisode!.number, 3);
    await repo.watchEpisode(await episode(1, 1, 3));
    expect((await only()).nextEpisode!.number, 1);
  });

  test('watched up to here covers earlier seasons and can be undone', () async {
    await repo.cacheDetails(series(1, seasons: [3, 3], specials: 2));
    await repo.watchEpisode(await episode(1, 1, 1));
    final undo = await repo.watchUpTo(await episode(1, 2, 2));
    expect((await only()).watchedEpisodes, 5);
    final watches = (await episodes(1)).where((e) => e.watched).toList();
    expect(watches.every((e) => e.episode.season > 0), isTrue);
    // Only the episode the user tapped (and the earlier one) are dated.
    expect(watches.where((e) => e.watch!.watchedAt != null), hasLength(2));

    await undo();
    expect((await only()).watchedEpisodes, 1);
    expect((await only()).nextEpisode!.id, 'tv:1:s1:e2');
  });

  test('undoing the first episode takes the title out again', () async {
    await repo.cacheDetails(series(1));
    final undo = await repo.watchEpisode(await episode(1, 1, 1));
    await undo();
    expect(await library(), isEmpty);
    expect(await repo.watchActivity().first, isEmpty);
  });

  test(
    'the last episode finishes an ended series, not a running one',
    () async {
      await repo.cacheDetails(series(1, ended: true));
      await repo.cacheDetails(series(2));
      await repo.watchUpTo(await episode(1, 1, 3));
      await repo.watchUpTo(await episode(2, 1, 3));
      final byId = {for (final e in await library()) e.title.id: e.item};
      expect(byId['tv:1']!.status, WatchStatus.completed);
      expect(byId['tv:1']!.finishedAt, isNotNull);
      expect(byId['tv:2']!.status, WatchStatus.watching);

      await repo.unwatchEpisode(await episode(1, 1, 3));
      final reopened = (await library()).firstWhere(
        (e) => e.title.id == 'tv:1',
      );
      expect(reopened.item.status, WatchStatus.watching);
      expect(reopened.item.finishedAt, isNull);
    },
  );

  test('unaired episodes are never next or bulk-marked', () async {
    await repo.cacheDetails(series(1, seasons: [4], unaired: 2));
    await repo.setStatus('tv:1', WatchStatus.completed);
    final entry = await only();
    expect((entry.watchedEpisodes, entry.airedEpisodes), (2, 2));
    expect(entry.nextEpisode, isNull);

    clock.now = DateTime(2026, 12, 24, 9);
    expect((await only()).nextEpisode!.number, 3);
  });

  test('a movie added as completed has no assumed date', () async {
    await repo.cacheDetails(movie(1));
    await repo.cacheDetails(movie(2));
    await repo.setStatus('movie:1', WatchStatus.completed);
    await repo.setStatus('movie:2', WatchStatus.watchlist);
    await repo.setStatus('movie:2', WatchStatus.completed);
    expect((await repo.watchMovieWatch('movie:1').first)!.watchedAt, isNull);
    expect((await repo.watchMovieWatch('movie:2').first)!.watchedAt, isNotNull);
    final second = (await library()).firstWhere((e) => e.title.id == 'movie:2');
    expect(second.item.wasOnWatchlist, isTrue);
  });

  test('removing a title keeps nothing, and undo brings it all back', () async {
    await repo.cacheDetails(series(1));
    await repo.watchEpisode(await episode(1, 1, 1));
    await repo.setRating('tv:1', 4.5);
    final undo = await repo.remove('tv:1');
    expect(await library(), isEmpty);
    await undo();
    final entry = await only();
    expect((entry.item.rating, entry.watchedEpisodes), (4.5, 1));
  });

  test('a title added again starts fresh, and dates can be cleared', () async {
    await repo.cacheDetails(movie(1));
    await repo.setStatus('movie:1', WatchStatus.watchlist);
    await repo.setStatus('movie:1', WatchStatus.completed);
    await repo.setRating('movie:1', 5);
    final watch = (await repo.watchMovieWatch('movie:1').first)!;
    await repo.setMovieDate(watch, null);
    expect((await repo.watchMovieWatch('movie:1').first)!.watchedAt, isNull);
    expect((await only()).item.finishedAt, isNull);

    await repo.remove('movie:1');
    await repo.setStatus('movie:1', WatchStatus.watchlist);
    expect((await only()).item.rating, isNull);
    expect((await only()).item.wasOnWatchlist, isTrue);
  });

  test('refreshing keeps watched episodes the source dropped', () async {
    await repo.cacheDetails(series(1, seasons: [3]));
    await repo.watchEpisode(await episode(1, 1, 3));
    await repo.cacheDetails(series(1, seasons: [1]));
    expect((await episodes(1)).map((e) => e.episode.number), [1, 3]);
  });

  test(
    'calendar groups library titles by day and skips dropped ones',
    () async {
      await repo.cacheDetails(series(1, name: 'A', seasons: [4], unaired: 2));
      await repo.cacheDetails(series(2, name: 'B', seasons: [4], unaired: 2));
      await repo.cacheDetails(movie(3, name: 'C', releaseDate: '2026-12-25'));
      await repo.cacheDetails(movie(4, name: 'D', releaseDate: '2026-12-25'));
      await repo.setStatus('tv:1', WatchStatus.watching);
      await repo.setStatus('tv:2', WatchStatus.dropped);
      await repo.setStatus('movie:3', WatchStatus.watchlist);
      final items = await repo.watchCalendar().first;
      expect(
        [for (final i in items) (i.date, i.title.name, i.episodes.length)],
        [
          ('2026-12-24', 'A', 1),
          ('2026-12-25', 'A', 1),
          ('2026-12-25', 'C', 0),
        ],
      );
    },
  );

  test('episodes use the only service, then the last one used', () async {
    await repo.cacheDetails(series(1));
    await repo.putService('Netflix');
    await repo.watchEpisode(await episode(1, 1, 1));
    await repo.putService('Prime Video');
    await repo.watchEpisode(await episode(1, 1, 2));
    expect((await repo.watchActivity().first).map((a) => a.service).toSet(), {
      'Netflix',
    });
  });

  test('undo takes back only the trophies the action earned', () async {
    await repo.cacheDetails(series(1));
    await repo.cacheDetails(movie(2));
    await repo.setStatus('movie:2', WatchStatus.completed);
    expect(await repo.awardBadges(), isNotEmpty);
    final before = await repo.watchBadges().first;

    final undo = await repo.watchSeason('tv:1', 1);
    // Nothing is awarded twice.
    expect((await repo.awardBadges()).intersection(before), isEmpty);
    await undo();
    expect(await repo.awardBadges(), isEmpty);
    expect(await repo.watchBadges().first, before);
  });

  test('stale titles depend on whether the series is still running', () async {
    await repo.cacheDetails(series(1));
    await repo.cacheDetails(series(2, ended: true));
    await repo.setStatus('tv:1', WatchStatus.watching);
    await repo.setStatus('tv:2', WatchStatus.watching);
    clock.now = testNow.add(const Duration(days: 2));
    expect(await repo.staleTitles(), ['tv:1']);
    clock.now = testNow.add(const Duration(days: 8));
    expect(await repo.staleTitles(), hasLength(2));
  });

  test('a 1,500 episode show stays fast', () async {
    await repo.cacheDetails(series(1, seasons: [500, 500, 500]));
    final target = await episode(1, 3, 500);
    final timer = Stopwatch()..start();
    await repo.watchUpTo(target);
    await library();
    await episodes(1);
    expect(timer.elapsedMilliseconds, lessThan(1000));
    expect((await only()).watchedEpisodes, 1500);
  });

  test('export has every watched episode and escapes text', () async {
    await repo.cacheDetails(series(1, name: 'Yes, "Chef"'));
    await repo.cacheDetails(movie(2));
    await repo.watchUpTo(await episode(1, 1, 2));
    await repo.setNotes('tv:1', '=SUM(A1)');
    await repo.setStatus('movie:2', WatchStatus.watchlist);
    final rows = await repo.exportRows();
    final csv = exportCsv(rows).trim().split('\r\n');
    expect(csv, hasLength(1 + 2 + 1));
    expect(csv[1], contains('"Yes, ""Chef"""'));
    expect(csv[1], contains("'=SUM(A1)"));
    expect(exportJson(rows), contains('"status": "watchlist"'));
  });
}
