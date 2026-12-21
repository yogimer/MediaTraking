import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/progress.dart';
import '../ui/theme.dart';
import 'providers.dart';
import 'router.dart';

class MediaTrackingApp extends ConsumerStatefulWidget {
  const MediaTrackingApp({super.key});

  @override
  ConsumerState<MediaTrackingApp> createState() => _MediaTrackingAppState();
}

class _MediaTrackingAppState extends ConsumerState<MediaTrackingApp> {
  final _messenger = GlobalKey<ScaffoldMessengerState>();
  late final GoRouter _router = buildRouter(
    onboarded:
        ref.read(initialSettingsProvider)[AppSettings.onboardedKey] == '1',
  );
  late final AppLifecycleListener _lifecycle;
  bool _celebrated = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _onOpen);
    unawaited(_onOpen());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _router.dispose();
    super.dispose();
  }

  Future<void> _onOpen() async {
    final repo = ref.read(repositoryProvider);
    // Not during build: this runs from initState on launch.
    await Future<void>.delayed(Duration.zero);
    if (!mounted) return;
    ref.read(todayProvider.notifier).refresh();
    final catalog = ref.read(catalogProvider);
    await repo.setSetting(AppSettings.lastOpenedKey, ref.read(todayProvider));
    await refreshStaleTitles(repo, catalog);
  }

  /// Saves newly earned badges. Shows one of them, at most once per session.
  Future<void> _onProgress(PlayerProgress? progress) async {
    final saved = ref.read(earnedBadgesProvider).value;
    if (progress == null || saved == null) return;
    if (progress.earned.difference(saved).isEmpty) return;
    final fresh = await ref.read(repositoryProvider).awardBadges();
    if (fresh.isEmpty || _celebrated) return;
    final badge = badges.where((b) => fresh.contains(b.id)).last;
    _messenger.currentState?.showSnackBar(
      SnackBar(
        persist: false,
        onVisible: () => _celebrated = true,
        content: Row(
          children: [
            const Icon(Icons.emoji_events_rounded, color: AppColors.amber),
            const SizedBox(width: 10),
            Expanded(
              child: Text('Trophy unlocked: ${badge.name}  +${badge.xp} XP'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(playerProvider, (_, next) => unawaited(_onProgress(next)));
    return MaterialApp.router(
      title: 'MediaTracking',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      scaffoldMessengerKey: _messenger,
      routerConfig: _router,
    );
  }
}

String errorText(Object error) => switch (error) {
  ParallelWaitError(:final errors) => switch (errors) {
    (AsyncError(:final error), _) => '$error',
    (_, AsyncError(:final error)) => '$error',
    _ => 'Something went wrong.',
  },
  _ => '$error',
};
