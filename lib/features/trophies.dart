import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../domain/progress.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';

extension TierLook on Tier {
  Color get color => switch (this) {
    Tier.bronze => const Color(0xFFD08A56),
    Tier.silver => const Color(0xFFC3CAD6),
    Tier.gold => const Color(0xFFFFC94D),
    Tier.platinum => const Color(0xFF8FDDF5),
  };
  String get label => '${name[0].toUpperCase()}${name.substring(1)}';
}

IconData badgeIcon(BadgeDef b) => switch (b.id) {
  'day_one' => Icons.flag_outlined,
  'boss_1' || 'boss_10' => Icons.shield_outlined,
  'binge_day' => Icons.bolt_rounded,
  'critic' => Icons.star_outline_rounded,
  'genres_10' => Icons.public_rounded,
  'hours_1000' => Icons.hourglass_bottom_rounded,
  'season_clear' => Icons.emoji_events_outlined,
  _ => switch (b.group) {
    BadgeGroup.series => Icons.live_tv_rounded,
    BadgeGroup.movies => Icons.movie_outlined,
    BadgeGroup.streaks => Icons.local_fire_department_outlined,
    BadgeGroup.collection => Icons.emoji_events_outlined,
  },
};

class Medal extends StatelessWidget {
  const Medal(this.badge, {super.key, required this.earned, this.size = 60});
  final BadgeDef badge;
  final bool earned;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = badge.tier.color;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: earned ? color : const Color(0x24FFFFFF),
          width: 2,
        ),
        gradient: earned
            ? RadialGradient(
                center: const Alignment(-0.4, -0.5),
                colors: [color.withAlpha(150), color.withAlpha(40)],
              )
            : null,
      ),
      child: Icon(
        badgeIcon(badge),
        size: size * 0.42,
        color: earned ? Colors.white : const Color(0x59FFFFFF),
      ),
    );
  }
}

class TrophiesPage extends ConsumerStatefulWidget {
  const TrophiesPage({super.key});

  @override
  ConsumerState<TrophiesPage> createState() => _TrophiesPageState();
}

class _TrophiesPageState extends ConsumerState<TrophiesPage> {
  BadgeGroup? _group;

  @override
  Widget build(BuildContext context) {
    final player = ref.watch(playerProvider);
    if (player == null) return const SubPage(title: 'Trophies', children: []);
    double progress(BadgeDef b) => b.value(player.facts) / b.target;
    final earned = badges.where((b) => player.earned.contains(b.id)).toList();
    final close =
        badges
            .where((b) => !player.earned.contains(b.id) && progress(b) > 0)
            .toList()
          ..sort((a, b) => progress(b).compareTo(progress(a)));
    final shown = badges
        .where((b) => _group == null || b.group == _group)
        .toList();
    return SubPage(
      title: 'Trophies',
      trailing: Tag('Lv ${player.level}', color: AppColors.amber),
      children: [
        GlassCard(
          child: Column(
            children: [
              Row(
                children: [
                  ProgressRing(
                    value: earned.length / badges.length,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('${earned.length}', style: AppText.number),
                        Text('of ${badges.length}', style: AppText.small),
                      ],
                    ),
                  ),
                  const SizedBox(width: 18),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Trophy cabinet', style: AppText.strong),
                        SizedBox(height: 4),
                        Text(
                          'Trophies never expire. A broken streak keeps the ones you earned.',
                          style: AppText.small,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 28, color: AppColors.line),
              Row(
                children: [
                  for (final t in Tier.values.reversed)
                    Expanded(
                      child: Column(
                        children: [
                          Icon(
                            Icons.emoji_events_outlined,
                            size: 20,
                            color: t.color,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${earned.where((b) => b.tier == t).length}',
                            style: AppText.number.copyWith(fontSize: 18),
                          ),
                          Text(t.label, style: AppText.small),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        if (close.isNotEmpty) ...[
          const SizedBox(height: 16),
          const SectionHeader('Almost there'),
          CardGroup(
            children: [
              for (final b in close.take(3))
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Medal(b, earned: false, size: 44),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    b.name,
                                    style: AppText.strong.copyWith(
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Text(
                                  '+${b.xp} XP',
                                  style: AppText.small.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.amber,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(b.description, style: AppText.small),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: ProgressLine(
                                    progress(b),
                                    color: b.tier.color,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  '${b.value(player.facts)}/${b.target}',
                                  style: AppText.small,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (label, group) in const [
              ('All', null),
              ('Series', BadgeGroup.series),
              ('Movies', BadgeGroup.movies),
              ('Streaks', BadgeGroup.streaks),
              ('More', BadgeGroup.collection),
            ])
              ChoicePill(
                label,
                selected: _group == group,
                onTap: () => setState(() => _group = group),
              ),
          ],
        ),
        const SizedBox(height: 18),
        GridView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 116,
            mainAxisExtent: 66 + MediaQuery.textScalerOf(context).scale(42),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: shown.length,
          itemBuilder: (_, i) {
            final b = shown[i];
            final has = player.earned.contains(b.id);
            return Semantics(
              button: true,
              label: '${b.name}, ${has ? 'earned' : 'not earned yet'}',
              excludeSemantics: true,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => showToast(
                  context,
                  '${b.name}: ${b.description}. ${has ? 'Earned.' : '${b.value(player.facts)} of ${b.target}.'}',
                ),
                child: Column(
                  children: [
                    Medal(b, earned: has),
                    const SizedBox(height: 6),
                    Text(
                      b.name,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.small.copyWith(
                        fontWeight: FontWeight.w600,
                        color: has ? AppColors.text : AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
