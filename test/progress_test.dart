import 'package:flutter_test/flutter_test.dart';
import 'package:media_tracking/domain/library_entry.dart';
import 'package:media_tracking/domain/models.dart';
import 'package:media_tracking/domain/progress.dart';

import 'support/fixtures.dart';

Activity episodeOn(DateTime day, {String id = 'tv:1', String? service}) =>
    Activity(
      titleId: id,
      type: MediaType.series,
      minutes: 60,
      loggedAt: day,
      watchedAt: day,
      service: service,
      genres: const ['Drama'],
    );

void main() {
  group('weekly streak', () {
    DateTime weeksAgo(int n) => testNow.subtract(Duration(days: 7 * n));

    test('an empty current week does not break it', () {
      final s = weeklyStreak([weeksAgo(1), weeksAgo(2), weeksAgo(3)], testNow);
      expect(s, (current: 3, best: 3));
    });
    test('a missed week does', () {
      final s = weeklyStreak([
        testNow,
        weeksAgo(2),
        weeksAgo(3),
        weeksAgo(4),
      ], testNow);
      expect(s, (current: 1, best: 3));
    });
    test('weeks start on Monday', () {
      expect(
        weekIndex(DateTime(2026, 12, 21)) - weekIndex(DateTime(2026, 12, 20)),
        1,
      );
      expect(
        weekIndex(DateTime(2026, 12, 27)),
        weekIndex(DateTime(2026, 12, 21)),
      );
    });
    test('nothing logged', () {
      expect(weeklyStreak([], testNow), (current: 0, best: 0));
    });
  });

  test('levels', () {
    expect(levelForXp(0), 1);
    expect(levelForXp(39), 1);
    expect(levelForXp(40), 2);
    for (var l = 1; l < 60; l++) {
      expect(levelForXp(xpForLevel(l)), l);
    }
  });

  test('winter runs from December to February', () {
    for (final d in [
      DateTime(2026, 12),
      DateTime(2027, 1, 9),
      DateTime(2027, 2, 28, 23),
    ]) {
      final s = Season.of(d);
      expect(
        (s.name, s.start, s.end),
        ('Winter', DateTime(2026, 12), DateTime(2027, 3)),
      );
    }
    expect(Season.of(DateTime(2027, 3)).name, 'Spring');
    expect(Season.of(testNow).daysLeft(testNow), 68);
  });

  test('XP comes from logs and drops when they are undone', () {
    PlayerProgress run(List<Activity> a) => computeProgress(
      library: [],
      activity: a,
      alreadyEarned: {},
      now: testNow,
    );
    final one = run([episodeOn(testNow)]);
    // One episode and the "Day one" badge.
    expect(one.xp, 60);
    expect(one.earned, {'day_one'});
    expect(run([]).xp, 0);
    expect(
      run([for (var i = 0; i < 10; i++) episodeOn(testNow)]).earned,
      contains('binge_day'),
    );
  });

  test('earned badges stay', () {
    final p = computeProgress(
      library: [],
      activity: [],
      alreadyEarned: {'boss_1'},
      now: testNow,
    );
    expect(p.earned, {'boss_1'});
  });

  test('boss damage, season challenges and month stats', () async {
    final (repo, clock) = testRepository();
    addTearDown(repo.db.close);
    await repo.cacheDetails(series(1, seasons: [30], runtime: 60, ended: true));
    await repo.cacheDetails(series(2, seasons: [2], runtime: 60, ended: true));
    await repo.setStatus('tv:1', WatchStatus.watching);
    final episodes = await repo.watchEpisodes('tv:1').first;
    for (final e in episodes.take(12)) {
      await repo.watchEpisode(e.episode, service: 'Netflix');
    }
    final library = await repo.watchLibrary().first;
    final activity = await repo.watchActivity().first;
    expect(library.single.isActiveBoss, isTrue);
    expect(library.single.remainingMinutes, 18 * 60);

    final p = computeProgress(
      library: library,
      activity: activity,
      alreadyEarned: {},
      now: clock.now,
    );
    expect(p.challenges.last.done, 12);
    expect(p.challenges.last.complete, isTrue);

    final month = monthStats(library, activity, clock.now);
    expect((month.episodes, month.minutes), (12, 720));
    expect(month.minutesByService, {'Netflix': 720});
    expect(monthStats(library, activity, DateTime(2027, 1, 5)).minutes, 0);
  });
}
