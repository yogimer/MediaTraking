import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../app/router.dart';
import '../data/library_repository.dart';
import '../domain/models.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'home.dart';

class CalendarPage extends ConsumerStatefulWidget {
  const CalendarPage({super.key});

  @override
  ConsumerState<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends ConsumerState<CalendarPage> {
  MediaType? _type;

  /// A picked day, or null for the whole agenda.
  String? _day;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.parse(ref.watch(todayProvider));
    final items = [
      for (final i
          in ref.watch(calendarProvider).value ?? const <CalendarItem>[])
        if (_type == null || i.title.type == _type) i,
    ];
    final days = <String, List<CalendarItem>>{};
    for (final i in items) {
      if (_day == null || i.date == _day) {
        days.putIfAbsent(i.date, () => []).add(i);
      }
    }
    final busy = {for (final i in items) i.date: i.title.type};
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: Ambient(color: AppColors.series)),
          TopFade(
            child: ListView(
              padding: EdgeInsets.only(
                top: statusBarSpace(context) + 16,
                bottom: tabBarSpace,
              ),
              children: [
                Padding(
                  padding: pagePadding,
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text('Calendar', style: AppText.display),
                      ),
                      Text(
                        DateFormat.MMMM().format(today),
                        style: AppText.small.copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: pagePadding,
                  child: TypeFilter(
                    value: _type,
                    onChanged: (t) => setState(() => _type = t),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 74,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: pagePadding,
                    itemCount: 14,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final day = DateTime(
                        today.year,
                        today.month,
                        today.day + i,
                      );
                      final iso = isoDay(day);
                      return _DayCell(
                        day: day,
                        selected: _day == iso,
                        dot: switch (busy[iso]) {
                          final type? => AppColors.of(type),
                          null => null,
                        },
                        onTap: () =>
                            setState(() => _day = _day == iso ? null : iso),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                if (days.isEmpty)
                  EmptyState(
                    icon: Icons.event_available_outlined,
                    title: _day == null
                        ? 'Nothing scheduled'
                        : 'Nothing on this day',
                    message: 'New episodes and movie releases from your library show up here once they have a date.',
                    action: _day == null ? null : 'Show everything',
                    onAction: () => setState(() => _day = null),
                  )
                else
                  for (final MapEntry(key: date, value: items) in days.entries)
                    Padding(
                      padding: pagePadding,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SectionHeader(
                            relativeDay(DateTime.parse(date), today),
                          ),
                          for (final i in items) ...[
                            CalendarCard(i),
                            const SizedBox(height: 8),
                          ],
                        ],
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

String relativeDay(DateTime day, DateTime today) {
  final days = DateTime.utc(
    day.year,
    day.month,
    day.day,
  ).difference(DateTime.utc(today.year, today.month, today.day)).inDays;
  return switch (days) {
    0 => 'Today',
    1 => 'Tomorrow',
    _ when day.year == today.year => DateFormat('EEEE, MMM d').format(day),
    _ => DateFormat('EEE, MMM d, y').format(day),
  };
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.selected,
    required this.dot,
    required this.onTap,
  });
  final DateTime day;
  final bool selected;
  final Color? dot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.onAmber : AppColors.text;
    return Semantics(
      button: true,
      selected: selected,
      label:
          '${DateFormat.MMMMEEEEd().format(day)}${dot == null ? '' : ', has releases'}',
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 46,
          decoration: BoxDecoration(
            color: selected ? AppColors.amber : const Color(0x0DFFFFFF),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.line),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              children: [
                Text(
                  DateFormat.E().format(day)[0],
                  style: TextStyle(fontSize: 11, color: color),
                ),
                const SizedBox(height: 4),
                Text(
                  '${day.day}',
                  style: AppText.number.copyWith(fontSize: 18, color: color),
                ),
                const SizedBox(height: 6),
                Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected && dot != null ? AppColors.onAmber : dot,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CalendarCard extends ConsumerWidget {
  const CalendarCard(this.item, {super.key, this.showDate = false});
  final CalendarItem item;
  final bool showDate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final episodes = item.episodes;
    final today = DateTime.parse(ref.watch(todayProvider));
    final what = switch (episodes) {
      [] => 'Movie release',
      [final e] when e.number == 1 => 'Season ${e.season} premiere',
      [final e] => episodeCode(e.season, e.number),
      [final first, ...] =>
        '${episodes.length} episodes from ${episodeCode(first.season, first.number)}',
    };
    return GlassCard(
      padding: const EdgeInsets.all(12),
      onTap: () => context.openTitle(item.title.id),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.of(item.title.type),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Poster(name: item.title.name, path: item.title.posterPath, width: 34),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title.name, style: AppText.strong),
                const SizedBox(height: 3),
                Text(what, style: AppText.small),
              ],
            ),
          ),
          if (showDate)
            Text(
              relativeDay(DateTime.parse(item.date), today),
              style: AppText.small,
            ),
        ],
      ),
    );
  }
}
