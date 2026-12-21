# MediaTracking

A Flutter app for Android and iOS that tracks the movies and series you watch.
Everything is stored on the phone and works offline.

## Run it

Needs Flutter 3.50 or later.

```sh
flutter pub get
flutter run
```

Without a TMDB key the app has 14 built-in sample titles. To search everything,
get a free key at <https://www.themoviedb.org/settings/api> and either paste it
in the app under Settings > Title data, or pass it to a local build:

```sh
flutter run --dart-define=TMDB_KEY=your_key
```

Never release a build made with `TMDB_KEY`, because the key can be read out of
the app. A released app should use a proxy that holds the key:
`--dart-define=TMDB_PROXY_URL=https://...`. A paid app also needs a commercial
license from TMDB.

## Code

| Folder | What's in it |
| --- | --- |
| `lib/domain` | Plain models, and the rules for streaks, XP, bosses and trophies |
| `lib/data` | Drift database, library repository, TMDB client, export |
| `lib/app` | Providers, router, settings |
| `lib/features` | One file per screen |
| `lib/ui` | Theme and shared widgets |

After changing a table in `lib/data/database.dart`, raise `schemaVersion`, add a
migration, and run `dart run build_runner build`.

## Test

```sh
flutter analyze
flutter test
```

Every push runs the tests and builds an Android APK, which is attached to the
run under the Actions tab.
