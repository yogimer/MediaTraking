import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../domain/models.dart';
import 'catalog.dart';

/// TMDB v3 client. [baseUrl] can point at a proxy that adds the key itself, in
/// which case [credential] is empty.
class TmdbCatalog implements Catalog {
  TmdbCatalog({
    required this.credential,
    required this.region,
    this.baseUrl = defaultBaseUrl,
    http.Client? client,
  }) : _client = client ?? http.Client();

  static const defaultBaseUrl = 'https://api.themoviedb.org/3';

  /// TMDB allows 20 appended requests per call.
  static const _seasonsPerRequest = 20;

  /// Either a v3 API key or a v4 read access token (a long JWT).
  final String credential;
  final String region;
  final String baseUrl;
  final http.Client _client;

  void close() => _client.close();

  Future<Map<String, Object?>> _get(
    String path, [
    Map<String, String> query = const {},
  ]) async {
    final isToken = credential.length > 40;
    final uri = Uri.parse('$baseUrl$path').replace(
      queryParameters: {
        ...query,
        if (credential.isNotEmpty && !isToken) 'api_key': credential,
      },
    );
    final http.Response response;
    try {
      response = await _client
          .get(
            uri,
            headers: {if (isToken) 'Authorization': 'Bearer $credential'},
          )
          .timeout(const Duration(seconds: 15));
    } on TimeoutException {
      throw const CatalogException(
        'The title service took too long to answer.',
      );
    } on http.ClientException {
      throw const CatalogException(
        "Can't reach the title service. Check your connection.",
      );
    } on IOException {
      throw const CatalogException(
        "Can't reach the title service. Check your connection.",
      );
    }
    if (response.statusCode == 401) {
      throw const CatalogException(
        'TMDB rejected the key. Check it in Settings.',
      );
    }
    if (response.statusCode == 429) {
      throw const CatalogException('Too many requests. Try again in a moment.');
    }
    if (response.statusCode != 200) {
      throw CatalogException(
        'The title service returned an error (${response.statusCode}).',
      );
    }
    return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, Object?>;
  }

  @override
  Future<List<TitleSummary>> search(String query) async => _summaries(
    await _get('/search/multi', {'query': query, 'include_adult': 'false'}),
  );

  @override
  Future<List<TitleSummary>> trending() async =>
      _summaries(await _get('/trending/all/week'));

  @override
  Future<List<TitleSummary>> popularMovies() async => _summaries(
    await _get('/movie/popular', {'region': region}),
    fallback: MediaType.movie,
  );

  List<TitleSummary> _summaries(
    Map<String, Object?> json, {
    MediaType? fallback,
  }) {
    final out = <TitleSummary>[];
    for (final item in _maps(json['results'])) {
      final type = switch (item['media_type']) {
        'tv' => MediaType.series,
        'movie' => MediaType.movie,
        null => fallback,
        _ => null,
      };
      if (type != null) out.add(_summary(item, type));
    }
    return out;
  }

  TitleSummary _summary(Map<String, Object?> json, MediaType type) {
    final isSeries = type == MediaType.series;
    final date = _text(json[isSeries ? 'first_air_date' : 'release_date']);
    return TitleSummary(
      id: '${isSeries ? 'tv' : 'movie'}:${json['id']}',
      type: type,
      name: _text(json[isSeries ? 'name' : 'title']) ?? 'Untitled',
      year: date == null || date.length < 4
          ? null
          : int.tryParse(date.substring(0, 4)),
      posterPath: _text(json['poster_path']),
      overview: _text(json['overview']) ?? '',
    );
  }

  @override
  Future<TitleDetails> details(String id) async {
    final [kind, tmdbId] = id.split(':');
    return kind == 'tv' ? _series(tmdbId) : _movie(tmdbId);
  }

  Future<TitleDetails> _movie(String id) async {
    final json = await _get('/movie/$id', {
      'append_to_response': 'credits,videos,release_dates',
    });
    final runtime = json['runtime'] as int?;
    return TitleDetails(
      summary: _summary(json, MediaType.movie),
      genres: _genres(json),
      runtime: runtime == 0 ? null : runtime,
      backdropPath: _text(json['backdrop_path']),
      releaseDate: _regionalRelease(json) ?? _text(json['release_date']),
      trailerUrl: _trailer(json),
      cast: _cast(json),
    );
  }

  Future<TitleDetails> _series(String id) async {
    final json = await _get('/tv/$id', {
      'append_to_response': 'credits,videos',
    });
    final seasons = [
      for (final s in _maps(json['seasons'])) s['season_number'] as int,
    ];
    final showRuntime = (json['episode_run_time'] as List?)
        ?.whereType<int>()
        .firstOrNull;
    final episodes = <EpisodeInfo>[];
    for (var i = 0; i < seasons.length; i += _seasonsPerRequest) {
      final chunk = seasons.skip(i).take(_seasonsPerRequest);
      final page = await _get('/tv/$id', {
        'append_to_response': chunk.map((s) => 'season/$s').join(','),
      });
      for (final s in chunk) {
        final season = page['season/$s'] as Map<String, Object?>?;
        for (final e in _maps(season?['episodes'])) {
          final number = e['episode_number'] as int;
          episodes.add(
            EpisodeInfo(
              season: s,
              number: number,
              name: _text(e['name']) ?? 'Episode $number',
              airDate: _text(e['air_date']),
              runtime: e['runtime'] as int? ?? showRuntime,
              overview: _text(e['overview']) ?? '',
              stillPath: _text(e['still_path']),
            ),
          );
        }
      }
    }
    return TitleDetails(
      summary: _summary(json, MediaType.series),
      genres: _genres(json),
      backdropPath: _text(json['backdrop_path']),
      releaseDate: _text(json['first_air_date']),
      trailerUrl: _trailer(json),
      ended: const {'Ended', 'Canceled'}.contains(json['status']),
      cast: _cast(json),
      episodes: episodes,
    );
  }

  /// The earliest cinema or digital release in the user's region.
  String? _regionalRelease(Map<String, Object?> json) {
    final results = _maps((json['release_dates'] as Map?)?['results']);
    final dates = [
      for (final r in results)
        if (r['iso_3166_1'] == region)
          for (final d in _maps(r['release_dates']))
            // 3 theatrical, 4 digital. Premieres and TV airings don't count.
            if (d['type'] == 3 || d['type'] == 4) _text(d['release_date']),
    ].whereType<String>().toList()..sort();
    return dates.isEmpty ? null : dates.first.substring(0, 10);
  }

  List<String> _genres(Map<String, Object?> json) => [
    for (final g in _maps(json['genres'])) ?_text(g['name']),
  ];

  List<CastMember> _cast(Map<String, Object?> json) => [
    for (final c in _maps((json['credits'] as Map?)?['cast']).take(10))
      CastMember(_text(c['name']) ?? '', _text(c['character']) ?? ''),
  ];

  String? _trailer(Map<String, Object?> json) {
    final videos = _maps((json['videos'] as Map?)?['results'])
        .where((v) => v['site'] == 'YouTube' && v['type'] == 'Trailer');
    final key = _text(videos.firstOrNull?['key']);
    return key == null ? null : 'https://www.youtube.com/watch?v=$key';
  }

  static Iterable<Map<String, Object?>> _maps(Object? list) =>
      (list as List? ?? const []).whereType<Map<String, Object?>>();

  /// TMDB uses empty strings for missing values.
  static String? _text(Object? v) => v is String && v.isNotEmpty ? v : null;
}
