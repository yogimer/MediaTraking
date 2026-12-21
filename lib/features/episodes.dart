import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../data/library_repository.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'home.dart';
import 'title_page.dart';

class EpisodesPage extends ConsumerStatefulWidget {
  const EpisodesPage({super.key, required this.titleId, this.initialSeason});
  final String titleId;
  final int? initialSeason;

  @override
  ConsumerState<EpisodesPage> createState() => _EpisodesPageState();
}

class _EpisodesPageState extends ConsumerState<EpisodesPage> {
  late int? _season = widget.initialSeason;

  LibraryRepository get _repo => ref.read(repositoryProvider);

  Future<void> _run(Future<Undo> action, String message) async {
    final undo = await action;
    if (mounted) showToast(context, message, undo: undo);
  }

  void _toggle(EpisodeView view) {
    final e = view.episode;
    final code = episodeCode(e.season, e.number);
    view.watched
        ? _run(_repo.unwatchEpisode(e), '$code unmarked')
        : _run(_repo.watchEpisode(e), '$code watched');
  }

  void _openMenu(EpisodeView view, {required bool hidden}) {
    final e = view.episode;
    final code = episodeCode(e.season, e.number);
    final watch = view.watch;
    showWatchSheet(
      context,
      title: hidden ? code : '$code · ${e.name}',
      subtitle: hidden
          ? 'Hidden until you get here.'
          : e.overview.isEmpty
          ? null
          : e.overview,
      actions: (sheet) => [
        if (_aired(view) && e.season > 0)
          RowTile(
            icon: Icons.done_all_rounded,
            title: 'Watched up to here',
            subtitle: 'Marks every earlier episode and season too',
            onTap: () {
              Navigator.pop(sheet);
              _run(_repo.watchUpTo(e), 'Watched up to $code');
            },
          ),
        if (watch != null) ...[
          RowTile(
            icon: Icons.replay_rounded,
            title: 'Watched it again today',
            value: watch.plays > 1 ? '${watch.plays} times' : null,
            onTap: () {
              Navigator.pop(sheet);
              _run(_repo.rewatchEpisode(watch), 'Rewatch of $code logged');
            },
          ),
          ...watchDetailActions(
            context,
            sheet,
            ref,
            watchedAt: watch.watchedAt,
            service: watch.service,
            onDate: (d) => _repo.setEpisodeDate(watch, d),
            onService: (s) => _repo.setEpisodeService(watch, s),
          ),
        ],
      ],
    );
  }

  bool _aired(EpisodeView view) {
    final date = view.episode.airDate;
    return date != null && date.compareTo(ref.read(todayProvider)) <= 0;
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(todayProvider);
    final settings = ref.watch(settingsProvider);
    final title = ref.watch(titleProvider(widget.titleId)).value;
    final all = [
      for (final e
          in ref.watch(episodesProvider(widget.titleId)).value ??
              const <EpisodeView>[])
        if (e.episode.season > 0 || settings.showSpecials) e,
    ];
    final next = ref.watch(entryProvider(widget.titleId))?.nextEpisode;
    final seasons = {for (final e in all) e.episode.season}.toList();
    final season = seasons.contains(_season)
        ? _season!
        : next?.season ?? seasons.where((s) => s > 0).firstOrNull ?? 0;
    final episodes = all.where((e) => e.episode.season == season).toList();
    final watched = episodes.where((e) => e.watched).length;
    final canMarkSeason = episodes.any((e) => !e.watched && _aired(e));

    return Scaffold(
      body: Stack(
        children: [
          if (title != null)
            Positioned.fill(
              child: Ambient(name: title.name, path: title.posterPath),
            ),
          SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 12, 0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                        tooltip: 'Back',
                        padding: EdgeInsets.zero,
                        alignment: Alignment.centerLeft,
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 20,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          title?.name ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.title.copyWith(fontSize: 26),
                        ),
                      ),
                    ],
                  ),
                ),
                if (seasons.length > 1)
                  SizedBox(
                    height: 56,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: pagePadding,
                      itemCount: seasons.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (_, i) => Center(
                        child: ChoicePill(
                          seasons[i] == 0 ? 'Specials' : 'Season ${seasons[i]}',
                          selected: seasons[i] == season,
                          onTap: () => setState(() => _season = seasons[i]),
                        ),
                      ),
                    ),
                  ),
                if (episodes.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 12, 8),
                    child: Row(
                      children: [
                        Text(
                          '${(watched / episodes.length * 100).floor()}%',
                          style: AppText.number.copyWith(fontSize: 30),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '$watched of ${episodes.length} watched${settings.hideSpoilers ? ' · spoilers hidden' : ''}',
                                style: AppText.small,
                              ),
                              const SizedBox(height: 7),
                              ProgressLine(watched / episodes.length),
                            ],
                          ),
                        ),
                        // Keeps its space, so the list doesn't jump.
                        Visibility(
                          visible: canMarkSeason,
                          maintainState: true,
                          maintainAnimation: true,
                          maintainSize: true,
                          child: TextButton(
                            onPressed: () => _run(
                              _repo.watchSeason(widget.titleId, season),
                              season == 0
                                  ? 'Specials watched'
                                  : 'Season $season watched',
                            ),
                            child: const Text('Mark all'),
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: ListView.builder(
                    key: ValueKey(season),
                    padding: const EdgeInsets.only(bottom: tabBarSpace),
                    itemCount: episodes.length,
                    itemBuilder: (_, i) {
                      final view = episodes[i];
                      final isNext = view.episode.id == next?.id;
                      final hidden =
                          settings.hideSpoilers && !view.watched && !isNext;
                      final aired = _aired(view);
                      return _EpisodeRow(
                        titleName: title?.name ?? '',
                        view: view,
                        isNext: isNext,
                        hidden: hidden,
                        aired: aired,
                        onToggle: aired || view.watched
                            ? () => _toggle(view)
                            : null,
                        onTap: () => _openMenu(view, hidden: hidden),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EpisodeRow extends StatelessWidget {
  const _EpisodeRow({
    required this.titleName,
    required this.view,
    required this.isNext,
    required this.hidden,
    required this.aired,
    required this.onToggle,
    required this.onTap,
  });
  final String titleName;
  final EpisodeView view;
  final bool isNext;
  final bool hidden;
  final bool aired;
  final VoidCallback? onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final e = view.episode;
    final watch = view.watch;
    final date = e.airDate == null ? null : DateTime.tryParse(e.airDate!);
    final detail = switch ((watch, date)) {
      (final w?, _) => watchSummary(w.watchedAt, w.service, w.plays),
      (_, null) => 'No air date yet',
      (_, final d?) when !aired => 'Airs ${DateFormat.yMMMd().format(d)}',
      _ => [
        if (isNext) 'Up next',
        if (e.runtime != null) formatMinutes(e.runtime!),
        if (!isNext) DateFormat.yMMMd().format(date!),
      ].join(' · '),
    };
    return Material(
      color: isNext ? const Color(0x1F8FB4FF) : Colors.transparent,
      child: ButtonInk(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 12, 8),
          child: Row(
            children: [
              Container(
                width: 84,
                height: 50,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.raised,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: hidden
                    ? const Icon(
                        Icons.visibility_off_outlined,
                        size: 18,
                        color: AppColors.muted,
                      )
                    : Artwork(
                        name: titleName,
                        path: e.stillPath,
                        width: 300,
                        showName: false,
                      ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hidden ? 'Episode ${e.number}' : '${e.number}. ${e.name}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.strong.copyWith(
                        fontSize: 14,
                        color: aired || view.watched
                            ? AppColors.text
                            : AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      detail,
                      style: AppText.small.copyWith(
                        color: isNext ? AppColors.series : AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              WatchCheck(
                checked: view.watched,
                onTap: onToggle,
                label: 'Episode ${e.number} watched',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
