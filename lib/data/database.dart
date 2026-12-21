import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../app/options.dart';
import '../domain/models.dart';

part 'database.g.dart';

// Rows the user edits carry `updatedAt` (epoch ms) and a `deleted` tombstone so
// a later sync can keep the newest change per row and pass deletions on.

/// Cached title details from the catalog.
@DataClassName('TitleRow')
class Titles extends Table {
  TextColumn get id => text()();
  TextColumn get type => textEnum<MediaType>()();
  TextColumn get name => text()();
  IntColumn get year => integer().nullable()();
  TextColumn get overview => text().withDefault(const Constant(''))();

  /// Pipe-separated.
  TextColumn get genres => text().withDefault(const Constant(''))();
  IntColumn get runtime => integer().nullable()();
  TextColumn get posterPath => text().nullable()();
  TextColumn get backdropPath => text().nullable()();
  TextColumn get releaseDate => text().nullable()();
  TextColumn get trailerUrl => text().nullable()();
  BoolColumn get ended => boolean().withDefault(const Constant(false))();
  TextColumn get castJson => text().withDefault(const Constant('[]'))();
  IntColumn get fetchedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Cached episodes. `ord` is season * 100000 + number, for ordering.
@DataClassName('EpisodeRow')
@TableIndex(name: 'episodes_title_ord', columns: {#titleId, #ord})
@TableIndex(name: 'episodes_air_date', columns: {#airDate})
class Episodes extends Table {
  TextColumn get id => text()();
  TextColumn get titleId => text()();
  IntColumn get season => integer()();
  IntColumn get number => integer()();
  IntColumn get ord => integer()();
  TextColumn get name => text()();
  TextColumn get airDate => text().nullable()();
  IntColumn get runtime => integer().nullable()();
  TextColumn get overview => text().withDefault(const Constant(''))();
  TextColumn get stillPath => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LibraryItem')
class LibraryItems extends Table {
  TextColumn get titleId => text()();
  TextColumn get status => textEnum<WatchStatus>()();

  /// Half-star steps, 0.5 to 5.
  RealColumn get rating => real().nullable()();
  TextColumn get review => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get waitingForDub => text().nullable()();

  /// Whether the title was ever on the watchlist (used by season challenges).
  BoolColumn get wasOnWatchlist =>
      boolean().withDefault(const Constant(false))();
  IntColumn get addedAt => integer()();
  IntColumn get finishedAt => integer().nullable()();
  IntColumn get lastActivityAt => integer()();
  IntColumn get updatedAt => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {titleId};
}

@DataClassName('EpisodeWatch')
@TableIndex(name: 'episode_watches_title', columns: {#titleId})
class EpisodeWatches extends Table {
  TextColumn get episodeId => text()();
  TextColumn get titleId => text()();

  /// When it was watched. Null when the user bulk-marked it and never said.
  IntColumn get watchedAt => integer().nullable()();

  /// When it was logged in the app. Streaks count this.
  IntColumn get loggedAt => integer()();
  TextColumn get service => text().nullable()();
  IntColumn get plays => integer().withDefault(const Constant(1))();
  IntColumn get updatedAt => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {episodeId};
}

/// One row per movie. `plays` counts rewatches.
@DataClassName('MovieWatch')
class MovieWatches extends Table {
  TextColumn get titleId => text()();
  IntColumn get watchedAt => integer().nullable()();
  IntColumn get loggedAt => integer()();
  TextColumn get service => text().nullable()();
  IntColumn get plays => integer().withDefault(const Constant(1))();
  IntColumn get updatedAt => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {titleId};
}

@DataClassName('UserService')
class UserServices extends Table {
  TextColumn get service => text()();
  RealColumn get monthlyPrice => real().nullable()();

  /// The symbol the price was entered in. Null when there is no price.
  TextColumn get currency => text().nullable()();
  IntColumn get updatedAt => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {service};
}

@DataClassName('EarnedBadge')
class EarnedBadges extends Table {
  TextColumn get badgeId => text()();
  IntColumn get earnedAt => integer()();

  @override
  Set<Column> get primaryKey => {badgeId};
}

/// Preferences, as text.
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(
  tables: [
    Titles,
    Episodes,
    LibraryItems,
    EpisodeWatches,
    MovieWatches,
    UserServices,
    EarnedBadges,
    Settings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'media_tracking',
              native: const DriftNativeOptions(
                databaseDirectory: getApplicationSupportDirectory,
              ),
            ),
      );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(userServices, userServices.currency);
        // Prices used to follow the region, so they are in its currency.
        final region = await (select(
          settings,
        )..where((t) => t.key.equals('region'))).getSingleOrNull();
        await (update(
          userServices,
        )..where((t) => t.monthlyPrice.isNotNull())).write(
          UserServicesCompanion(
            currency: Value(regionFor(region?.value ?? 'IN').currency),
          ),
        );
      }
    },
  );
}
