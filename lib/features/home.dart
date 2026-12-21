import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../app/router.dart';
import '../data/library_repository.dart';
import '../domain/library_entry.dart';
import '../domain/models.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'calendar.dart';
import 'slayers.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final library = ref.watch(libraryProvider).value;
    if (library == null) return const Scaffold();
    final upNext = library
        .where(
          (e) => e.item.status == WatchStatus.watching && e.nextEpisode != null,
        )
        .toList();
    final watchlist = library
        .where((e) => e.item.status == WatchStatus.watchlist)
        .toList();
    final bosses = library
        .where((e) => e.isActiveBoss && e.item.status == WatchStatus.watching)
        .toList();
    final coming = (ref.watch(calendarProvider).value ?? const <CalendarItem>[])
        .take(3)
        .toList();
    final hero = upNext.firstOrNull;
    final settings = ref.watch(settingsProvider);
    final showServices =
        library.isNotEmpty &&
        !settings.servicesCardDismissed &&
        (ref.watch(servicesProvider).value?.isEmpty ?? false);

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: hero == null
                ? const Ambient(color: AppColors.amber)
                : Ambient(name: hero.title.name, path: hero.title.posterPath),
          ),
          ScrollHeader(
            revealAt: 24,
            child: ListView(
              padding: const EdgeInsets.only(bottom: tabBarSpace),
              children: [
                if (hero != null)
                  _Hero(hero)
                else
                  const SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
                      child: _Greeting(),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (library.isEmpty)
                        EmptyState(
                          icon: Icons.live_tv_rounded,
                          title: 'What are you watching?',
                          message: 'Add a series or movie and the next episode shows up here.',
                          action: 'Find a title',
                          onAction: () => context.go('/search'),
                        )
                      else if (hero == null)
                        GlassCard(
                          onTap: () => context.go('/search'),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.done_all_rounded,
                                color: AppColors.green,
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  "You're all caught up. Start something new?",
                                  style: AppText.strong,
                                ),
                              ),
                              Icon(
                                Icons.chevron_right_rounded,
                                color: AppColors.muted,
                              ),
                            ],
                          ),
                        ),
                      if (upNext.length > 1) ...[
                        const SectionHeader('Up next'),
                        for (final e in upNext.skip(1)) ...[
                          _UpNextCard(e),
                          const SizedBox(height: 10),
                        ],
                      ],
                      if (showServices) ...[
                        const SizedBox(height: 8),
                        const _ServicesCard(),
                      ],
                      if (bosses.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        SectionHeader(
                          'Active bosses',
                          action: 'All quests',
                          onAction: () => context.openPage('slayers'),
                        ),
                        for (final b in bosses.take(2)) ...[
                          BossCard(b),
                          const SizedBox(height: 10),
                        ],
                      ],
                      if (coming.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        SectionHeader(
                          'Coming up',
                          action: 'Calendar',
                          onAction: () => context.go('/calendar'),
                        ),
                        for (final c in coming) ...[
                          CalendarCard(c, showDate: true),
                          const SizedBox(height: 10),
                        ],
                      ],
                    ],
                  ),
                ),
                if (watchlist.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 10, 20, 0),
                    child: SectionHeader('On your watchlist'),
                  ),
                  SizedBox(
                    height: 168,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: pagePadding,
                      itemCount: watchlist.length.clamp(0, 20),
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (context, i) {
                        final title = watchlist[i].title;
                        return Semantics(
                          button: true,
                          label: title.name,
                          excludeSemantics: true,
                          child: GestureDetector(
                            onTap: () => context.openTitle(title.id),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: Poster(
                                name: title.name,
                                path: title.posterPath,
                                width: 106,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Greeting extends ConsumerWidget {
  const _Greeting();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(clockProvider)();
    final part = switch (now.hour) {
      < 5 => 'night',
      < 12 => 'morning',
      < 17 => 'afternoon',
      _ => 'evening',
    };
    final streak = ref.watch(playerProvider.select((p) => p?.streak ?? 0));
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${DateFormat.EEEE().format(now)} $part',
                style: AppText.small.copyWith(
                  fontSize: 13,
                  color: const Color(0xFFC9CBD3),
                ),
              ),
              const Text('Continue', style: AppText.title),
            ],
          ),
        ),
        if (streak > 0)
          Material(
            color: const Color(0xA0000000),
            shape: const StadiumBorder(
              side: BorderSide(color: Color(0x55FFB547)),
            ),
            child: ButtonInk(
              customBorder: const StadiumBorder(),
              onTap: () => context.openPage('slayers'),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 11,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.local_fire_department_outlined,
                      size: 17,
                      color: AppColors.amber,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '$streak-week streak',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.amber,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Whether the next episode came out since the app was last opened.
bool isNewSinceLastVisit(LibraryEntry e, String? lastOpened) {
  final aired = e.nextEpisode?.airDate;
  return aired != null &&
      lastOpened != null &&
      aired.compareTo(lastOpened) >= 0;
}

String episodeCode(int season, int number) => 'S$season E$number';

Future<void> _markNext(
  BuildContext context,
  WidgetRef ref,
  LibraryEntry entry,
) async {
  final e = entry.nextEpisode!;
  final undo = await ref.read(repositoryProvider).watchEpisode(e);
  if (context.mounted) {
    showToast(
      context,
      '${entry.title.name} ${episodeCode(e.season, e.number)} watched',
      undo: undo,
    );
  }
}

class _Hero extends ConsumerWidget {
  const _Hero(this.entry);
  final LibraryEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final next = entry.nextEpisode!;
    final isNew = isNewSinceLastVisit(
      entry,
      ref.watch(initialSettingsProvider)[AppSettings.lastOpenedKey],
    );
    return Stack(
      children: [
        Positioned.fill(
          child: FadeOut(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Artwork(
                  name: entry.title.name,
                  path: entry.title.backdropPath ?? entry.title.posterPath,
                  width: 780,
                  showName: false,
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x590A0A0C),
                        Color(0x3D0A0A0C),
                        Color(0x660A0A0C),
                        Color(0xCC0A0A0C),
                      ],
                      stops: [0, 0.25, 0.5, 0.75],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _Greeting(),
                const SizedBox(height: 120),
                Row(
                  children: [
                    Tag.type(MediaType.series),
                    if (isNew) ...[
                      const SizedBox(width: 8),
                      const Tag('NEW', color: AppColors.amber, filled: true),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.title.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.display.copyWith(fontSize: 30),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${episodeCode(next.season, next.number)} · ${next.name}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body.copyWith(
                              color: const Color(0xFFD5D9E3),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    _SeasonCount(entry, size: 28),
                  ],
                ),
                const SizedBox(height: 12),
                ProgressLine(entry.seasonProgress),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        'Mark watched',
                        icon: Icons.check_rounded,
                        kind: ButtonKind.white,
                        onPressed: () => _markNext(context, ref, entry),
                      ),
                    ),
                    const SizedBox(width: 8),
                    AppButton(
                      'Details',
                      kind: ButtonKind.soft,
                      expand: false,
                      onPressed: () => context.openTitle(entry.title.id),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SeasonCount extends StatelessWidget {
  const _SeasonCount(this.entry, {required this.size});
  final LibraryEntry entry;
  final double size;

  @override
  Widget build(BuildContext context) => Semantics(
    label:
        '${entry.nextSeasonWatched} of ${entry.nextSeasonTotal} watched this season',
    excludeSemantics: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text.rich(
          TextSpan(
            text: '${entry.nextSeasonWatched}',
            children: [
              TextSpan(
                text: '/${entry.nextSeasonTotal}',
                style: TextStyle(fontSize: size / 2, color: AppColors.muted),
              ),
            ],
          ),
          style: AppText.number.copyWith(fontSize: size),
        ),
        const Text('this season', style: AppText.small),
      ],
    ),
  );
}

class _UpNextCard extends ConsumerWidget {
  const _UpNextCard(this.entry);
  final LibraryEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final next = entry.nextEpisode!;
    final isNew = isNewSinceLastVisit(
      entry,
      ref.watch(initialSettingsProvider)[AppSettings.lastOpenedKey],
    );
    return GlassCard(
      padding: const EdgeInsets.fromLTRB(12, 12, 6, 12),
      onTap: () => context.openTitle(entry.title.id),
      child: Row(
        children: [
          Poster(
            name: entry.title.name,
            path: entry.title.posterPath,
            width: 46,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        entry.title.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.strong,
                      ),
                    ),
                    if (isNew) ...[
                      const SizedBox(width: 8),
                      const Tag('NEW', color: AppColors.amber, filled: true),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  '${episodeCode(next.season, next.number)} · ${next.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.small.copyWith(fontSize: 13),
                ),
                const SizedBox(height: 9),
                Row(
                  children: [
                    Expanded(child: ProgressLine(entry.seasonProgress)),
                    const SizedBox(width: 10),
                    Text(
                      '${entry.nextSeasonWatched}/${entry.nextSeasonTotal}',
                      style: AppText.small,
                    ),
                  ],
                ),
              ],
            ),
          ),
          WatchCheck(
            checked: false,
            label:
                'Mark ${entry.title.name} ${episodeCode(next.season, next.number)} watched',
            onTap: () => _markNext(context, ref, entry),
          ),
        ],
      ),
    );
  }
}

class _ServicesCard extends ConsumerWidget {
  const _ServicesCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repositoryProvider);
    final region = ref.watch(settingsProvider).region;
    return GlassCard(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('Where do you watch?', style: AppText.strong),
              ),
              IconButton(
                tooltip: 'Dismiss',
                onPressed: () =>
                    repo.setSetting(AppSettings.servicesCardKey, '1'),
                icon: const Icon(
                  Icons.close_rounded,
                  size: 18,
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
          const Text(
            'Add your services to see what each hour of watching costs you.',
            style: AppText.small,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final s in region.services.take(3))
                ChoicePill(
                  s,
                  selected: false,
                  onTap: () {
                    repo.putService(s);
                    context.openPage('services');
                  },
                ),
              ChoicePill(
                'More',
                selected: false,
                onTap: () => context.openPage('services'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
