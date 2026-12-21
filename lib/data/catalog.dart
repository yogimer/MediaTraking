import '../domain/models.dart';

class CatalogException implements Exception {
  const CatalogException(this.message);

  /// Safe to show to the user.
  final String message;
  @override
  String toString() => message;
}

/// Where title data comes from. The app talks to this and never to a specific
/// provider, so TMDB can be swapped if its commercial license doesn't work out.
abstract interface class Catalog {
  Future<List<TitleSummary>> search(String query);
  Future<List<TitleSummary>> trending();
  Future<List<TitleSummary>> popularMovies();

  /// Full details, including every episode of a series.
  Future<TitleDetails> details(String id);
}
