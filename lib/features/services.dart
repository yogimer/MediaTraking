import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/options.dart';
import '../app/providers.dart';
import '../data/database.dart';
import '../domain/progress.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';

/// This month's price divided by the hours watched there, or null when either
/// is missing.
double? costPerHour(UserService service, MonthStats month) {
  final price = service.monthlyPrice;
  final minutes = month.minutesByService[service.service] ?? 0;
  return price == null || minutes == 0 ? null : price / (minutes / 60);
}

/// What the services cost a month, one amount per currency: "₹649 + £10".
String monthlyTotal(List<UserService> services) {
  final totals = <String, double>{};
  for (final s in services) {
    if (s.monthlyPrice case final price?) {
      totals.update(s.currency ?? '', (t) => t + price, ifAbsent: () => price);
    }
  }
  return [
    for (final MapEntry(key: currency, value: total) in totals.entries)
      if (total > 0) '$currency${formatPrice(total)}',
  ].join(' + ');
}

String formatPrice(double price) => price == price.roundToDouble()
    ? price.toStringAsFixed(0)
    : price.toStringAsFixed(2);

class ServicesPage extends ConsumerWidget {
  const ServicesPage({super.key});

  Future<void> _editPrice(
    BuildContext context,
    WidgetRef ref,
    UserService service,
    Region region,
  ) async {
    final text = await askText(
      context,
      title: '${service.service}, ${region.currency} per month',
      // A price in another currency is no use as a starting point.
      initial:
          service.monthlyPrice == null || service.currency != region.currency
          ? ''
          : formatPrice(service.monthlyPrice!),
      hint: 'Price in ${region.currency}',
      keyboard: const TextInputType.numberWithOptions(decimal: true),
    );
    if (text == null) return;
    final price = double.tryParse(text.trim().replaceAll(',', '.'));
    if (text.trim().isNotEmpty && (price == null || price < 0)) {
      if (context.mounted) {
        showToast(context, 'Enter the price as a number.');
      }
      return;
    }
    await ref
        .read(repositoryProvider)
        .putService(
          service.service,
          monthlyPrice: price,
          currency: price == null ? null : region.currency,
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repositoryProvider);
    final region = ref.watch(settingsProvider).region;
    final mine = ref.watch(servicesProvider).value ?? const [];
    final month = ref.watch(monthStatsProvider);
    final names = {for (final s in mine) s.service};
    final total = monthlyTotal(mine);
    return SubPage(
      title: 'Where do you watch?',
      children: [
        const Text(
          'Tap to add. Set a price to see what an hour of watching costs you.',
          style: AppText.body,
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final s in {...region.services, ...names})
              ChoicePill(
                s,
                selected: names.contains(s),
                color: AppColors.amber,
                onTap: () => names.contains(s)
                    ? repo.removeService(s)
                    : repo.putService(s),
              ),
          ],
        ),
        if (mine.isNotEmpty) ...[
          const SizedBox(height: 20),
          SectionHeader(
            'Your services',
            note: total.isEmpty ? null : '$total a month',
          ),
          CardGroup(
            children: [
              for (final s in mine)
                RowTile(
                  title: s.service,
                  subtitle: switch (month == null
                      ? null
                      : costPerHour(s, month)) {
                    final cost? =>
                      '${s.currency ?? ''}${formatPrice(cost)} per hour this month',
                    null => 'Nothing logged on it this month',
                  },
                  value: s.monthlyPrice == null
                      ? 'Set price'
                      : '${s.currency ?? ''}${formatPrice(s.monthlyPrice!)}',
                  onTap: () => _editPrice(context, ref, s, region),
                ),
            ],
          ),
          if (mine.length > 1) ...[
            const SizedBox(height: 12),
            const Text(
              'Set where you watched something from the episode or movie. The app remembers it for the rest of the series.',
              style: AppText.small,
            ),
          ],
        ],
      ],
    );
  }
}
