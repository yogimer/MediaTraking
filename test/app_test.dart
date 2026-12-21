import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_tracking/data/catalog.dart';
import 'package:media_tracking/data/sample_catalog.dart';
import 'package:media_tracking/domain/models.dart';

import 'support/fixtures.dart';
import 'support/harness.dart';

void main() {
  setUpAll(AppHarness.loadFonts);

  testWidgets('a new user can track an episode without an account', (
    tester,
  ) async {
    final app = await AppHarness.create(tester);
    await app.start(const SampleCatalog(), onboarded: false);
    await app.tap(find.text('Get started'));
    await app.tap(find.text('Start tracking'));
    await app.tap(find.text('Find a title'));

    await tester.enterText(find.byType(TextField), 'shogun');
    await app.settle();
    await app.tap(find.byTooltip('Add Shōgun'));
    await app.tap(find.text('Watching'));
    await app.tap(find.text('Add to library'));
    expect(find.text('Shōgun added to Watching'), findsOneWidget);

    await app.tab('Home');
    expect(find.text('S1 E1 · Anjin'), findsOneWidget);
    await app.tap(find.text('Mark watched'));
    expect(find.text('S1 E2 · Servants of Two Masters'), findsOneWidget);

    await app.tap(find.text('Undo'));
    expect(find.text('S1 E1 · Anjin'), findsOneWidget);
    expect(find.textContaining('Trophy unlocked'), findsNothing);
    expect(await app.data((repo) => repo.watchBadges().first), isEmpty);
    await app.tab('Profile');
    expect(find.text('Level 1 · 0 XP'), findsOneWidget);
    await app.stop();
  });

  testWidgets('episode list hides spoilers and marks up to here', (
    tester,
  ) async {
    final app = await AppHarness.create(tester);
    final show = series(1, name: 'Mystery', seasons: [3, 4]);
    await app.data((repo) async {
      await repo.cacheDetails(show);
      await repo.setStatus('tv:1', WatchStatus.watching);
    });
    await app.start(FakeCatalog([show]));

    await app.tap(find.text('Details'));
    await app.scrollTo(find.text('Season 2'));
    await app.tap(find.text('Season 2'));
    expect(find.text('Episode 2'), findsOneWidget);
    expect(find.textContaining('S2 part 2'), findsNothing);

    await app.tap(find.text('Episode 2'));
    expect(find.textContaining('S2 part 2'), findsNothing);
    await app.tap(find.text('Watched up to here'));
    expect(find.text('2. S2 part 2'), findsOneWidget);
    // The next one up is shown, the one after it isn't.
    expect(find.text('3. S2 part 3'), findsOneWidget);
    expect(find.text('Episode 4'), findsOneWidget);
    final library = await app.data((repo) => repo.watchLibrary().first);
    expect(library.single.watchedEpisodes, 5);
    await app.stop();
  });

  testWidgets('a movie is added in one tap, completed and rated', (
    tester,
  ) async {
    final app = await AppHarness.create(tester);
    final film = movie(7, name: 'Big Film');
    await app.start(FakeCatalog([film]));
    await app.tab('Search');
    await app.tap(find.text('Movie · 2020').first);
    await app.tap(find.text('Add to watchlist'));
    await app.tap(find.text('Watchlist'));
    await app.tap(find.text('Completed'));
    expect(find.textContaining('Watched Dec 23, 2026'), findsOneWidget);

    await app.tap(find.byIcon(Icons.star_outline_rounded).last);
    final library = await app.data((repo) => repo.watchLibrary().first);
    final entry = library.single;
    expect(entry.item.status, WatchStatus.completed);
    expect(entry.item.rating, greaterThanOrEqualTo(4.5));
    await app.stop();
  });

  testWidgets('going back to search leaves the keyboard closed', (
    tester,
  ) async {
    final app = await AppHarness.create(tester);
    await app.start(FakeCatalog([movie(1, name: 'Found it')]));
    await app.tab('Search');
    await tester.enterText(find.byType(TextField), 'found');
    await app.settle();
    expect(tester.testTextInput.isVisible, isTrue);
    await app.tap(find.text('2020'));
    await app.tap(find.byTooltip('Back'));
    expect(find.text('2020'), findsOneWidget);
    expect(tester.testTextInput.isVisible, isFalse);
    await app.stop();
  });

  testWidgets('screen readers hear buttons and working checkboxes', (
    tester,
  ) async {
    final app = await AppHarness.create(tester);
    final show = series(1, name: 'Mystery');
    await app.data((repo) async {
      await repo.cacheDetails(show);
      await repo.setStatus('tv:1', WatchStatus.watching);
    });
    await app.start(FakeCatalog([show]));
    await app.tap(find.text('Details'));
    await app.scrollTo(find.text('Season 1'));
    expect(
      tester.getSemantics(find.text('Season 1')),
      isSemantics(isButton: true, hasTapAction: true),
    );
    await app.tap(find.text('Season 1'));
    expect(
      tester.getSemantics(find.bySemanticsLabel('Episode 2 watched')),
      isSemantics(
        hasCheckedState: true,
        isChecked: false,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(find.text('Episode 2')),
      isSemantics(isButton: true, hasTapAction: true),
    );
    await app.stop();
  });

  testWidgets('search errors offer a retry', (tester) async {
    final app = await AppHarness.create(tester);
    final catalog = FakeCatalog([movie(1, name: 'Found it')])
      ..error = const CatalogException('No connection.');
    await app.start(catalog);
    await app.tab('Search');
    await tester.enterText(find.byType(TextField), 'found');
    await app.settle();
    expect(find.text('No connection.'), findsOneWidget);
    catalog.error = null;
    await app.tap(find.text('Try again'));
    expect(find.byTooltip('Add Found it'), findsOneWidget);
    await app.stop();
  });

  testWidgets('every screen fits a small phone with large text', (
    tester,
  ) async {
    final app = await AppHarness.create(tester);
    tester.view.physicalSize = const Size(320, 640) * 2;
    tester.platformDispatcher.textScaleFactorTestValue = 1.4;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final shows = [
      series(
        1,
        name: 'A show with quite a long name',
        seasons: [30],
        unaired: 3,
      ),
      series(2, name: 'Another', seasons: [8, 8]),
    ];
    await app.data((repo) async {
      for (final s in shows) {
        await repo.cacheDetails(s);
        await repo.setStatus(s.summary.id, WatchStatus.watching);
      }
      await repo.putService('Netflix', monthlyPrice: 649);
      final episodes = await repo.watchEpisodes('tv:1').first;
      await repo.watchUpTo(episodes[9].episode);
    });
    // Layout overflows fail the test by themselves.
    await app.start(FakeCatalog(shows));
    for (final tab in ['Search', 'Library', 'Calendar', 'Profile']) {
      await app.tab(tab);
    }
    for (final page in ['See all', 'Streaming services', 'Settings']) {
      await app.tab('Profile');
      await app.scrollTo(find.text(page));
      await app.tap(find.text(page));
      await app.tap(find.byTooltip('Back').last);
    }
    await app.tab('Home');
    await app.tap(find.text('Details'));
    await app.stop();
  });
}
