import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../app/router.dart';
import '../domain/library_entry.dart';
import '../domain/models.dart';
import '../domain/progress.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';

class SlayersPage extends ConsumerWidget {
  const SlayersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(playerProvider);
    final bosses =
        (ref.watch(libraryProvider).value ?? const <LibraryEntry>[])
            .where((e) => e.isActiveBoss)
            .toList()
          ..sort(
            (a, b) => a.item.status == b.item.status
                ? 0
                : a.item.status == WatchStatus.watching
                ? -1
                : 1,
          );
    return SubPage(
      title: 'Backlog slayers',
      children: [
        if (player != null) ...[
          LevelCard(player),
          const SizedBox(height: 16),
          SectionHeader(
            '${player.season.name} season',
            note:
                '${player.season.daysLeft(ref.watch(clockProvider)())} days left',
          ),
          CardGroup(
            children: [for (final c in player.challenges) _ChallengeRow(c)],
          ),
        ],
        const SizedBox(height: 16),
        const SectionHeader('Active bosses'),
        for (final b in bosses) ...[BossCard(b), const SizedBox(height: 10)],
        const SizedBox(height: 4),
        const Text(
          'A series with 20 hours or more becomes a boss once it is in your library. Every episode you log deals damage.',
          style: AppText.small,
        ),
      ],
    );
  }
}

class LevelCard extends StatelessWidget {
  const LevelCard(this.player, {super.key});
  final PlayerProgress player;

  @override
  Widget build(BuildContext context) {
    final number = NumberFormat.decimalPattern();
    return GlassCard(
      tint: AppColors.amber,
      child: Row(
        children: [
          ProgressRing(
            value: player.levelProgress,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${player.level}', style: AppText.number),
                const Text('level', style: AppText.small),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rankForLevel(player.level), style: AppText.strong),
                const SizedBox(height: 4),
                Text('${number.format(player.xp)} XP', style: AppText.number),
                const SizedBox(height: 4),
                Text(
                  '${number.format(player.nextLevelXp - player.xp)} XP to level ${player.level + 1}',
                  style: AppText.small,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChallengeRow extends StatelessWidget {
  const _ChallengeRow(this.challenge);
  final Challenge challenge;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        Icon(
          challenge.complete
              ? Icons.check_circle_rounded
              : Icons.emoji_events_outlined,
          size: 20,
          color: challenge.complete ? AppColors.green : AppColors.muted,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                challenge.name,
                style: AppText.strong.copyWith(fontSize: 14),
              ),
              const SizedBox(height: 8),
              ProgressLine(
                challenge.done / challenge.target,
                color: challenge.complete ? AppColors.green : AppColors.amber,
              ),
            ],
          ),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${challenge.done.clamp(0, challenge.target)}/${challenge.target}',
              style: AppText.small,
            ),
            const SizedBox(height: 4),
            Text(
              '+${challenge.xp} XP',
              style: AppText.small.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.amber,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

/// A long series with a health bar that shrinks as episodes are logged.
class BossCard extends StatelessWidget {
  const BossCard(this.entry, {super.key, this.tappable = true});
  final LibraryEntry entry;
  final bool tappable;

  @override
  Widget build(BuildContext context) {
    final left = entry.totalEpisodes - entry.watchedEpisodes;
    // Rounded up, so a boss with minutes left never reads as beaten.
    final hours = (entry.remainingMinutes / 60).ceil();
    return GlassCard(
      tint: AppColors.boss,
      padding: const EdgeInsets.all(12),
      onTap: tappable ? () => context.openTitle(entry.title.id) : null,
      child: Row(
        children: [
          if (tappable) ...[
            Poster(
              name: entry.title.name,
              path: entry.title.posterPath,
              width: 48,
            ),
            const SizedBox(width: 14),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        tappable ? entry.title.name : 'Boss battle',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.strong,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${hours}h / ${(entry.totalMinutes / 60).round()}h HP',
                      style: AppText.small.copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFFF8F85),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                ProgressLine(
                  entry.remainingMinutes / entry.totalMinutes,
                  color: AppColors.boss,
                  height: 9,
                ),
                const SizedBox(height: 9),
                Text(
                  '$left of ${entry.totalEpisodes} episodes left${entry.item.status == WatchStatus.watchlist ? ' · on your watchlist' : ''}',
                  style: AppText.small,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
