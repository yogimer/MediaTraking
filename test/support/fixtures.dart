import 'package:drift/native.dart';
import 'package:media_tracking/data/catalog.dart';
import 'package:media_tracking/data/database.dart';
import 'package:media_tracking/data/library_repository.dart';
import 'package:media_tracking/domain/models.dart';

/// Wednesday.
final testNow = DateTime(2026, 12, 23, 20);

class TestClock {
  DateTime now = testNow;
  DateTime call() => now;
}

(LibraryRepository, TestClock) testRepository() {
  final clock = TestClock();
  return (
    LibraryRepository(AppDatabase(NativeDatabase.memory()), clock: clock.call),
    clock,
  );
}

TitleDetails series(
  int id, {
  String name = 'Test show',
  List<int> seasons = const [3],
  int specials = 0,
  int runtime = 50,
  bool ended = false,
  int unaired = 0,
  List<String> genres = const ['Drama'],
}) {
  final last = seasons.length;
  return TitleDetails(
    summary: TitleSummary(
      id: 'tv:$id',
      type: MediaType.series,
      name: name,
      year: 2024,
      overview: 'About $name.',
    ),
    genres: genres,
    ended: ended,
    episodes: [
      for (var i = 1; i <= specials; i++)
        EpisodeInfo(
          season: 0,
          number: i,
          name: 'Special $i',
          airDate: '2023-12-01',
          runtime: 10,
        ),
      for (final (s, count) in seasons.indexed)
        for (var i = 1; i <= count; i++)
          EpisodeInfo(
            season: s + 1,
            number: i,
            name: 'S${s + 1} part $i',
            // The last [unaired] episodes air on Dec 24, 25, ...
            airDate: s + 1 == last && i > count - unaired
                ? isoDay(DateTime(2026, 12, 23 + i - (count - unaired)))
                : '2024-0${s + 1}-01',
            runtime: runtime,
          ),
    ],
  );
}

TitleDetails movie(
  int id, {
  String name = 'Test movie',
  int runtime = 120,
  String? releaseDate = '2020-01-01',
  List<String> genres = const ['Sci-fi'],
}) => TitleDetails(
  summary: TitleSummary(
    id: 'movie:$id',
    type: MediaType.movie,
    name: name,
    year: 2020,
  ),
  genres: genres,
  runtime: runtime,
  releaseDate: releaseDate,
);

class FakeCatalog implements Catalog {
  FakeCatalog(this.titles);
  final List<TitleDetails> titles;
  CatalogException? error;

  T _or<T>(T value) => error == null ? value : throw error!;

  @override
  Future<List<TitleSummary>> search(String query) async => _or([
    for (final t in titles)
      if (t.summary.name.toLowerCase().contains(query.toLowerCase())) t.summary,
  ]);
  @override
  Future<List<TitleSummary>> trending() async =>
      _or([for (final t in titles) t.summary]);
  @override
  Future<List<TitleSummary>> popularMovies() async => _or([
    for (final t in titles)
      if (t.summary.type == MediaType.movie) t.summary,
  ]);
  @override
  Future<TitleDetails> details(String id) async =>
      _or(titles.firstWhere((t) => t.summary.id == id));
}
