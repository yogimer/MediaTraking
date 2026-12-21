import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app/app.dart';
import '../app/options.dart';
import '../app/providers.dart';
import '../app/router.dart';
import '../data/database.dart';
import '../data/library_repository.dart';
import '../domain/library_entry.dart';
import '../domain/models.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'home.dart';
import 'slayers.dart';

class TitlePage extends ConsumerWidget {
  const TitlePage({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final title = ref.watch(titleProvider(id)).value;
    final loading = ref.watch(titleLoaderProvider(id));
    return Scaffold(
      body: Stack(
        children: [
          if (title != null) ...[
            Positioned.fill(
              child: Ambient(name: title.name, path: title.posterPath),
            ),
            // By then the big title has scrolled up to the back button.
            ScrollHeader(revealAt: 220, title: title.name, child: _Body(title)),
          ] else if (loading.hasError)
            Center(
              child: EmptyState(
                icon: Icons.cloud_off_rounded,
                title: "Couldn't load this title",
                message: errorText(loading.error!),
                action: 'Try again',
                onAction: () => ref.invalidate(titleLoaderProvider(id)),
              ),
            )
          else
            const Center(child: CircularProgressIndicator()),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
              child: CircleIconButton(
                icon: Icons.arrow_back_ios_new_rounded,
                label: 'Back',
                onTap: () => Navigator.of(context).maybePop(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body(this.title);
  final TitleRow title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entry = ref.watch(entryProvider(title.id));
    final isSeries = title.type == MediaType.series;
    final cast = [
      for (final c in jsonDecode(title.castJson) as List)
        CastMember.fromJson(c as Map<String, Object?>),
    ];
    return ListView(
      padding: const EdgeInsets.only(bottom: tabBarSpace),
      children: [
        _Header(title),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _StatusButton(title, entry),
              const SizedBox(height: 10),
              _Actions(title, entry),
              if (entry != null) ...[
                const SizedBox(height: 14),
                if (isSeries && entry.totalEpisodes > 0) ...[
                  _SeriesProgress(entry),
                  const SizedBox(height: 14),
                ],
                if (entry.isActiveBoss) ...[
                  BossCard(entry, tappable: false),
                  const SizedBox(height: 14),
                ],
                _RatingCard(title, entry),
                if (entry.item.waitingForDub case final language?) ...[
                  const SizedBox(height: 10),
                  GlassCard(
                    tint: AppColors.amber,
                    child: Row(
                      children: [
                        const Icon(
                          Icons.record_voice_over_outlined,
                          size: 20,
                          color: AppColors.amber,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Waiting for the $language dub',
                            style: AppText.strong.copyWith(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
              const SizedBox(height: 16),
              if (title.overview.isNotEmpty) _Synopsis(title.overview),
              if (title.trailerUrl case final url?)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    onPressed: () async {
                      final opened = await launchUrl(
                        Uri.parse(url),
                        mode: LaunchMode.externalApplication,
                      );
                      if (!opened && context.mounted) {
                        showToast(context, "Couldn't open the trailer.");
                      }
                    },
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Watch trailer'),
                  ),
                ),
              if (isSeries) _Seasons(title.id),
              if (cast.isNotEmpty) ...[
                const SizedBox(height: 12),
                const SectionHeader('Cast'),
                CardGroup(
                  children: [
                    for (final c in cast.take(6))
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 11,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                c.name,
                                style: AppText.strong.copyWith(fontSize: 14),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                c.role,
                                textAlign: TextAlign.right,
                                style: AppText.small,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
              if (entry != null) ...[
                const SizedBox(height: 16),
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: AppColors.muted),
                  onPressed: () async {
                    final undo = await ref
                        .read(repositoryProvider)
                        .remove(title.id);
                    if (context.mounted) {
                      showToast(context, '${title.name} removed', undo: undo);
                    }
                  },
                  child: const Text('Remove from library'),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.title);
  final TitleRow title;

  @override
  Widget build(BuildContext context) {
    final facts = [
      ...splitGenres(title.genres).take(2),
      if (title.year != null) '${title.year}',
      if (title.runtime != null) formatMinutes(title.runtime!),
      if (title.type == MediaType.series && title.ended) 'Ended',
    ];
    return SizedBox(
      height: 360,
      child: Stack(
        fit: StackFit.expand,
        children: [
          FadeOut(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Artwork(
                  name: title.name,
                  path: title.posterPath ?? title.backdropPath,
                  width: 780,
                  showName: false,
                  alignment: const Alignment(0, -0.5),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x400A0A0C),
                        Color(0x1F0A0A0C),
                        Color(0x470A0A0C),
                        Color(0xCC0A0A0C),
                      ],
                      stops: [0, 0.25, 0.5, 0.8],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: pagePadding,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title.name,
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.display.copyWith(fontSize: 34),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    facts.join(' · '),
                    textAlign: TextAlign.center,
                    style: AppText.small.copyWith(
                      fontSize: 13,
                      color: const Color(0xFFC9CBD3),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Adds the title in one tap, or changes its status once it's in the library.
class _StatusButton extends ConsumerWidget {
  const _StatusButton(this.title, this.entry);
  final TitleRow title;
  final LibraryEntry? entry;

  Future<void> _set(
    BuildContext context,
    WidgetRef ref,
    WatchStatus status,
  ) async {
    final undo = await ref.read(repositoryProvider).setStatus(title.id, status);
    if (context.mounted) {
      showToast(context, '${title.name}: ${status.label}', undo: undo);
    }
  }

  Future<void> _choose(BuildContext context, WidgetRef ref) async {
    final picked = await askChoice(
      context,
      title: 'Status',
      options: [for (final s in WatchStatus.values) (s.label, s)],
      selected: entry?.item.status,
    );
    if (picked != null && picked != entry?.item.status && context.mounted) {
      await _set(context, ref, picked);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (entry case final entry?) {
      return AppButton(
        entry.item.status.label,
        kind: ButtonKind.white,
        icon: Icons.check_rounded,
        trailingIcon: Icons.expand_more_rounded,
        onPressed: () => _choose(context, ref),
      );
    }
    return Row(
      children: [
        Expanded(
          child: AppButton(
            'Add to watchlist',
            icon: Icons.add_rounded,
            onPressed: () => _set(context, ref, WatchStatus.watchlist),
          ),
        ),
        const SizedBox(width: 8),
        CircleIconButton(
          icon: Icons.expand_more_rounded,
          label: 'Add with another status',
          onTap: () => _choose(context, ref),
        ),
      ],
    );
  }
}

class _Actions extends ConsumerWidget {
  const _Actions(this.title, this.entry);
  final TitleRow title;
  final LibraryEntry? entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repositoryProvider);
    final item = entry?.item;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        if (item != null) ...[
          _Action(
            icon: Icons.rate_review_outlined,
            label: 'Review',
            active: item.review.isNotEmpty,
            onTap: () async {
              final text = await askText(
                context,
                title: 'Your review',
                initial: item.review,
                hint: 'What did you think?',
                lines: 4,
              );
              if (text != null) await repo.setReview(title.id, text);
            },
          ),
          _Action(
            icon: Icons.sticky_note_2_outlined,
            label: 'Notes',
            active: item.notes.isNotEmpty,
            onTap: () async {
              final text = await askText(
                context,
                title: 'Private notes',
                initial: item.notes,
                hint: 'Only you see these',
                lines: 4,
              );
              if (text != null) await repo.setNotes(title.id, text);
            },
          ),
          _Action(
            icon: Icons.record_voice_over_outlined,
            label: 'Dub',
            active: item.waitingForDub != null,
            onTap: () async {
              final mine = ref.read(settingsProvider).audio;
              final picked = await askChoice(
                context,
                title: 'Waiting for a dub in',
                options: [
                  if (item.waitingForDub != null) ('Not waiting', ''),
                  for (final l in {...mine, ...audioLanguages}) (l, l),
                ],
                selected: item.waitingForDub,
              );
              if (picked != null) {
                await repo.setWaitingForDub(
                  title.id,
                  picked.isEmpty ? null : picked,
                );
              }
            },
          ),
        ],
        _Action(
          icon: Icons.ios_share_rounded,
          label: 'Share',
          onTap: () {
            final [kind, tmdbId] = title.id.split(':');
            SharePlus.instance.share(
              ShareParams(
                text: '${title.name} https://www.themoviedb.org/$kind/$tmdbId',
              ),
            );
          },
        ),
      ],
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.amber : AppColors.text;
    return Semantics(
      button: true,
      selected: active,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 68, minHeight: 56),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 21, color: color),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SeriesProgress extends ConsumerWidget {
  const _SeriesProgress(this.entry);
  final LibraryEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final next = entry.nextEpisode;
    return Column(
      children: [
        Row(
          children: [
            ProgressRing(
              value: entry.progress,
              color: AppColors.series,
              child: Text(
                '${(entry.progress * 100).floor()}%',
                style: AppText.number.copyWith(fontSize: 19),
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      text: '${entry.watchedEpisodes}',
                      children: [
                        TextSpan(
                          text: ' / ${entry.totalEpisodes} episodes',
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                    style: AppText.number,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    entry.remainingMinutes > 0
                        ? 'About ${formatMinutes(entry.remainingMinutes)} left'
                        : next == null
                        ? 'All caught up'
                        : '',
                    style: AppText.small.copyWith(fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (next != null) ...[
          const SizedBox(height: 14),
          GlassCard(
            padding: const EdgeInsets.fromLTRB(16, 6, 6, 6),
            onTap: () =>
                context.openEpisodes(entry.title.id, season: next.season),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Next: ${episodeCode(next.season, next.number)}',
                        style: AppText.small,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        next.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.strong,
                      ),
                    ],
                  ),
                ),
                WatchCheck(
                  checked: false,
                  label:
                      'Mark ${episodeCode(next.season, next.number)} watched',
                  onTap: () async {
                    final undo = await ref
                        .read(repositoryProvider)
                        .watchEpisode(next);
                    if (context.mounted) {
                      showToast(
                        context,
                        '${episodeCode(next.season, next.number)} watched',
                        undo: undo,
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _RatingCard extends ConsumerWidget {
  const _RatingCard(this.title, this.entry);
  final TitleRow title;
  final LibraryEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repositoryProvider);
    final item = entry.item;
    final watch = title.type == MediaType.movie
        ? ref.watch(movieWatchProvider(title.id)).value
        : null;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Your rating', style: AppText.strong)),
              StarRating(
                value: item.rating,
                onChanged: (r) => repo.setRating(title.id, r),
              ),
            ],
          ),
          if (item.review.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              item.review,
              style: AppText.body.copyWith(color: AppColors.text),
            ),
          ],
          if (item.notes.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text('Notes: ${item.notes}', style: AppText.body),
          ],
          if (watch != null) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    watchSummary(watch.watchedAt, watch.service, watch.plays),
                    style: AppText.small,
                  ),
                ),
                TextButton(
                  onPressed: () => showWatchSheet(
                    context,
                    title: title.name,
                    actions: (sheet) => [
                      RowTile(
                        icon: Icons.replay_rounded,
                        title: 'Watched it again today',
                        onTap: () async {
                          Navigator.pop(sheet);
                          final undo = await repo.rewatchMovie(watch);
                          if (context.mounted) {
                            showToast(context, 'Rewatch logged', undo: undo);
                          }
                        },
                      ),
                      ...watchDetailActions(
                        context,
                        sheet,
                        ref,
                        watchedAt: watch.watchedAt,
                        service: watch.service,
                        onDate: (d) => repo.setMovieDate(watch, d),
                        onService: (s) => repo.setMovieService(watch, s),
                      ),
                    ],
                  ),
                  child: const Text('Edit'),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

String watchSummary(int? watchedAt, String? service, int plays) => [
  watchedAt == null
      ? 'Watched, no date'
      : 'Watched ${DateFormat.yMMMd().format(DateTime.fromMillisecondsSinceEpoch(watchedAt))}',
  if (service != null) 'on $service',
  if (plays > 1) '· $plays times',
].join(' ');

Future<void> showWatchSheet(
  BuildContext context, {
  required String title,
  String? subtitle,
  required List<Widget> Function(BuildContext sheet) actions,
}) => showModalBottomSheet<void>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  constraints: BoxConstraints(
    maxHeight: MediaQuery.sizeOf(context).height * 0.8,
  ),
  builder: (sheet) => SafeArea(
    child: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: pagePadding,
            child: Text(title, style: AppText.title),
          ),
          if (subtitle != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
              child: Text(subtitle, style: AppText.body),
            ),
          const SizedBox(height: 8),
          Padding(
            padding: sheetRowPadding,
            child: Column(children: actions(sheet)),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  ),
);

/// The date and service rows shared by movies and episodes.
List<Widget> watchDetailActions(
  BuildContext context,
  BuildContext sheet,
  WidgetRef ref, {
  required int? watchedAt,
  required String? service,
  required Future<void> Function(DateTime?) onDate,
  required Future<void> Function(String?) onService,
}) {
  final now = ref.read(clockProvider)();
  final date = watchedAt == null
      ? null
      : DateTime.fromMillisecondsSinceEpoch(watchedAt);
  final services = [
    for (final s in ref.read(servicesProvider).value ?? const <UserService>[])
      s.service,
  ];
  return [
    RowTile(
      icon: Icons.event_outlined,
      title: 'Watch date',
      value: date == null ? 'Not set' : DateFormat.yMMMd().format(date),
      onTap: () async {
        Navigator.pop(sheet);
        final picked = await showDatePicker(
          context: context,
          initialDate: date ?? now,
          firstDate: DateTime(1950),
          lastDate: now,
        );
        if (picked != null) await onDate(picked);
      },
    ),
    if (date != null)
      RowTile(
        icon: Icons.event_busy_outlined,
        title: 'Clear the date',
        onTap: () {
          Navigator.pop(sheet);
          onDate(null);
        },
      ),
    if (services.isNotEmpty)
      RowTile(
        icon: Icons.tv_rounded,
        title: 'Watched on',
        value: service ?? 'Not set',
        onTap: () async {
          Navigator.pop(sheet);
          final picked = await askChoice(
            context,
            title: 'Watched on',
            options: [
              for (final s in {...services, ?service}) (s, s),
              ('Somewhere else', ''),
            ],
            selected: service ?? '',
          );
          if (picked != null) await onService(picked.isEmpty ? null : picked);
        },
      ),
  ];
}

/// Five stars in half steps. Tapping the current rating clears it.
class StarRating extends StatelessWidget {
  const StarRating({super.key, required this.value, required this.onChanged});
  final double? value;
  final ValueChanged<double?> onChanged;

  static const _star = 34.0;

  @override
  Widget build(BuildContext context) {
    final current = value ?? 0;
    return Semantics(
      slider: true,
      label: 'Rating',
      value: value == null ? 'Not rated' : '$current of 5 stars',
      increasedValue: '${(current + 0.5).clamp(0.5, 5)} of 5 stars',
      decreasedValue: '${(current - 0.5).clamp(0.5, 5)} of 5 stars',
      onIncrease: () => onChanged((current + 0.5).clamp(0.5, 5)),
      onDecrease: () => onChanged((current - 0.5).clamp(0.5, 5)),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: (details) {
          final halves = (details.localPosition.dx / _star * 2).floor() + 1;
          final rating = halves.clamp(1, 10) / 2;
          onChanged(rating == value ? null : rating);
        },
        child: SizedBox(
          height: 44,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 1; i <= 5; i++)
                SizedBox(
                  width: _star,
                  child: Icon(
                    current >= i
                        ? Icons.star_rounded
                        : current >= i - 0.5
                        ? Icons.star_half_rounded
                        : Icons.star_outline_rounded,
                    size: 28,
                    color: current >= i - 0.5
                        ? AppColors.amber
                        : const Color(0x66FFFFFF),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Synopsis extends StatefulWidget {
  const _Synopsis(this.text);
  final String text;

  @override
  State<_Synopsis> createState() => _SynopsisState();
}

class _SynopsisState extends State<_Synopsis> {
  bool _open = false;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => setState(() => _open = !_open),
    child: Text(
      widget.text,
      maxLines: _open ? null : 4,
      overflow: _open ? null : TextOverflow.ellipsis,
      style: AppText.body.copyWith(color: const Color(0xFFC9CBD3)),
    ),
  );
}

class _Seasons extends ConsumerWidget {
  const _Seasons(this.titleId);
  final String titleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showSpecials = ref.watch(settingsProvider).showSpecials;
    final seasons = <int, List<EpisodeView>>{};
    for (final e in ref.watch(episodesProvider(titleId)).value ?? const []) {
      seasons.putIfAbsent(e.episode.season, () => []).add(e);
    }
    if (!showSpecials) seasons.remove(0);
    if (seasons.isEmpty) return const SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 12),
        const SectionHeader('Seasons'),
        CardGroup(
          children: [
            for (final MapEntry(key: number, value: episodes)
                in seasons.entries)
              ButtonInk(
                onTap: () => context.openEpisodes(titleId, season: number),
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 84,
                        child: Text(
                          number == 0 ? 'Specials' : 'Season $number',
                          style: AppText.strong.copyWith(fontSize: 14),
                        ),
                      ),
                      Expanded(
                        child: ProgressLine(
                          episodes.where((e) => e.watched).length /
                              episodes.length,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${episodes.where((e) => e.watched).length}/${episodes.length}',
                        style: AppText.small,
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: AppColors.muted,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
