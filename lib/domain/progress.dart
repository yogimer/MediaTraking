import 'dart:math';

import 'library_entry.dart';
import 'models.dart';

/// Streaks, XP, seasons and trophies. Everything here is worked out from what
/// the user logged, so undoing an episode also takes back what it earned.
/// Trophies stay once earned, unless the action that earned them is undone.

const xpPerEpisode = 10;
const xpPerMovie = 30;
const xpPerFinishedSeries = 100;

/// XP needed to reach [level], starting at level 1 with 0 XP.
int xpForLevel(int level) => 20 * level * (level - 1);

int levelForXp(int xp) {
  var level = 1;
  while (xpForLevel(level + 1) <= xp) {
    level++;
  }
  return level;
}

String rankForLevel(int level) => switch (level) {
  < 4 => 'New Tracker',
  < 8 => 'Casual Viewer',
  < 12 => 'Night Owl',
  < 18 => 'Binge Ranger',
  < 25 => 'Backlog Knight',
  < 40 => 'Story Slayer',
  _ => 'Screen Legend',
};

/// Weeks since a fixed Monday. Uses UTC dates so daylight saving can't shift it.
int weekIndex(DateTime d) =>
    (DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/
            Duration.millisecondsPerDay +
        3) ~/
    7;

({int current, int best}) weeklyStreak(
  Iterable<DateTime> logged,
  DateTime now,
) {
  final weeks = logged.map(weekIndex).toSet();
  var best = 0;
  for (final w in weeks) {
    if (weeks.contains(w - 1)) continue;
    var length = 1;
    while (weeks.contains(w + length)) {
      length++;
    }
    best = max(best, length);
  }
  // This week still counts as open, so an empty one doesn't end the streak.
  var w = weekIndex(now);
  if (!weeks.contains(w)) w--;
  var current = 0;
  while (weeks.contains(w - current)) {
    current++;
  }
  return (current: current, best: best);
}

/// A 3-month season: Dec–Feb, Mar–May, Jun–Aug or Sep–Nov.
class Season {
  Season._(this.start);

  factory Season.of(DateTime d) {
    final month = d.month - d.month % 3; // 0 is December of the year before.
    return Season._(DateTime(d.year, month));
  }

  final DateTime start;
  DateTime get end => DateTime(start.year, start.month + 3);
  String get name => switch (start.month) {
    12 => 'Winter',
    3 => 'Spring',
    6 => 'Summer',
    _ => 'Autumn',
  };

  bool contains(DateTime? d) =>
      d != null && !d.isBefore(start) && d.isBefore(end);

  int daysLeft(DateTime now) => DateTime.utc(
    end.year,
    end.month,
    end.day,
  ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
}

class Challenge {
  const Challenge(this.name, this.done, this.target, this.xp);
  final String name;
  final int done;
  final int target;
  final int xp;
  bool get complete => done >= target;
}

enum Tier { bronze, silver, gold, platinum }

enum BadgeGroup { series, movies, streaks, collection }

class BadgeDef {
  const BadgeDef(
    this.id,
    this.name,
    this.description,
    this.tier,
    this.group,
    this.target,
    this.value,
  );

  final String id;
  final String name;
  final String description;
  final Tier tier;
  final BadgeGroup group;
  final int target;
  final int Function(ProgressFacts) value;

  int get xp => switch (tier) {
    Tier.bronze => 50,
    Tier.silver => 100,
    Tier.gold => 250,
    Tier.platinum => 500,
  };
}

/// The counts that badges are measured against.
class ProgressFacts {
  const ProgressFacts({
    required this.episodes,
    required this.movies,
    required this.finishedSeries,
    required this.bossesBeaten,
    required this.bestStreak,
    required this.bestEpisodeDay,
    required this.bestMovieDay,
    required this.ratings,
    required this.genres,
    required this.hours,
    required this.seasonsCleared,
  });

  final int episodes;
  final int movies;
  final int finishedSeries;
  final int bossesBeaten;
  final int bestStreak;
  final int bestEpisodeDay;
  final int bestMovieDay;
  final int ratings;
  final int genres;
  final int hours;
  final int seasonsCleared;
}

final List<BadgeDef> badges = [
  BadgeDef(
    'day_one',
    'Day one',
    'Log your first title',
    Tier.bronze,
    BadgeGroup.collection,
    1,
    (f) => f.episodes + f.movies,
  ),
  BadgeDef(
    'episodes_100',
    'First 100',
    'Watch 100 episodes',
    Tier.bronze,
    BadgeGroup.series,
    100,
    (f) => f.episodes,
  ),
  BadgeDef(
    'episodes_500',
    'Regular',
    'Watch 500 episodes',
    Tier.silver,
    BadgeGroup.series,
    500,
    (f) => f.episodes,
  ),
  BadgeDef(
    'episodes_2000',
    'Lifer',
    'Watch 2,000 episodes',
    Tier.gold,
    BadgeGroup.series,
    2000,
    (f) => f.episodes,
  ),
  BadgeDef(
    'binge_day',
    'Marathoner',
    'Watch 10 episodes in one day',
    Tier.silver,
    BadgeGroup.series,
    10,
    (f) => f.bestEpisodeDay,
  ),
  BadgeDef(
    'series_1',
    'Closing credits',
    'Finish a series',
    Tier.bronze,
    BadgeGroup.series,
    1,
    (f) => f.finishedSeries,
  ),
  BadgeDef(
    'series_10',
    'Series finisher',
    'Finish 10 series',
    Tier.silver,
    BadgeGroup.series,
    10,
    (f) => f.finishedSeries,
  ),
  BadgeDef(
    'series_50',
    'Showrunner',
    'Finish 50 series',
    Tier.gold,
    BadgeGroup.series,
    50,
    (f) => f.finishedSeries,
  ),
  BadgeDef(
    'boss_1',
    'Boss slayer',
    'Beat a boss',
    Tier.silver,
    BadgeGroup.series,
    1,
    (f) => f.bossesBeaten,
  ),
  BadgeDef(
    'boss_10',
    'Giant killer',
    'Beat 10 bosses',
    Tier.platinum,
    BadgeGroup.series,
    10,
    (f) => f.bossesBeaten,
  ),
  BadgeDef(
    'movies_10',
    'Film buff',
    'Watch 10 movies',
    Tier.bronze,
    BadgeGroup.movies,
    10,
    (f) => f.movies,
  ),
  BadgeDef(
    'movies_100',
    'Cinephile',
    'Watch 100 movies',
    Tier.silver,
    BadgeGroup.movies,
    100,
    (f) => f.movies,
  ),
  BadgeDef(
    'movies_500',
    'Projectionist',
    'Watch 500 movies',
    Tier.gold,
    BadgeGroup.movies,
    500,
    (f) => f.movies,
  ),
  BadgeDef(
    'triple_bill',
    'Triple bill',
    'Watch 3 movies in one day',
    Tier.silver,
    BadgeGroup.movies,
    3,
    (f) => f.bestMovieDay,
  ),
  BadgeDef(
    'streak_4',
    'Habit',
    'Keep a 4-week streak',
    Tier.bronze,
    BadgeGroup.streaks,
    4,
    (f) => f.bestStreak,
  ),
  BadgeDef(
    'streak_12',
    'Season regular',
    'Keep a 12-week streak',
    Tier.silver,
    BadgeGroup.streaks,
    12,
    (f) => f.bestStreak,
  ),
  BadgeDef(
    'streak_52',
    'Year-round',
    'Keep a 52-week streak',
    Tier.platinum,
    BadgeGroup.streaks,
    52,
    (f) => f.bestStreak,
  ),
  BadgeDef(
    'season_clear',
    'Season champion',
    'Finish every challenge in a season',
    Tier.gold,
    BadgeGroup.streaks,
    1,
    (f) => f.seasonsCleared,
  ),
  BadgeDef(
    'critic',
    'Critic',
    'Rate 25 titles',
    Tier.silver,
    BadgeGroup.collection,
    25,
    (f) => f.ratings,
  ),
  BadgeDef(
    'genres_10',
    'Globetrotter',
    'Watch 10 different genres',
    Tier.silver,
    BadgeGroup.collection,
    10,
    (f) => f.genres,
  ),
  BadgeDef(
    'hours_1000',
    'Thousand hours',
    'Watch for 1,000 hours',
    Tier.gold,
    BadgeGroup.collection,
    1000,
    (f) => f.hours,
  ),
];

class PlayerProgress {
  const PlayerProgress({
    required this.xp,
    required this.streak,
    required this.bestStreak,
    required this.season,
    required this.challenges,
    required this.facts,
    required this.earned,
  });

  final int xp;
  final int streak;
  final int bestStreak;
  final Season season;
  final List<Challenge> challenges;
  final ProgressFacts facts;

  /// Badge ids. Includes ones earned before that no longer meet their target.
  final Set<String> earned;

  int get level => levelForXp(xp);
  int get nextLevelXp => xpForLevel(level + 1);
  double get levelProgress {
    final base = xpForLevel(level);
    return (xp - base) / (nextLevelXp - base);
  }
}

List<Challenge> challengesFor(
  Season season,
  List<LibraryEntry> library,
  List<Activity> activity,
) {
  final bossIds = {
    for (final e in library)
      if (e.isBossSized) e.title.id,
  };
  final finished = library.where(
    (e) =>
        e.item.status == WatchStatus.completed &&
        season.contains(_date(e.item.finishedAt)),
  );
  final damage = activity
      .where((a) => bossIds.contains(a.titleId) && season.contains(a.watchedAt))
      .fold(0, (sum, a) => sum + a.minutes);
  return [
    Challenge(
      'Finish 3 series',
      finished.where((e) => e.isSeries).length,
      3,
      400,
    ),
    Challenge(
      'Finish 5 movies from your watchlist',
      finished.where((e) => !e.isSeries && e.item.wasOnWatchlist).length,
      5,
      300,
    ),
    Challenge('Deal 10 hours of damage to bosses', damage ~/ 60, 10, 250),
  ];
}

PlayerProgress computeProgress({
  required List<LibraryEntry> library,
  required List<Activity> activity,
  required Set<String> alreadyEarned,
  required DateTime now,
}) {
  final streak = weeklyStreak(activity.map((a) => a.loggedAt), now);
  final season = Season.of(now);
  final pastSeasons = {
    for (final a in activity)
      if (a.watchedAt case final d?) Season.of(d).start: Season.of(d),
  }..remove(season.start);

  var challengeXp = 0;
  var seasonsCleared = 0;
  final current = challengesFor(season, library, activity);
  for (final challenges in [
    current,
    for (final s in pastSeasons.values) challengesFor(s, library, activity),
  ]) {
    challengeXp += challenges
        .where((c) => c.complete)
        .fold<int>(0, (sum, c) => sum + c.xp);
    if (challenges.every((c) => c.complete)) seasonsCleared++;
  }

  var episodes = 0, movies = 0, minutes = 0;
  final genres = <String>{};
  final episodesByDay = <String, int>{};
  final moviesByDay = <String, int>{};
  for (final a in activity) {
    final isEpisode = a.type == MediaType.series;
    isEpisode ? episodes += a.plays : movies += a.plays;
    minutes += a.minutes * a.plays;
    genres.addAll(a.genres);
    if (a.watchedAt case final d?) {
      (isEpisode ? episodesByDay : moviesByDay).update(
        isoDay(d),
        (n) => n + 1,
        ifAbsent: () => 1,
      );
    }
  }
  final finishedSeries = library
      .where((e) => e.isSeries && e.item.status == WatchStatus.completed)
      .toList();

  final facts = ProgressFacts(
    episodes: episodes,
    movies: movies,
    finishedSeries: finishedSeries.length,
    bossesBeaten: finishedSeries.where((e) => e.isBossSized).length,
    bestStreak: streak.best,
    bestEpisodeDay: episodesByDay.values.fold(0, max),
    bestMovieDay: moviesByDay.values.fold(0, max),
    ratings: library.where((e) => e.item.rating != null).length,
    genres: genres.length,
    hours: minutes ~/ 60,
    seasonsCleared: seasonsCleared,
  );
  final earned = {
    ...alreadyEarned,
    for (final b in badges)
      if (b.value(facts) >= b.target) b.id,
  };
  final xp =
      episodes * xpPerEpisode +
      movies * xpPerMovie +
      finishedSeries.length * xpPerFinishedSeries +
      challengeXp +
      badges
          .where((b) => earned.contains(b.id))
          .fold<int>(0, (s, b) => s + b.xp);

  return PlayerProgress(
    xp: xp,
    streak: streak.current,
    bestStreak: streak.best,
    season: season,
    challenges: current,
    facts: facts,
    earned: earned,
  );
}

class MonthStats {
  const MonthStats({
    required this.minutes,
    required this.episodes,
    required this.finished,
    required this.topGenres,
    required this.minutesByService,
  });

  final int minutes;
  final int episodes;
  final int finished;
  final List<String> topGenres;
  final Map<String, int> minutesByService;
}

MonthStats monthStats(
  List<LibraryEntry> library,
  List<Activity> activity,
  DateTime now,
) {
  bool inMonth(DateTime? d) =>
      d != null && d.year == now.year && d.month == now.month;
  var minutes = 0, episodes = 0;
  final genres = <String, int>{};
  final services = <String, int>{};
  for (final a in activity.where((a) => inMonth(a.watchedAt))) {
    minutes += a.minutes;
    if (a.type == MediaType.series) episodes++;
    for (final g in a.genres) {
      genres.update(g, (m) => m + a.minutes, ifAbsent: () => a.minutes);
    }
    if (a.service case final s?) {
      services.update(s, (m) => m + a.minutes, ifAbsent: () => a.minutes);
    }
  }
  final ranked = genres.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  return MonthStats(
    minutes: minutes,
    episodes: episodes,
    finished: library
        .where(
          (e) =>
              e.item.status == WatchStatus.completed &&
              inMonth(_date(e.item.finishedAt)),
        )
        .length,
    topGenres: [for (final g in ranked.take(3)) g.key],
    minutesByService: services,
  );
}

DateTime? _date(int? ms) =>
    ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
