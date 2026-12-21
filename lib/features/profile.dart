import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../app/router.dart';
import '../domain/progress.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'services.dart';
import 'trophies.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(playerProvider);
    final month = ref.watch(monthStatsProvider);
    if (player == null || month == null) return const Scaffold();
    final repo = ref.watch(repositoryProvider);
    final settings = ref.watch(settingsProvider);
    final now = ref.watch(clockProvider)();
    final name = settings.name;
    final services = ref.watch(servicesProvider).value ?? const [];
    final costs = [
      for (final s in services)
        if (costPerHour(s, month) case final cost?) (s.service, cost),
    ];
    final earnedFirst = [
      ...badges.where((b) => player.earned.contains(b.id)).toList().reversed,
      ...badges.where((b) => !player.earned.contains(b.id)),
    ];
    final earnedCount = badges
        .where((b) => player.earned.contains(b.id))
        .length;

    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: Ambient(color: AppColors.amber)),
          SafeArea(
            bottom: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, tabBarSpace),
              children: [
                Row(
                  children: [
                    ProgressRing(
                      value: player.levelProgress,
                      size: 68,
                      stroke: 5,
                      child: name.isEmpty
                          ? const Icon(Icons.person_rounded, size: 28)
                          : Text(
                              name.characters.first.toUpperCase(),
                              style: AppText.number,
                            ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          final text = await askText(
                            context,
                            title: 'Your name',
                            initial: name,
                          );
                          if (text != null) {
                            await repo.setSetting(
                              AppSettings.nameKey,
                              text.trim(),
                            );
                          }
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name.isEmpty ? 'Add your name' : name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.title,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Level ${player.level} · ${NumberFormat.decimalPattern().format(player.xp)} XP',
                              style: AppText.small.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.amber,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    CircleIconButton(
                      icon: Icons.settings_outlined,
                      label: 'Settings',
                      onTap: () => context.openPage('settings'),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _MonthCard(
                  month,
                  now: now,
                  goalHours: settings.goalHours,
                  costs: [
                    for (final (service, cost) in costs)
                      (
                        service,
                        '${settings.region.currency}${formatPrice(cost)}',
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                GlassCard(
                  tint: AppColors.amber,
                  onTap: () => context.openPage('slayers'),
                  child: Row(
                    children: [
                      const Icon(Icons.shield_outlined, color: AppColors.amber),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${player.season.name} season · ${player.challenges.where((c) => c.complete).length} of ${player.challenges.length} done',
                              style: AppText.strong.copyWith(fontSize: 14),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              player.streak == 0
                                  ? 'Log something to start a streak'
                                  : '${player.streak}-week streak · best ${player.bestStreak}',
                              style: AppText.small,
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.amber,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SectionHeader(
                  'Trophies · $earnedCount of ${badges.length}',
                  action: 'See all',
                  onAction: () => context.openPage('trophies'),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final b in earnedFirst.take(5))
                      Expanded(
                        child: Column(
                          children: [
                            Medal(
                              b,
                              earned: player.earned.contains(b.id),
                              size: 54,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              b.name,
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.small.copyWith(fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                CardGroup(
                  children: [
                    RowTile(
                      icon: Icons.tv_rounded,
                      title: 'Streaming services',
                      value: services.isEmpty ? 'Add' : '${services.length}',
                      onTap: () => context.openPage('services'),
                    ),
                    RowTile(
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      subtitle: 'Region, spoilers, export, title data',
                      onTap: () => context.openPage('settings'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthCard extends ConsumerWidget {
  const _MonthCard(
    this.month, {
    required this.now,
    required this.goalHours,
    required this.costs,
  });
  final MonthStats month;
  final DateTime now;
  final int goalHours;
  final List<(String, String)> costs;

  @override
  Widget build(BuildContext context, WidgetRef ref) => GlassCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(child: Text('This month', style: AppText.strong)),
            Text(DateFormat.MMMM().format(now), style: AppText.small),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (final (value, label, flex) in [
              (formatMinutes(month.minutes), 'watched', 4),
              ('${month.episodes}', 'episodes', 3),
              ('${month.finished}', 'finished', 3),
            ])
              Expanded(
                flex: flex,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(value, style: AppText.number),
                    ),
                    const SizedBox(height: 2),
                    Text(label, style: AppText.small),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () async {
            final picked = await askChoice(
              context,
              title: 'Monthly goal',
              options: [
                for (final h in const [5, 10, 20, 30, 50, 80]) ('$h hours', h),
              ],
              selected: goalHours,
            );
            if (picked != null) {
              await ref
                  .read(repositoryProvider)
                  .setSetting(AppSettings.goalKey, '$picked');
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text('Monthly goal', style: AppText.small),
                    ),
                    Text(
                      '${month.minutes ~/ 60} of $goalHours hours',
                      style: AppText.small.copyWith(color: AppColors.text),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ProgressLine(
                  month.minutes / (goalHours * 60),
                  color: month.minutes >= goalHours * 60
                      ? AppColors.green
                      : AppColors.amber,
                ),
              ],
            ),
          ),
        ),
        for (final (label, value) in [
          if (month.topGenres.isNotEmpty)
            ('Top genres', month.topGenres.join(', ')),
          for (final (service, cost) in costs) ('$service, per hour', cost),
        ])
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              children: [
                Text(label, style: AppText.small),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    value,
                    textAlign: TextAlign.right,
                    style: AppText.small.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
