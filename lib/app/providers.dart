import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/catalog.dart';
import '../data/database.dart';
import '../data/library_repository.dart';
import '../data/sample_catalog.dart';
import '../data/tmdb_catalog.dart';
import '../domain/library_entry.dart';
import '../domain/models.dart';
import '../domain/progress.dart';
import 'options.dart';

/// Points the app at a proxy that holds the TMDB key, so no key ships in it.
const _proxyUrl = String.fromEnvironment('TMDB_PROXY_URL');

/// For local builds only. Anything passed here can be read out of the app.
const _buildCredential = String.fromEnvironment('TMDB_KEY');

final clockProvider = Provider<DateTime Function()>((_) => DateTime.now);

/// Overridden in main and in tests.
final repositoryProvider = Provider<LibraryRepository>(
  (_) => throw UnimplementedError(),
);

/// The settings as they were at launch, so the first frame has them.
final initialSettingsProvider = Provider<Map<String, String>>((_) => const {});

final _settingsStream = StreamProvider(
  (ref) => ref.watch(repositoryProvider).watchSettings(),
);

final settingsProvider = Provider<AppSettings>(
  (ref) => AppSettings(
    ref.watch(_settingsStream).value ?? ref.watch(initialSettingsProvider),
  ),
);

/// Typed access to the stored preferences.
class AppSettings {
  const AppSettings(this._values);
  final Map<String, String> _values;

  static const onboardedKey = 'onboarded';
  static const nameKey = 'name';
  static const regionKey = 'region';
  static const audioKey = 'audio_languages';
  static const hideSpoilersKey = 'hide_spoilers';
  static const showSpecialsKey = 'show_specials';
  static const servicesCardKey = 'services_card_dismissed';
  static const goalKey = 'monthly_goal_hours';
  static const tmdbKeyKey = 'tmdb_key';
  static const lastOpenedKey = 'last_opened';
  static const gridKey = 'library_grid';

  bool _flag(String key, {bool or = false}) =>
      _values[key] == null ? or : _values[key] == '1';

  bool get onboarded => _flag(onboardedKey);
  String get name => _values[nameKey] ?? '';
  Region get region => regionFor(_values[regionKey] ?? 'IN');
  List<String> get audio =>
      (_values[audioKey] ?? '').split('|').where((s) => s.isNotEmpty).toList();
  bool get hideSpoilers => _flag(hideSpoilersKey, or: true);
  bool get showSpecials => _flag(showSpecialsKey);
  bool get servicesCardDismissed => _flag(servicesCardKey);
  bool get libraryGrid => _flag(gridKey, or: true);
  int get goalHours => int.tryParse(_values[goalKey] ?? '') ?? 20;
  String get tmdbKey => _values[tmdbKeyKey] ?? '';
  String? get lastOpened => _values[lastOpenedKey];
}

/// Today as `yyyy-MM-dd`. Refreshed when the app comes back to the foreground,
/// which makes everything that depends on air dates run again.
class Today extends Notifier<String> {
  @override
  String build() => isoDay(ref.watch(clockProvider)());

  void refresh() => state = isoDay(ref.read(clockProvider)());
}

final todayProvider = NotifierProvider<Today, String>(Today.new);

final catalogProvider = Provider<Catalog>((ref) {
  final (key, region) = ref.watch(
    settingsProvider.select((s) => (s.tmdbKey, s.region.code)),
  );
  final credential = key.isNotEmpty ? key : _buildCredential;
  if (credential.isEmpty && _proxyUrl.isEmpty) return const SampleCatalog();
  final catalog = TmdbCatalog(
    credential: credential,
    region: region,
    // A key the user typed goes to TMDB itself, never to the proxy.
    baseUrl: credential.isEmpty ? _proxyUrl : TmdbCatalog.defaultBaseUrl,
  );
  ref.onDispose(catalog.close);
  return catalog;
});

final libraryProvider = StreamProvider<List<LibraryEntry>>((ref) {
  ref.watch(todayProvider);
  return ref.watch(repositoryProvider).watchLibrary();
});

final calendarProvider = StreamProvider<List<CalendarItem>>((ref) {
  ref.watch(todayProvider);
  return ref.watch(repositoryProvider).watchCalendar();
});

final activityProvider = StreamProvider<List<Activity>>(
  (ref) => ref.watch(repositoryProvider).watchActivity(),
);

final earnedBadgesProvider = StreamProvider<Set<String>>(
  (ref) => ref.watch(repositoryProvider).watchBadges(),
);

final servicesProvider = StreamProvider<List<UserService>>(
  (ref) => ref.watch(repositoryProvider).watchServices(),
);

/// Null until the library has loaded.
final playerProvider = Provider<PlayerProgress?>((ref) {
  ref.watch(todayProvider);
  final library = ref.watch(libraryProvider).value;
  final activity = ref.watch(activityProvider).value;
  final earned = ref.watch(earnedBadgesProvider).value;
  if (library == null || activity == null || earned == null) return null;
  return computeProgress(
    library: library,
    activity: activity,
    alreadyEarned: earned,
    now: ref.watch(clockProvider)(),
  );
});

final monthStatsProvider = Provider<MonthStats?>((ref) {
  ref.watch(todayProvider);
  final library = ref.watch(libraryProvider).value;
  final activity = ref.watch(activityProvider).value;
  if (library == null || activity == null) return null;
  return monthStats(library, activity, ref.watch(clockProvider)());
});

/// The library entry for a title, or null when it isn't in the library.
final entryProvider = Provider.autoDispose.family<LibraryEntry?, String>(
  (ref, id) => ref
      .watch(libraryProvider)
      .value
      ?.where((e) => e.title.id == id)
      .firstOrNull,
);

final titleProvider = StreamProvider.autoDispose.family<TitleRow?, String>(
  (ref, id) => ref.watch(repositoryProvider).watchTitle(id),
);

final episodesProvider = StreamProvider.autoDispose
    .family<List<EpisodeView>, String>(
      (ref, id) => ref.watch(repositoryProvider).watchEpisodes(id),
    );

final movieWatchProvider = StreamProvider.autoDispose
    .family<MovieWatch?, String>(
      (ref, id) => ref.watch(repositoryProvider).watchMovieWatch(id),
    );

/// Makes sure a title's details are in the local database, fetching them when
/// they are missing or more than a day old. A failed refresh of a title that is
/// already cached is ignored, so title pages keep working offline.
final titleLoaderProvider = FutureProvider.autoDispose.family<void, String>((
  ref,
  id,
) async {
  final repo = ref.watch(repositoryProvider);
  final catalog = ref.watch(catalogProvider);
  final cached = await repo.title(id);
  // The built-in samples never replace details that came from TMDB.
  if (cached != null && catalog is SampleCatalog) return;
  final age = cached == null
      ? null
      : ref.read(clockProvider)().millisecondsSinceEpoch - cached.fetchedAt;
  if (age != null && age < const Duration(days: 1).inMilliseconds) return;
  try {
    await repo.cacheDetails(await catalog.details(id));
  } on CatalogException {
    if (cached == null) rethrow;
  }
}, retry: (_, _) => null);

final searchProvider = FutureProvider.autoDispose
    .family<List<TitleSummary>, String>((ref, query) async {
      final catalog = ref.watch(catalogProvider);
      // Wait for a pause in typing before asking the server.
      var cancelled = false;
      ref.onDispose(() => cancelled = true);
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (cancelled) return const [];
      return catalog.search(query);
    }, retry: (_, _) => null);

final discoverProvider =
    FutureProvider<({List<TitleSummary> trending, List<TitleSummary> movies})>((
      ref,
    ) async {
      final catalog = ref.watch(catalogProvider);
      final (trending, movies) = await (
        catalog.trending(),
        catalog.popularMovies(),
      ).wait;
      return (trending: trending, movies: movies);
    }, retry: (_, _) => null);

/// Refreshes old title details in the background, one at a time.
Future<void> refreshStaleTitles(LibraryRepository repo, Catalog catalog) async {
  if (catalog is SampleCatalog) return;
  for (final id in await repo.staleTitles()) {
    try {
      await repo.cacheDetails(await catalog.details(id));
    } on CatalogException {
      // Offline or rate limited. The next launch tries again.
      return;
    }
  }
}
