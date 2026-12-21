import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/app_settings.dart';
import '../l10n/l10n.dart';
import '../logic/dates.dart';
import '../state/app_clock.dart';
import '../state/habits_cubit.dart';
import '../state/settings_cubit.dart';
import '../theme.dart';
import '../widgets/neon.dart';

/// How far back the slider reaches when no habit is older than that.
const daySliderHistoryDays = 365;

/// The first day the slider offers: a year back, or the oldest habit's start
/// if that's earlier, so every logged day stays reachable.
DateTime daySliderFirstDay(HabitsState state, DateTime today) {
  var first = addDays(today, -daySliderHistoryDays);
  for (final h in state.habits) {
    final created = dateOnly(h.createdAt);
    if (created.isBefore(first)) first = created;
  }
  return first;
}

/// A sideways slider of days on Today. Seven days fit across, today starts
/// centred, and dragging right walks back through history. Past days and
/// today can be picked; the rest of this week shows but stays locked.
class DaySlider extends StatefulWidget {
  const DaySlider({super.key, required this.selected, required this.onSelect});

  final DateTime selected;
  final ValueChanged<DateTime> onSelect;

  /// Days visible across the screen at once.
  static const visibleDays = 7;
  static const gap = 6.0;
  static const cellHeight = 62.0;

  /// Room above and below the cells so the selected glow isn't clipped.
  static const glowRoom = 10.0;

  @override
  State<DaySlider> createState() => _DaySliderState();
}

class _DaySliderState extends State<DaySlider> {
  ScrollController? _controller;
  double _extent = 0;

  /// The last day in the list (index 0, at the right edge): the end of this
  /// week, or today if the week's already over.
  DateTime _lastDay(DateTime today) {
    final settings = context.read<SettingsCubit>().state;
    final end = addDays(settings.weekStart(today), 6);
    return end.isBefore(today) ? today : end;
  }

  /// Scroll offset that puts [day] in the middle, clamped to the list.
  double _offsetFor(DateTime day, DateTime today, int count) {
    final index = daysBetween(day, _lastDay(today));
    final centre = (DaySlider.visibleDays - 1) / 2;
    final max = (count - DaySlider.visibleDays) * _extent;
    return ((index - centre) * _extent).clamp(0.0, max < 0 ? 0.0 : max);
  }

  @override
  void didUpdateWidget(DaySlider old) {
    super.didUpdateWidget(old);
    if (!sameDay(old.selected, widget.selected)) _reveal(widget.selected);
  }

  /// Slides [day] into view when it's off screen or near an edge, e.g. after
  /// "Back to today".
  void _reveal(DateTime day) {
    final c = _controller;
    if (c == null || !c.hasClients || _extent == 0) return;
    final today = context.read<AppClock>().today;
    final state = context.read<HabitsCubit>().state;
    final count =
        daysBetween(daySliderFirstDay(state, today), _lastDay(today)) + 1;
    final index = daysBetween(day, _lastDay(today));
    final left = c.offset / _extent;
    final right = left + DaySlider.visibleDays - 1;
    // Fully visible and not hugging an edge: leave the scroll alone.
    if (index > left + 0.5 && index < right - 0.5) return;
    c.animateTo(
      _offsetFor(day, today, count),
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final habitsState = context.watch<HabitsCubit>().state;
    context.watch<SettingsCubit>();
    final today = context.read<AppClock>().today;
    final accent = Theme.of(context).colorScheme.primary;
    final last = _lastDay(today);
    final count = daysBetween(daySliderFirstDay(habitsState, today), last) + 1;
    final total = habitsState.daily.length;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Seven cells and their gaps fill the width, as the old week row did.
        _extent =
            (constraints.maxWidth + DaySlider.gap) / DaySlider.visibleDays;
        _controller ??= ScrollController(
          initialScrollOffset: _offsetFor(widget.selected, today, count),
        );
        return SizedBox(
          height: DaySlider.cellHeight + DaySlider.glowRoom * 2,
          child: Semantics(
            label: context.l10n.days,
            explicitChildNodes: true,
            child: ListView.builder(
              key: const ValueKey('day-slider'),
              controller: _controller,
              scrollDirection: Axis.horizontal,
              // Index 0 is the right edge, so history grows to the left and
              // new days never shift what's on screen.
              reverse: true,
              itemExtent: _extent,
              itemCount: count,
              padding: const EdgeInsets.symmetric(vertical: DaySlider.glowRoom),
              itemBuilder: (context, i) {
                final d = addDays(last, -i);
                return Padding(
                  // The gap sits before the cell; the far edge stays
                  // flush with the page.
                  padding: const EdgeInsetsDirectional.only(
                    start: DaySlider.gap,
                  ),
                  child: _DayCell(
                    day: d,
                    today: today,
                    selected: sameDay(d, widget.selected),
                    done: habitsState.doneCount(d),
                    total: total,
                    accent: accent,
                    onTap: () => widget.onSelect(d),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.today,
    required this.selected,
    required this.done,
    required this.total,
    required this.accent,
    required this.onTap,
  });

  final DateTime day;
  final DateTime today;
  final bool selected;
  final int done;
  final int total;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = day;
    final future = d.isAfter(today);
    final on = selected;
    final isToday = sameDay(d, today);
    // The 1st of a month swaps its weekday letter for the month, so you can
    // tell where you are while scrolling back.
    final firstOfMonth = d.day == 1 && !on;
    final dot = future || done == 0
        ? Colors.transparent
        : done == total
        ? (on ? Neon.bg : accent)
        : (on ? Neon.bg : Neon.muted);
    final fg = on
        ? Neon.bg
        : future
        ? Neon.muted
        : Neon.text;
    return NeonBox(
      height: DaySlider.cellHeight,
      radius: 16,
      color: on ? accent : Neon.surface,
      borderColor: on || isToday ? accent : Neon.line,
      glow: on ? neonGlow(accent, alpha: 0.45) : null,
      onTap: future ? null : onTap,
      selected: on,
      semanticLabel: d.year == today.year
          ? l10n.fullDate(d)
          : l10n.fullDateYear(d),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            firstOfMonth
                ? l10n.upper(l10n.monthShort(d))
                : l10n.weekdayLetter(d.weekday),
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.visible,
            style: AppFonts.body(
              size: firstOfMonth ? 9 : 11,
              weight: FontWeight.w600,
              color: firstOfMonth && !future ? accent : fg,
            ),
          ),
          const SizedBox(height: 3),
          Text('${d.day}', style: AppFonts.display(size: 17, color: fg)),
          const SizedBox(height: 3),
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }
}
