import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_tracking/app/app.dart';
import 'package:media_tracking/app/providers.dart';
import 'package:media_tracking/data/catalog.dart';
import 'package:media_tracking/data/library_repository.dart';

import 'fixtures.dart';

/// Runs the whole app on an in-memory database, on a phone-sized screen.
class AppHarness {
  AppHarness(this.tester, this.repo, this.clock);
  final WidgetTester tester;
  final LibraryRepository repo;
  final TestClock clock;

  static Future<AppHarness> create(WidgetTester tester) async {
    tester.view
      ..physicalSize = const Size(390, 844) * 2
      ..devicePixelRatio = 2
      ..padding = const FakeViewPadding(top: 94, bottom: 40);
    addTearDown(tester.view.reset);
    final (repo, clock) = testRepository();
    return AppHarness(tester, repo, clock);
  }

  /// Runs database work outside the fake clock, where it can finish.
  Future<T> data<T>(Future<T> Function(LibraryRepository repo) work) async =>
      (await tester.runAsync(() => work(repo))) as T;

  Future<void> start(Catalog catalog, {bool onboarded = true}) async {
    final settings = await data((repo) async {
      if (onboarded) await repo.setSetting(AppSettings.onboardedKey, '1');
      return repo.settings();
    });
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          repositoryProvider.overrideWithValue(repo),
          initialSettingsProvider.overrideWithValue(settings),
          clockProvider.overrideWithValue(clock.call),
          catalogProvider.overrideWithValue(catalog),
        ],
        child: const MediaTrackingApp(),
      ),
    );
    await settle();
  }

  Future<void> settle() async {
    // Database streams deliver over several turns, so pump past each of them.
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> tap(Finder finder) async {
    await tester.tap(finder);
    await settle();
  }

  /// Scrolls the page down until [finder] can be tapped.
  Future<void> scrollTo(Finder finder) async {
    for (var i = 0; i < 20 && finder.hitTestable().evaluate().isEmpty; i++) {
      await tester.dragFrom(
        tester.view.physicalSize.center(Offset.zero) / 2,
        const Offset(0, -120),
      );
      await settle();
    }
  }

  /// Taps a bottom tab by its name.
  Future<void> tab(String name) => tap(find.bySemanticsLabel(name).last);

  /// Unmounts the app so its database streams and timers end with the test.
  Future<void> stop() async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
    await tester.runAsync(repo.db.close);
  }

  /// Call from setUpAll: file reads never finish inside testWidgets.
  static Future<void> loadFonts() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    for (final (family, files) in const [
      (
        'Inter',
        [
          'assets/fonts/Inter-400.ttf',
          'assets/fonts/Inter-600.ttf',
          'assets/fonts/Inter-700.ttf',
        ],
      ),
      ('SpaceGrotesk', ['assets/fonts/SpaceGrotesk-700.ttf']),
      ('MaterialIcons', ['fonts/MaterialIcons-Regular.otf']),
    ]) {
      final loader = FontLoader(family);
      for (final f in files) {
        loader.addFont(rootBundle.load(f));
      }
      await loader.load();
    }
  }
}
