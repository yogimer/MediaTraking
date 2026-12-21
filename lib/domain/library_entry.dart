import '../data/database.dart';
import 'models.dart';

/// A title in the library with its progress. Specials never count.
class LibraryEntry {
  const LibraryEntry({
    required this.item,
    required this.title,
    this.totalEpisodes = 0,
    this.airedEpisodes = 0,
    this.watchedEpisodes = 0,
    this.totalMinutes = 0,
    this.watchedMinutes = 0,
    this.nextEpisode,
    this.nextSeasonWatched = 0,
    this.nextSeasonTotal = 0,
  });

  final LibraryItem item;
  final TitleRow title;
  final int totalEpisodes;
  final int airedEpisodes;
  final int watchedEpisodes;
  final int totalMinutes;
  final int watchedMinutes;

  /// The next aired episode to watch, or null when caught up.
  final EpisodeRow? nextEpisode;
  final int nextSeasonWatched;
  final int nextSeasonTotal;

  bool get isSeries => title.type == MediaType.series;
  int get remainingMinutes => totalMinutes - watchedMinutes;
  double get progress =>
      totalEpisodes == 0 ? 0 : watchedEpisodes / totalEpisodes;
  double get seasonProgress =>
      nextSeasonTotal == 0 ? 0 : nextSeasonWatched / nextSeasonTotal;

  /// Shows at least this long are bosses in Backlog slayers.
  static const bossMinutes = 20 * 60;
  bool get isBossSized => isSeries && totalMinutes >= bossMinutes;
  bool get isActiveBoss =>
      isBossSized &&
      remainingMinutes > 0 &&
      (item.status == WatchStatus.watching ||
          item.status == WatchStatus.watchlist);
}

/// One logged episode or movie.
class Activity {
  const Activity({
    required this.titleId,
    required this.type,
    required this.minutes,
    required this.loggedAt,
    this.watchedAt,
    this.service,
    this.plays = 1,
    this.genres = const [],
  });

  final String titleId;
  final MediaType type;
  final int minutes;
  final DateTime loggedAt;

  /// Null when the user never gave a date.
  final DateTime? watchedAt;
  final String? service;
  final int plays;
  final List<String> genres;
}
