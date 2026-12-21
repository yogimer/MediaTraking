import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../app/router.dart';
import '../data/library_repository.dart';
import '../domain/library_entry.dart';
import '../domain/models.dart';
import '../domain/progress.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'home.dart';

enum LibrarySort {
  recent('Recently active'),
  added('Recently added'),
  name('Name'),
  rating('Your rating'),
  year('Release year');

  const LibrarySort(this.label);
  final String label;

  int compare(LibraryEntry a, LibraryEntry b) => switch (this) {
    recent => b.item.lastActivityAt.compareTo(a.item.lastActivityAt),
    added => b.item.addedAt.compareTo(a.item.addedAt),
    name => a.title.name.toLowerCase().compareTo(b.title.name.toLowerCase()),
    rating => (b.item.rating ?? 0).compareTo(a.item.rating ?? 0),
    year => (b.title.year ?? 0).compareTo(a.title.year ?? 0),
  };
}

class LibraryPage extends ConsumerStatefulWidget {
  const LibraryPage({super.key});

  @override
  ConsumerState<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends ConsumerState<LibraryPage> {
  var _type = MediaType.series;

  /// Null until the user picks one. The first status that has titles is shown.
  WatchStatus? _status;
  String? _genre;
  var _sort = LibrarySort.recent;

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(libraryProvider).value;
    if (all == null) return const Scaffold();
    final ofType = all.where((e) => e.title.type == _type).toList();
    final counts = {
      for (final s in WatchStatus.values)
        s: ofType.where((e) => e.item.status == s).length,
    };
    final statuses = [
      if (_type == MediaType.series) WatchStatus.watching,
      WatchStatus.watchlist,
      WatchStatus.completed,
      if (_type == MediaType.movie && counts[WatchStatus.watching]! > 0)
        WatchStatus.watching,
      WatchStatus.paused,
      WatchStatus.dropped,
    ];
    final status = statuses.contains(_status)
        ? _status!
        : statuses.firstWhere(
            (s) => counts[s]! > 0,
            orElse: () => statuses.first,
          );
    final genres = {
      for (final e in ofType) ...splitGenres(e.title.genres),
    }.toList()..sort();
    final genre = genres.contains(_genre) ? _genre : null;
    final shown =
        ofType
            .where(
              (e) =>
                  e.item.status == status &&
                  (genre == null ||
                      splitGenres(e.title.genres).contains(genre)),
            )
            .toList()
          ..sort(_sort.compare);
    final grid = ref.watch(settingsProvider).libraryGrid;

    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: Ambient(color: AppColors.series)),
          TopFade(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    statusBarSpace(context) + 16,
                    20,
                    0,
                  ),
                  sliver: SliverList.list(
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Text('Library', style: AppText.display),
                          ),
                          CircleIconButton(
                            icon: Icons.search_rounded,
                            label: 'Search',
                            onTap: () => context.go('/search'),
                          ),
                          const SizedBox(width: 8),
                          CircleIconButton(
                            icon: Icons.filter_list_rounded,
                            label: 'Filter by genre',
                            badge: genre != null,
                            onTap: () async {
                              final picked = await askChoice(
                                context,
                                title: 'Genre',
                                options: [
                                  ('All genres', ''),
                                  for (final g in genres) (g, g),
                                ],
                                selected: genre ?? '',
                              );
                              if (picked != null) {
                                setState(
                                  () => _genre = picked.isEmpty ? null : picked,
                                );
                              }
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const _StatsStrip(),
                      const SizedBox(height: 14),
                      _TypeSwitch(
                        value: _type,
                        counts: {
                          for (final t in MediaType.values)
                            t: all.where((e) => e.title.type == t).length,
                        },
                        onChanged: (t) => setState(() {
                          _type = t;
                          _status = null;
                          _genre = null;
                        }),
                      ),
                    ],
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 68,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: pagePadding,
                      itemCount: statuses.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (_, i) => Center(
                        child: ChoicePill(
                          '${statuses[i].label}  ${counts[statuses[i]]}',
                          selected: statuses[i] == status,
                          color: AppColors.of(_type),
                          onTap: () => setState(() => _status = statuses[i]),
                        ),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 12, 4),
                  sliver: SliverToBoxAdapter(
                    child: Row(
                      children: [
                        TextButton.icon(
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            foregroundColor: AppColors.muted,
                          ),
                          onPressed: () async {
                            final picked = await askChoice(
                              context,
                              title: 'Sort by',
                              options: [
                                for (final s in LibrarySort.values)
                                  (s.label, s),
                              ],
                              selected: _sort,
                            );
                            if (picked != null) setState(() => _sort = picked);
                          },
                          icon: const Icon(Icons.swap_vert_rounded, size: 18),
                          label: Text(_sort.label),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: grid ? 'Show as list' : 'Show as grid',
                          onPressed: () => ref
                              .read(repositoryProvider)
                              .setSetting(
                                AppSettings.gridKey,
                                grid ? '0' : '1',
                              ),
                          icon: Icon(
                            grid
                                ? Icons.view_list_rounded
                                : Icons.grid_view_rounded,
                            size: 20,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (shown.isEmpty)
                  SliverToBoxAdapter(
                    child: EmptyState(
                      icon: Icons.video_library_outlined,
                      title: 'Nothing here yet',
                      message: genre != null
                          ? 'No $genre titles in ${status.label}.'
                          : 'Titles you mark as ${status.label} show up here.',
                      action: genre == null ? 'Find a title' : 'Clear filter',
                      onAction: genre == null
                          ? () => context.go('/search')
                          : () => setState(() => _genre = null),
                    ),
                  )
                else if (grid)
                  SliverPadding(
                    padding: pagePadding,
                    sliver: SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 140,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 16,
                        mainAxisExtent:
                            _posterHeight(context) +
                            MediaQuery.textScalerOf(context).scale(44),
                      ),
                      itemCount: shown.length,
                      itemBuilder: (_, i) => _GridTile(shown[i]),
                    ),
                  )
                else
                  SliverPadding(
                    padding: pagePadding,
                    sliver: SliverList.builder(
                      itemCount: shown.length,
                      itemBuilder: (_, i) => _ListTile(shown[i]),
                    ),
                  ),
                const SliverPadding(
                  padding: EdgeInsets.only(bottom: tabBarSpace),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// The height of a 2:3 poster in the grid, matching the delegate's columns.
  static double _posterHeight(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width - 40;
    final columns = (width / (140 + 12)).ceil();
    return (width - 12 * (columns - 1)) / columns * 1.5;
  }
}

/// What to say under a title, depending on where the user is in it.
String entryCaption(LibraryEntry e) {
  final next = e.nextEpisode;
  if (e.isSeries && next != null) {
    return '${episodeCode(next.season, next.number)} next';
  }
  if (e.isSeries && e.item.status == WatchStatus.watching) return 'Caught up';
  return switch (e.item.rating) {
    final r? => '★ ${r.toStringAsFixed(1)}',
    null => '${e.title.year ?? ''}',
  };
}

class _GridTile extends StatelessWidget {
  const _GridTile(this.entry);
  final LibraryEntry entry;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: '${entry.title.name}, ${entryCaption(entry)}',
    excludeSemantics: true,
    child: GestureDetector(
      onTap: () => context.openTitle(entry.title.id),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Poster(name: entry.title.name, path: entry.title.posterPath),
              if (entry.isSeries &&
                  entry.progress > 0 &&
                  entry.item.status != WatchStatus.completed)
                Positioned(
                  left: 8,
                  right: 8,
                  bottom: 8,
                  child: ProgressLine(entry.progress, height: 5),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            entry.title.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.strong.copyWith(fontSize: 13),
          ),
          Text(
            entryCaption(entry),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.small,
          ),
        ],
      ),
    ),
  );
}

class _ListTile extends StatelessWidget {
  const _ListTile(this.entry);
  final LibraryEntry entry;

  @override
  Widget build(BuildContext context) => ButtonInk(
    onTap: () => context.openTitle(entry.title.id),
    borderRadius: BorderRadius.circular(16),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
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
                Text(entry.title.name, style: AppText.strong),
                const SizedBox(height: 4),
                Text(entryCaption(entry), style: AppText.small),
                if (entry.isSeries && entry.progress > 0) ...[
                  const SizedBox(height: 8),
                  ProgressLine(entry.progress, height: 5),
                ],
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
        ],
      ),
    ),
  );
}

class _StatsStrip extends ConsumerWidget {
  const _StatsStrip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(playerProvider);
    final facts = player?.facts;
    return GlassCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (final (value, unit, label, color) in [
            ('${facts?.hours ?? 0}', 'h', 'watched', AppColors.text),
            (
              '${facts?.finishedSeries ?? 0}',
              '',
              'series done',
              AppColors.text,
            ),
            ('${facts?.movies ?? 0}', '', 'movies', AppColors.text),
            ('${player?.level ?? levelForXp(0)}', '', 'level', AppColors.amber),
          ])
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      text: value,
                      children: [
                        TextSpan(
                          text: unit,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                    style: AppText.number.copyWith(color: color),
                  ),
                  const SizedBox(height: 2),
                  Text(label, style: AppText.small),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _TypeSwitch extends StatelessWidget {
  const _TypeSwitch({
    required this.value,
    required this.counts,
    required this.onChanged,
  });
  final MediaType value;
  final Map<MediaType, int> counts;
  final ValueChanged<MediaType> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: const Color(0x0DFFFFFF),
      borderRadius: BorderRadius.circular(26),
      border: Border.all(color: AppColors.line),
    ),
    child: Row(
      children: [
        for (final t in MediaType.values)
          Expanded(
            child: Semantics(
              button: true,
              selected: t == value,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(t),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t == value
                        ? AppColors.text
                        : const Color(0x00F2F2F5),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Text(
                    '${t == MediaType.series ? 'Series' : 'Movies'}  ${counts[t]}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: t == value ? AppColors.ink : AppColors.text,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
