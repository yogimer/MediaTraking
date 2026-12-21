/// Plain types shared by the data, domain and UI layers.
library;

enum MediaType {
  series,
  movie;

  String get label => this == series ? 'Series' : 'Movie';
}

enum WatchStatus {
  watchlist('Watchlist'),
  watching('Watching'),
  completed('Completed'),
  paused('Paused'),
  dropped('Dropped');

  const WatchStatus(this.label);
  final String label;
}

class CastMember {
  const CastMember(this.name, this.role);
  final String name;
  final String role;

  Map<String, Object?> toJson() => {'name': name, 'role': role};
  static CastMember fromJson(Map<String, Object?> json) =>
      CastMember(json['name'] as String? ?? '', json['role'] as String? ?? '');
}

/// A search or trending hit: enough to draw a row, not a full title page.
class TitleSummary {
  const TitleSummary({
    required this.id,
    required this.type,
    required this.name,
    this.year,
    this.posterPath,
    this.overview = '',
  });

  /// `tv:<tmdb id>` or `movie:<tmdb id>`.
  final String id;
  final MediaType type;
  final String name;
  final int? year;
  final String? posterPath;
  final String overview;
}

class TitleDetails {
  const TitleDetails({
    required this.summary,
    this.genres = const [],
    this.runtime,
    this.backdropPath,
    this.releaseDate,
    this.trailerUrl,
    this.ended = false,
    this.cast = const [],
    this.episodes = const [],
  });

  final TitleSummary summary;
  final List<String> genres;

  /// Movie length in minutes. Series use the length of each episode.
  final int? runtime;
  final String? backdropPath;

  /// `yyyy-MM-dd`, in the user's region where the source has it.
  final String? releaseDate;
  final String? trailerUrl;

  /// No more episodes are planned (ended or cancelled).
  final bool ended;
  final List<CastMember> cast;
  final List<EpisodeInfo> episodes;
}

class EpisodeInfo {
  const EpisodeInfo({
    required this.season,
    required this.number,
    required this.name,
    this.airDate,
    this.runtime,
    this.overview = '',
    this.stillPath,
  });

  final int season;
  final int number;
  final String name;
  final String? airDate;
  final int? runtime;
  final String overview;
  final String? stillPath;
}

/// Calendar dates are stored and compared as `yyyy-MM-dd` strings, because an
/// air date is a day in the user's region and not an instant.
String isoDay(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
