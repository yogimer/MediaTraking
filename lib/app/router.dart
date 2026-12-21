import 'dart:ui';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/calendar.dart';
import '../features/episodes.dart';
import '../features/home.dart';
import '../features/library.dart';
import '../features/onboarding.dart';
import '../features/profile.dart';
import '../features/search.dart';
import '../features/services.dart';
import '../features/settings.dart';
import '../features/slayers.dart';
import '../features/title_page.dart';
import '../features/trophies.dart';
import '../ui/theme.dart';

const _tabs = [
  ('home', 'Home', Icons.home_outlined),
  ('search', 'Search', Icons.search_rounded),
  ('library', 'Library', Icons.video_library_outlined),
  ('calendar', 'Calendar', Icons.calendar_today_outlined),
  ('profile', 'Profile', Icons.person_outline_rounded),
];

/// Pages that open on top of any tab and keep that tab selected.
List<RouteBase> _sharedRoutes() => [
  GoRoute(
    path: 'title/:id',
    builder: (_, state) => TitlePage(id: state.pathParameters['id']!),
    routes: [
      GoRoute(
        path: 'episodes',
        builder: (_, state) => EpisodesPage(
          titleId: state.pathParameters['id']!,
          initialSeason: int.tryParse(
            state.uri.queryParameters['season'] ?? '',
          ),
        ),
      ),
    ],
  ),
  GoRoute(path: 'slayers', builder: (_, _) => const SlayersPage()),
  GoRoute(path: 'trophies', builder: (_, _) => const TrophiesPage()),
  GoRoute(path: 'services', builder: (_, _) => const ServicesPage()),
  GoRoute(path: 'settings', builder: (_, _) => const SettingsPage()),
  GoRoute(path: 'title-data', builder: (_, _) => const TitleDataPage()),
];

extension Navigation on BuildContext {
  /// Opens [page] inside the current tab.
  void openPage(String page) {
    final tab = GoRouter.of(this).state.uri.pathSegments.first;
    push('/$tab/$page');
  }

  void openTitle(String id) => openPage('title/${Uri.encodeComponent(id)}');

  void openEpisodes(String id, {int? season}) => openPage(
    'title/${Uri.encodeComponent(id)}/episodes${season == null ? '' : '?season=$season'}',
  );
}

GoRouter buildRouter({required bool onboarded}) => GoRouter(
  initialLocation: onboarded ? '/home' : '/welcome',
  routes: [
    GoRoute(path: '/welcome', builder: (_, _) => const WelcomePage()),
    GoRoute(path: '/languages', builder: (_, _) => const LanguagesPage()),
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => _Shell(shell),
      branches: [
        for (final (path, _, _) in _tabs)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/$path',
                builder: (_, _) => switch (path) {
                  'home' => const HomePage(),
                  'search' => const SearchPage(),
                  'library' => const LibraryPage(),
                  'calendar' => const CalendarPage(),
                  _ => const ProfilePage(),
                },
                routes: _sharedRoutes(),
              ),
            ],
          ),
      ],
    ),
  ],
);

class _Shell extends StatelessWidget {
  const _Shell(this.shell);
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) => Scaffold(
    extendBody: true,
    body: shell,
    bottomNavigationBar: _TabBar(
      index: shell.currentIndex,
      onSelect: (i) =>
          shell.goBranch(i, initialLocation: i == shell.currentIndex),
    ),
  );
}

class _TabBar extends StatelessWidget {
  const _TabBar({required this.index, required this.onSelect});
  final int index;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) => SafeArea(
    minimum: const EdgeInsets.fromLTRB(14, 0, 14, 14),
    child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0xCC000000),
            blurRadius: 30,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: const Color(0xC814141A),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: const Color(0x1FFFFFFF)),
            ),
            child: Row(
              children: [
                for (final (i, (_, label, icon)) in _tabs.indexed)
                  if (i == index)
                    _TabItem(
                      label: label,
                      icon: icon,
                      selected: true,
                      onTap: () => onSelect(i),
                    )
                  else
                    Expanded(
                      child: _TabItem(
                        label: label,
                        icon: icon,
                        selected: false,
                        onTap: () => onSelect(i),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    label: label,
    excludeSemantics: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        height: 48,
        padding: EdgeInsets.symmetric(horizontal: selected ? 16 : 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: selected ? AppColors.amber : const Color(0x00FFB547),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color: selected ? AppColors.onAmber : AppColors.muted,
            ),
            if (selected) ...[
              const SizedBox(width: 6),
              Text(
                label,
                textScaler: TextScaler.noScaling,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onAmber,
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}
