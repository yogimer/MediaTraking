import 'dart:convert';

import 'package:drift/drift.dart';

import '../domain/library_entry.dart';
import '../domain/models.dart';
import '../domain/progress.dart';
import 'database.dart';

/// Puts a title back the way it was before an action.
typedef Undo = Future<void> Function();

class EpisodeView {
  const EpisodeView(this.episode, this.watch);
  final EpisodeRow episode;
  final EpisodeWatch? watch;
  bool get watched => watch != null;
}

class CalendarItem {
  const CalendarItem({
    required this.title,
    required this.date,
    required this.episodes,
  });
  final TitleRow title;
  final String date;

  /// Empty for a movie release.
  final List<EpisodeRow> episodes;
}

/// All reads and writes of the user's library. Works fully offline.
///
/// Rows are upserted with `toCompanion(false)`: Drift leaves null fields out of a
/// plain data class, so a cleared date or rating would keep its old value.
class LibraryRepository {
  LibraryRepository(this.db, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final AppDatabase db;
  final DateTime Function() _clock;

  int get _now => _clock().millisecondsSinceEpoch;
  String get _today => isoDay(_clock());

  // --- Cached title data ---

  static String episodeId(String titleId, int season, int number) =>
      '$titleId:s$season:e$number';

  static int _ord(int season, int number) => season * 100000 + number;

  Future<void> cacheDetails(TitleDetails d) => db.transaction(() async {
    final s = d.summary;
    await db
        .into(db.titles)
        .insertOnConflictUpdate(
          TitlesCompanion.insert(
            id: s.id,
            type: s.type,
            name: s.name,
            year: Value(s.year),
            overview: Value(s.overview),
            genres: Value(d.genres.join('|')),
            runtime: Value(d.runtime),
            posterPath: Value(s.posterPath),
            backdropPath: Value(d.backdropPath),
            releaseDate: Value(d.releaseDate),
            trailerUrl: Value(d.trailerUrl),
            ended: Value(d.ended),
            castJson: Value(jsonEncode([for (final c in d.cast) c.toJson()])),
            fetchedAt: _now,
          ),
        );
    if (d.episodes.isEmpty) return;
    // Drop episodes the source removed, but never ones the user watched.
    final stale = await db
        .customSelect(
          'SELECT id FROM episodes WHERE title_id = ?1 AND id NOT IN '
          '(SELECT episode_id FROM episode_watches WHERE title_id = ?1 AND deleted = 0)',
          variables: [Variable(s.id)],
        )
        .get();
    final fresh = {
      for (final e in d.episodes) episodeId(s.id, e.season, e.number),
    };
    await db.batch((b) {
      for (final row in stale) {
        final id = row.read<String>('id');
        if (!fresh.contains(id)) {
          b.deleteWhere(db.episodes, (t) => t.id.equals(id));
        }
      }
      b.insertAllOnConflictUpdate(db.episodes, [
        for (final e in d.episodes)
          EpisodesCompanion.insert(
            id: episodeId(s.id, e.season, e.number),
            titleId: s.id,
            season: e.season,
            number: e.number,
            ord: _ord(e.season, e.number),
            name: e.name,
            airDate: Value(e.airDate),
            runtime: Value(e.runtime),
            overview: Value(e.overview),
            stillPath: Value(e.stillPath),
          ),
      ]);
    });
  });

  Stream<TitleRow?> watchTitle(String id) =>
      (db.select(db.titles)..where((t) => t.id.equals(id))).watchSingleOrNull();

  Future<TitleRow?> title(String id) =>
      (db.select(db.titles)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Library titles whose cached details are old enough to fetch again: a day
  /// for running series, a week for everything else.
  Future<List<String>> staleTitles() async {
    final day = const Duration(days: 1).inMilliseconds;
    final rows = await db
        .customSelect(
          'SELECT t.id FROM titles t JOIN library_items l ON l.title_id = t.id '
          "WHERE l.deleted = 0 AND l.status != 'dropped' AND t.fetched_at < "
          "CASE WHEN t.type = 'series' AND t.ended = 0 THEN ?1 ELSE ?2 END "
          'ORDER BY l.last_activity_at DESC LIMIT 60',
          variables: [Variable(_now - day), Variable(_now - 7 * day)],
        )
        .get();
    return [for (final r in rows) r.read<String>('id')];
  }

  /// Makes every cached title count as old, after the title source changed.
  Future<void> expireTitles() =>
      db.update(db.titles).write(const TitlesCompanion(fetchedAt: Value(0)));

  // --- Reads ---

  Stream<List<LibraryEntry>> watchLibrary() => _library().watch();

  Selectable<LibraryEntry> _library() {
    const aired = 'e.air_date IS NOT NULL AND e.air_date <= ?1';
    const unwatched =
        'NOT EXISTS (SELECT 1 FROM episode_watches w WHERE w.episode_id = e.id AND w.deleted = 0)';
    return db
        .customSelect(
          '''
WITH agg AS (
  SELECT e.title_id, COUNT(*) AS total,
    SUM(CASE WHEN $aired THEN 1 ELSE 0 END) AS aired,
    COUNT(w.episode_id) AS watched,
    SUM(COALESCE(e.runtime, 0)) AS total_min,
    SUM(CASE WHEN w.episode_id IS NULL THEN 0 ELSE COALESCE(e.runtime, 0) END) AS watched_min,
    MAX(CASE WHEN w.episode_id IS NULL THEN 0 ELSE e.ord END) AS last_ord
  FROM episodes e
  LEFT JOIN episode_watches w ON w.episode_id = e.id AND w.deleted = 0
  WHERE e.season > 0 GROUP BY e.title_id
), lib AS (
  SELECT l.title_id AS tid, COALESCE(
    (SELECT e.id FROM episodes e WHERE e.title_id = l.title_id AND e.ord > agg.last_ord
      AND $aired AND $unwatched ORDER BY e.ord LIMIT 1),
    (SELECT e.id FROM episodes e WHERE e.title_id = l.title_id AND e.season > 0
      AND $aired AND $unwatched ORDER BY e.ord LIMIT 1)) AS next_id
  FROM library_items l LEFT JOIN agg ON agg.title_id = l.title_id
  WHERE l.deleted = 0
)
SELECT ${_cols('l', db.libraryItems)}, ${_cols('t', db.titles)}, ${_cols('n', db.episodes)},
  agg.total, agg.aired, agg.watched, agg.total_min, agg.watched_min,
  (SELECT COUNT(*) FROM episodes e WHERE e.title_id = n.title_id AND e.season = n.season) AS season_total,
  (SELECT COUNT(*) FROM episodes e WHERE e.title_id = n.title_id AND e.season = n.season AND NOT $unwatched) AS season_watched
FROM lib
JOIN library_items l ON l.title_id = lib.tid
JOIN titles t ON t.id = lib.tid
LEFT JOIN agg ON agg.title_id = lib.tid
LEFT JOIN episodes n ON n.id = lib.next_id
ORDER BY l.last_activity_at DESC, t.name
''',
          variables: [Variable(_today)],
          readsFrom: {
            db.libraryItems,
            db.titles,
            db.episodes,
            db.episodeWatches,
          },
        )
        .map(
          (r) => LibraryEntry(
            item: db.libraryItems.map(r.data, tablePrefix: 'l'),
            title: db.titles.map(r.data, tablePrefix: 't'),
            nextEpisode: r.data['n.id'] == null
                ? null
                : db.episodes.map(r.data, tablePrefix: 'n'),
            totalEpisodes: r.readNullable<int>('total') ?? 0,
            airedEpisodes: r.readNullable<int>('aired') ?? 0,
            watchedEpisodes: r.readNullable<int>('watched') ?? 0,
            totalMinutes: r.readNullable<int>('total_min') ?? 0,
            watchedMinutes: r.readNullable<int>('watched_min') ?? 0,
            nextSeasonTotal: r.read<int>('season_total'),
            nextSeasonWatched: r.read<int>('season_watched'),
          ),
        );
  }

  static String _cols(String alias, TableInfo<Table, Object?> table) => table
      .$columns
      .map((c) => '$alias.${c.name} AS "$alias.${c.name}"')
      .join(', ');

  Stream<List<EpisodeView>> watchEpisodes(String titleId) {
    final query =
        db.select(db.episodes).join([
            leftOuterJoin(
              db.episodeWatches,
              db.episodeWatches.episodeId.equalsExp(db.episodes.id) &
                  db.episodeWatches.deleted.equals(false),
            ),
          ])
          ..where(db.episodes.titleId.equals(titleId))
          ..orderBy([OrderingTerm(expression: db.episodes.ord)]);
    return query.watch().map(
      (rows) => [
        for (final r in rows)
          EpisodeView(
            r.readTable(db.episodes),
            r.readTableOrNull(db.episodeWatches),
          ),
      ],
    );
  }

  Stream<MovieWatch?> watchMovieWatch(String titleId) =>
      (db.select(db.movieWatches)
            ..where((t) => t.titleId.equals(titleId) & t.deleted.equals(false)))
          .watchSingleOrNull();

  Stream<List<Activity>> watchActivity() => _activity().watch();

  Selectable<Activity> _activity() => db
      .customSelect(
        '''
SELECT w.title_id, t.type, COALESCE(e.runtime, 0) AS minutes, w.watched_at, w.logged_at, w.service, w.plays, t.genres
FROM episode_watches w JOIN titles t ON t.id = w.title_id JOIN episodes e ON e.id = w.episode_id
WHERE w.deleted = 0
UNION ALL
SELECT w.title_id, t.type, COALESCE(t.runtime, 0), w.watched_at, w.logged_at, w.service, w.plays, t.genres
FROM movie_watches w JOIN titles t ON t.id = w.title_id
WHERE w.deleted = 0
''',
        readsFrom: {db.episodeWatches, db.movieWatches, db.titles, db.episodes},
      )
      .map(
        (r) => Activity(
          titleId: r.read('title_id'),
          type: MediaType.values.byName(r.read('type')),
          minutes: r.read('minutes'),
          watchedAt: switch (r.readNullable<int>('watched_at')) {
            final ms? => DateTime.fromMillisecondsSinceEpoch(ms),
            null => null,
          },
          loggedAt: DateTime.fromMillisecondsSinceEpoch(r.read('logged_at')),
          service: r.readNullable('service'),
          plays: r.read('plays'),
          genres: splitGenres(r.read('genres')),
        ),
      );

  /// Upcoming episodes and movie releases for library titles, by day.
  Stream<List<CalendarItem>> watchCalendar() {
    final rows = db
        .customSelect(
          '''
SELECT ${_cols('t', db.titles)}, ${_cols('e', db.episodes)}, COALESCE(e.air_date, t.release_date) AS day
FROM library_items l JOIN titles t ON t.id = l.title_id
LEFT JOIN episodes e ON e.title_id = t.id AND e.season > 0 AND e.air_date >= ?1
WHERE l.deleted = 0 AND l.status != 'dropped'
  AND ((t.type = 'series' AND e.id IS NOT NULL) OR (t.type = 'movie' AND t.release_date >= ?1))
ORDER BY day, t.name, e.ord
''',
          variables: [Variable(_today)],
          readsFrom: {db.libraryItems, db.titles, db.episodes},
        )
        .watch();
    return rows.map((rows) {
      final byKey = <(String, String), CalendarItem>{};
      for (final r in rows) {
        final title = db.titles.map(r.data, tablePrefix: 't');
        final day = r.read<String>('day');
        final item = byKey.putIfAbsent((
          day,
          title.id,
        ), () => CalendarItem(title: title, date: day, episodes: []));
        if (r.data['e.id'] != null) {
          item.episodes.add(db.episodes.map(r.data, tablePrefix: 'e'));
        }
      }
      return byKey.values.toList();
    });
  }

  // --- Library changes ---

  Future<LibraryItem?> _item(String titleId) =>
      (db.select(db.libraryItems)
            ..where((t) => t.titleId.equals(titleId) & t.deleted.equals(false)))
          .getSingleOrNull();

  /// Adds the title or moves it to [status]. Completing a title also marks it
  /// watched. The date is only assumed to be today when the title was already in
  /// the library, because someone adding an old favourite saw it long ago.
  Future<Undo> setStatus(
    String titleId,
    WatchStatus status, {
    String? service,
  }) => _undoable(titleId, () async {
    final existing = await _item(titleId);
    final completing =
        status == WatchStatus.completed &&
        existing?.status != WatchStatus.completed;
    await _putItem(
      titleId,
      status,
      existing,
      finishedAt: status != WatchStatus.completed
          ? null
          : completing && existing != null
          ? _now
          : existing?.finishedAt,
    );
    if (!completing) return;
    final title = await this.title(titleId);
    if (title?.type == MediaType.movie) {
      await _logMovie(
        titleId,
        watchedAt: existing == null ? null : _now,
        service: service,
      );
    } else {
      final missing = await _unwatchedAired(titleId);
      await _logEpisodes(missing, service: service);
    }
  });

  Future<Undo> remove(String titleId) => _undoable(titleId, () async {
    final gone = (updatedAt: Value(_now), deleted: const Value(true));
    await (db.update(
      db.libraryItems,
    )..where((t) => t.titleId.equals(titleId))).write(
      LibraryItemsCompanion(updatedAt: gone.updatedAt, deleted: gone.deleted),
    );
    await (db.update(
      db.episodeWatches,
    )..where((t) => t.titleId.equals(titleId))).write(
      EpisodeWatchesCompanion(updatedAt: gone.updatedAt, deleted: gone.deleted),
    );
    await (db.update(
      db.movieWatches,
    )..where((t) => t.titleId.equals(titleId))).write(
      MovieWatchesCompanion(updatedAt: gone.updatedAt, deleted: gone.deleted),
    );
  });

  Future<Undo> watchEpisode(EpisodeRow episode, {String? service}) =>
      _undoable(episode.titleId, () async {
        await _logEpisodes([episode], watchedAt: _now, service: service);
        await _syncSeriesStatus(episode.titleId);
      });

  Future<Undo> unwatchEpisode(EpisodeRow episode) =>
      _undoable(episode.titleId, () async {
        await (db.update(
          db.episodeWatches,
        )..where((t) => t.episodeId.equals(episode.id))).write(
          EpisodeWatchesCompanion(
            updatedAt: Value(_now),
            deleted: const Value(true),
          ),
        );
        await _syncSeriesStatus(episode.titleId);
      });

  /// Marks [episode] and everything before it, in all earlier seasons. Only
  /// [episode] is dated today, so catching up doesn't distort this month.
  Future<Undo> watchUpTo(EpisodeRow episode, {String? service}) =>
      _undoable(episode.titleId, () async {
        final earlier = (await _unwatchedAired(episode.titleId))
            .where((e) => e.ord < episode.ord)
            .toList();
        await _logEpisodes(earlier, service: service);
        await _logEpisodes([episode], watchedAt: _now, service: service);
        await _syncSeriesStatus(episode.titleId);
      });

  Future<Undo> watchSeason(String titleId, int season) =>
      _undoable(titleId, () async {
        final episodes = (await _unwatchedAired(
          titleId,
          includeSpecials: season == 0,
        )).where((e) => e.season == season).toList();
        await _logEpisodes(episodes);
        await _syncSeriesStatus(titleId);
      });

  Future<Undo> rewatchEpisode(EpisodeWatch watch) =>
      _undoable(watch.titleId, () async {
        await db
            .into(db.episodeWatches)
            .insertOnConflictUpdate(
              watch
                  .copyWith(
                    plays: watch.plays + 1,
                    watchedAt: Value(_now),
                    loggedAt: _now,
                    updatedAt: _now,
                  )
                  .toCompanion(false),
            );
        await _touch(watch.titleId);
      });

  Future<Undo> rewatchMovie(MovieWatch watch) =>
      _undoable(watch.titleId, () async {
        await db
            .into(db.movieWatches)
            .insertOnConflictUpdate(
              watch
                  .copyWith(
                    plays: watch.plays + 1,
                    watchedAt: Value(_now),
                    loggedAt: _now,
                    updatedAt: _now,
                  )
                  .toCompanion(false),
            );
        await _touch(watch.titleId);
      });

  /// Pass null to clear the date.
  Future<void> setEpisodeDate(EpisodeWatch watch, DateTime? date) => db
      .into(db.episodeWatches)
      .insertOnConflictUpdate(
        watch
            .copyWith(
              watchedAt: Value(date?.millisecondsSinceEpoch),
              updatedAt: _now,
            )
            .toCompanion(false),
      );

  Future<void> setMovieDate(MovieWatch watch, DateTime? date) =>
      db.transaction(() async {
        final ms = Value(date?.millisecondsSinceEpoch);
        await db
            .into(db.movieWatches)
            .insertOnConflictUpdate(
              watch.copyWith(watchedAt: ms, updatedAt: _now).toCompanion(false),
            );
        await _editItem(watch.titleId, LibraryItemsCompanion(finishedAt: ms));
      });

  Future<void> setEpisodeService(EpisodeWatch watch, String? service) => db
      .into(db.episodeWatches)
      .insertOnConflictUpdate(
        watch
            .copyWith(service: Value(service), updatedAt: _now)
            .toCompanion(false),
      );

  Future<void> setMovieService(MovieWatch watch, String? service) => db
      .into(db.movieWatches)
      .insertOnConflictUpdate(
        watch
            .copyWith(service: Value(service), updatedAt: _now)
            .toCompanion(false),
      );

  Future<void> setRating(String titleId, double? rating) =>
      _editItem(titleId, LibraryItemsCompanion(rating: Value(rating)));

  Future<void> setReview(String titleId, String review) =>
      _editItem(titleId, LibraryItemsCompanion(review: Value(review.trim())));

  Future<void> setNotes(String titleId, String notes) =>
      _editItem(titleId, LibraryItemsCompanion(notes: Value(notes.trim())));

  Future<void> setWaitingForDub(String titleId, String? language) =>
      _editItem(titleId, LibraryItemsCompanion(waitingForDub: Value(language)));

  Future<void> _editItem(String titleId, LibraryItemsCompanion change) =>
      (db.update(db.libraryItems)..where((t) => t.titleId.equals(titleId)))
          .write(change.copyWith(updatedAt: Value(_now)));

  Future<void> _touch(String titleId) =>
      _editItem(titleId, LibraryItemsCompanion(lastActivityAt: Value(_now)));

  Future<void> _putItem(
    String titleId,
    WatchStatus status,
    LibraryItem? existing, {
    int? finishedAt,
  }) {
    final item =
        existing ??
        LibraryItem(
          titleId: titleId,
          status: status,
          review: '',
          notes: '',
          wasOnWatchlist: false,
          addedAt: _now,
          lastActivityAt: _now,
          updatedAt: _now,
          deleted: false,
        );
    return db
        .into(db.libraryItems)
        .insertOnConflictUpdate(
          item
              .copyWith(
                status: status,
                finishedAt: Value(finishedAt),
                wasOnWatchlist:
                    item.wasOnWatchlist || status == WatchStatus.watchlist,
                lastActivityAt: _now,
                updatedAt: _now,
              )
              .toCompanion(false),
        );
  }

  Future<List<EpisodeRow>> _unwatchedAired(
    String titleId, {
    bool includeSpecials = false,
  }) {
    final watched = db.selectOnly(db.episodeWatches)
      ..addColumns([db.episodeWatches.episodeId])
      ..where(
        db.episodeWatches.titleId.equals(titleId) &
            db.episodeWatches.deleted.equals(false),
      );
    return (db.select(db.episodes)
          ..where(
            (e) =>
                e.titleId.equals(titleId) &
                e.airDate.isSmallerOrEqualValue(_today) &
                e.season.isBiggerOrEqualValue(includeSpecials ? 0 : 1) &
                e.id.isNotInQuery(watched),
          )
          ..orderBy([(e) => OrderingTerm(expression: e.ord)]))
        .get();
  }

  Future<void> _logEpisodes(
    List<EpisodeRow> episodes, {
    int? watchedAt,
    String? service,
  }) async {
    if (episodes.isEmpty) return;
    final on = service ?? await _usualService(episodes.first.titleId);
    await db.batch(
      (b) => b.insertAllOnConflictUpdate(db.episodeWatches, [
        for (final e in episodes)
          EpisodeWatch(
            episodeId: e.id,
            titleId: e.titleId,
            watchedAt: watchedAt,
            loggedAt: _now,
            service: on,
            plays: 1,
            updatedAt: _now,
            deleted: false,
          ).toCompanion(false),
      ]),
    );
  }

  Future<void> _logMovie(
    String titleId, {
    int? watchedAt,
    String? service,
  }) async {
    final existing =
        await (db.select(db.movieWatches)..where(
              (t) => t.titleId.equals(titleId) & t.deleted.equals(false),
            ))
            .getSingleOrNull();
    if (existing != null) return;
    await db
        .into(db.movieWatches)
        .insertOnConflictUpdate(
          MovieWatch(
            titleId: titleId,
            watchedAt: watchedAt,
            loggedAt: _now,
            service: service ?? await _usualService(titleId),
            plays: 1,
            updatedAt: _now,
            deleted: false,
          ).toCompanion(false),
        );
  }

  /// The service this title was last watched on, or the user's only service.
  Future<String?> _usualService(String titleId) async {
    final last =
        await (db.select(db.episodeWatches)
              ..where(
                (t) =>
                    t.titleId.equals(titleId) &
                    t.deleted.equals(false) &
                    t.service.isNotNull(),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.loggedAt)])
              ..limit(1))
            .getSingleOrNull();
    if (last != null) return last.service;
    final mine = await (db.select(
      db.userServices,
    )..where((t) => t.deleted.equals(false))).get();
    return mine.length == 1 ? mine.single.service : null;
  }

  /// Keeps a series' status in step with its episodes: logging one starts the
  /// series, and logging the last one of an ended series finishes it.
  Future<void> _syncSeriesStatus(String titleId) async {
    final existing = await _item(titleId);
    final title = await this.title(titleId);
    final caughtUp = (await _unwatchedAired(titleId)).isEmpty;
    final WatchStatus status;
    if (caughtUp && (title?.ended ?? false)) {
      status = WatchStatus.completed;
    } else if (caughtUp && existing?.status == WatchStatus.completed) {
      status = WatchStatus.completed;
    } else {
      status = WatchStatus.watching;
    }
    await _putItem(
      titleId,
      status,
      existing,
      finishedAt: status != WatchStatus.completed
          ? null
          : existing?.status == WatchStatus.completed
          ? existing?.finishedAt
          : _now,
    );
  }

  /// Runs [action] and returns a function that restores the title's rows and
  /// takes back the trophies earned since.
  Future<Undo> _undoable(
    String titleId,
    Future<void> Function() action,
  ) => db.transaction(() async {
    final item = await _item(titleId);
    final episodes = await (db.select(
      db.episodeWatches,
    )..where((t) => t.titleId.equals(titleId) & t.deleted.equals(false))).get();
    final movie =
        await (db.select(db.movieWatches)..where(
              (t) => t.titleId.equals(titleId) & t.deleted.equals(false),
            ))
            .getSingleOrNull();
    final badgesBefore = await _badges();
    await action();
    return () => db.transaction(() async {
      await remove(titleId);
      await (db.delete(
        db.earnedBadges,
      )..where((t) => t.badgeId.isNotIn(badgesBefore))).go();
      if (item != null) {
        await db
            .into(db.libraryItems)
            .insertOnConflictUpdate(
              item.copyWith(updatedAt: _now).toCompanion(false),
            );
      }
      await db.batch(
        (b) => b.insertAllOnConflictUpdate(db.episodeWatches, [
          for (final w in episodes)
            w.copyWith(updatedAt: _now).toCompanion(false),
        ]),
      );
      if (movie != null) {
        await db
            .into(db.movieWatches)
            .insertOnConflictUpdate(
              movie.copyWith(updatedAt: _now).toCompanion(false),
            );
      }
    });
  });

  // --- Services, badges, preferences ---

  Stream<List<UserService>> watchServices() => (db.select(
    db.userServices,
  )..where((t) => t.deleted.equals(false))).watch();

  Future<void> putService(
    String service, {
    double? monthlyPrice,
    String? currency,
  }) => db
      .into(db.userServices)
      .insertOnConflictUpdate(
        UserService(
          service: service,
          monthlyPrice: monthlyPrice,
          currency: currency,
          updatedAt: _now,
          deleted: false,
        ).toCompanion(false),
      );

  Future<void> removeService(String service) =>
      (db.update(
        db.userServices,
      )..where((t) => t.service.equals(service))).write(
        UserServicesCompanion(
          updatedAt: Value(_now),
          deleted: const Value(true),
        ),
      );

  Future<Set<String>> _badges() async => {
    for (final r in await db.select(db.earnedBadges).get()) r.badgeId,
  };

  Stream<Set<String>> watchBadges() => db
      .select(db.earnedBadges)
      .watch()
      .map((rows) => {for (final r in rows) r.badgeId});

  /// Saves trophies the library now qualifies for and returns the new ones.
  /// Reads everything in one transaction, so it never awards a trophy for
  /// something that was just undone.
  Future<Set<String>> awardBadges() => db.transaction(() async {
    final saved = await _badges();
    final fresh = computeProgress(
      library: await _library().get(),
      activity: await _activity().get(),
      alreadyEarned: saved,
      now: _clock(),
    ).earned.difference(saved);
    await db.batch(
      (b) => b.insertAll(db.earnedBadges, [
        for (final id in fresh) EarnedBadge(badgeId: id, earnedAt: _now),
      ]),
    );
    return fresh;
  });

  Stream<Map<String, String>> watchSettings() => db
      .select(db.settings)
      .watch()
      .map((rows) => {for (final r in rows) r.key: r.value});

  Future<Map<String, String>> settings() => watchSettings().first;

  Future<void> setSetting(String key, String value) => db
      .into(db.settings)
      .insertOnConflictUpdate(
        Setting(key: key, value: value).toCompanion(false),
      );

  // --- Export ---

  /// Everything the user entered, with enough title data to re-import elsewhere.
  Future<List<Map<String, Object?>>> exportRows() async {
    String? date(int? ms) => ms == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(ms).toIso8601String();
    final items = await (db.select(
      db.libraryItems,
    )..where((t) => t.deleted.equals(false))).get();
    final titles = {for (final t in await db.select(db.titles).get()) t.id: t};
    final episodes = {
      for (final e in await db.select(db.episodes).get()) e.id: e,
    };
    final watches = <String, List<EpisodeWatch>>{};
    for (final w in await (db.select(
      db.episodeWatches,
    )..where((t) => t.deleted.equals(false))).get()) {
      watches.putIfAbsent(w.titleId, () => []).add(w);
    }
    final movies = {
      for (final w in await (db.select(
        db.movieWatches,
      )..where((t) => t.deleted.equals(false))).get())
        w.titleId: w,
    };
    return [
      for (final i in items)
        {
          'tmdb_id': i.titleId.split(':').last,
          'type': titles[i.titleId]?.type.name,
          'title': titles[i.titleId]?.name,
          'year': titles[i.titleId]?.year,
          'status': i.status.name,
          'rating': i.rating,
          'review': i.review,
          'notes': i.notes,
          'waiting_for_dub': i.waitingForDub,
          'added_at': date(i.addedAt),
          'finished_at': date(i.finishedAt),
          'watched_at': date(movies[i.titleId]?.watchedAt),
          'service': movies[i.titleId]?.service,
          'plays': movies[i.titleId]?.plays,
          'episodes': [
            for (final w in watches[i.titleId] ?? const <EpisodeWatch>[])
              {
                'season': episodes[w.episodeId]?.season,
                'episode': episodes[w.episodeId]?.number,
                'watched_at': date(w.watchedAt),
                'service': w.service,
                'plays': w.plays,
              },
          ],
        },
    ];
  }

  Future<void> deleteEverything() => db.transaction(() async {
    for (final table in db.allTables) {
      await db.delete(table).go();
    }
  });
}

List<String> splitGenres(String genres) =>
    genres.isEmpty ? const [] : genres.split('|');
