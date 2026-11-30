import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../logic/dates.dart';
import '../models/habit.dart';
import '../domain/app_settings.dart';
import '../state/app_clock.dart';
import '../state/habits_cubit.dart';
import '../state/settings_cubit.dart';
import '../theme.dart';
import '../widgets/neon.dart';
import 'habit_actions.dart';
import 'quick_log_sheet.dart';

const _quitting = 'Quitting';

class TodayScreen extends StatefulWidget {
  const TodayScreen({
    super.key,
    required this.onOpenInsights,
    required this.onAddHabit,
    this.showSampleHabits = false,
  });

  final ValueChanged<String> onOpenInsights;
  final VoidCallback onAddHabit;

  /// Offers "Load sample habits" on the empty state. Off by default and in
  /// release builds, so
  /// release builds never show demo data.
  final bool showSampleHabits;

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  DateTime? _day;
  String _filter = 'All';
  bool _showDone = true;

  bool _matches(Habit h) => switch (_filter) {
    'All' => true,
    _quitting => h.isQuit,
    _ => h.category == _filter,
  };

  /// The row tap: ticks a tick habit, adds one step to a count habit.
  void _act(Habit h, DateTime day) {
    final cubit = context.read<HabitsCubit>();
    _record(h, day, () {
      if (h.isMeasurable) {
        cubit.increment(h.id, day);
      } else {
        cubit.toggleTick(h.id, day);
      }
    });
  }

  /// Long-press: the quick-log sheet for count habits, the options sheet for
  /// everything else.
  Future<void> _hold(Habit h, DateTime day, {required bool isToday}) async {
    if (!h.isMeasurable) return _options(h, day);
    final result = await showQuickLog(context, h, day, isToday: isToday);
    if (!mounted) return;
    switch (result) {
      case QuickLogSave(:final value, :final note):
        _record(
          h,
          day,
          () => context.read<HabitsCubit>().setValue(
            h.id,
            day,
            value,
            note: note,
          ),
        );
      case QuickLogOpenFull():
        await openLog(context, h, day);
      case QuickLogMore():
        await _options(h, day);
      case null:
        break;
    }
  }

  Future<void> _options(Habit h, DateTime day) => showHabitOptions(
    context,
    h,
    day: day,
    onInsights: () => widget.onOpenInsights(h.id),
  );

  /// Runs [change] on [before]'s log for [day], then buzzes and shows what
  /// changed with an Undo that puts the day's value and note back.
  void _record(Habit before, DateTime day, VoidCallback change) {
    final cubit = context.read<HabitsCubit>();
    final today = context.read<AppClock>().today;
    final doneBefore = cubit.state.doneCount(day);
    final wasDone = before.isDoneOn(day);
    final prevValue = before.valueOn(day);
    final prevNote = before.notes[dayKey(day)] ?? '';
    change();
    final after = cubit.state.byId(before.id);
    if (after == null || after == before) return;
    final nowDone = after.isDoneOn(day);
    if (nowDone && !wasDone) {
      HapticFeedback.mediumImpact();
    } else {
      HapticFeedback.selectionClick();
    }
    // Monthly goals aren't part of the daily tracker, so ticking one never
    // completes (or celebrates) the day.
    final total = cubit.state.daily.length;
    final allDone =
        context.read<SettingsCubit>().state.celebrations &&
        doneBefore < total &&
        cubit.state.doneCount(day) == total &&
        sameDay(day, today);
    final message = allDone
        ? 'All done. Every streak is safe tonight.'
        : describeLog(after, day, isToday: sameDay(day, today));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 4),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              cubit.setValue(before.id, day, prevValue, note: prevNote);
              HapticFeedback.selectionClick();
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final habitsState = context.watch<HabitsCubit>().state;
    final settings = context.watch<SettingsCubit>().state;
    final today = context.read<AppClock>().today;
    final accent = Theme.of(context).colorScheme.primary;
    final day = _day ?? today;
    final active = habitsState.active;
    final filters = [
      'All',
      ...habitsState.categories,
      if (active.any((h) => h.isQuit)) _quitting,
    ];
    if (!filters.contains(_filter)) _filter = 'All';
    final shownDaily = habitsState.daily.where(_matches).toList();
    final shownMonthly = habitsState.monthly.where(_matches).toList();
    final done = habitsState.doneCount(day);
    final total = habitsState.daily.length;
    final onlyMonthly = total == 0 && active.isNotEmpty;
    final left = total - done;
    final streak = habitsState.longestActiveStreak(
      today,
      weekStartsMonday: settings.weekStartsMonday,
    );
    final isToday = sameDay(day, today);

    Widget tile(Habit h) => _HabitTile(
      habit: h,
      day: day,
      onAct: () => _act(h, day),
      onLongPress: () => _hold(h, day, isToday: isToday),
    );

    final openDaily = [
      for (final h in shownDaily)
        if (!h.isDoneOn(day)) h,
    ];
    final doneDaily = [
      for (final h in shownDaily)
        if (h.isDoneOn(day)) h,
    ];

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isToday
                          ? weekdayNames[day.weekday - 1].toUpperCase()
                          : '${weekdayNames[day.weekday - 1].toUpperCase()} · EDITING',
                      style: AppFonts.label(),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${day.day} ${monthNames[day.month - 1]}',
                      style: AppFonts.display(
                        size: 30,
                        height: 1,
                        letterSpacing: -0.6,
                      ),
                    ),
                  ],
                ),
              ),
              NeonBox(
                height: 44,
                radius: 22,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                semanticLabel: 'Longest active streak, ${streak.days} days',
                onTap: streak.habit == null
                    ? null
                    : () => widget.onOpenInsights(streak.habit!.id),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.local_fire_department_outlined,
                      size: 18,
                      color: Neon.orange,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${streak.days}',
                      style: AppFonts.display(
                        size: 16,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _WeekStrip(
            selected: day,
            onSelect: (d) =>
                setState(() => _day = sameDay(d, today) ? null : d),
          ),
          const SizedBox(height: 16),
          NeonBox(
            radius: 24,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(
              children: [
                ProgressRing(
                  progress: total == 0 ? 0 : done / total,
                  color: accent,
                  semanticLabel: "Today's progress ring",
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '$done',
                              style: TextStyle(color: accent),
                            ),
                            TextSpan(text: ' of $total done'),
                          ],
                        ),
                        style: AppFonts.display(size: 22, letterSpacing: -0.2),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        onlyMonthly
                            ? 'Monthly goals count toward the month, below.'
                            : total == 0
                            ? 'Add a habit to get started.'
                            : left == 0
                            ? 'All done. Every streak is safe tonight.'
                            : '$left ${left == 1 ? 'habit' : 'habits'} left to keep your streaks lit.',
                        style: AppFonts.body(size: 13, color: Neon.muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (active.isNotEmpty) ...[
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, i) => NeonChip(
                  height: 36,
                  label: filters[i],
                  selected: filters[i] == _filter,
                  onTap: () => setState(() => _filter = filters[i]),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (active.isEmpty)
            _EmptyState(
              onAdd: widget.onAddHabit,
              onSamples: widget.showSampleHabits
                  ? () => context.read<HabitsCubit>().loadSamples(today)
                  : null,
            )
          else ...[
            for (final h in openDaily) ...[tile(h), const SizedBox(height: 8)],
            if (doneDaily.isNotEmpty) ...[
              _DoneHeader(
                count: doneDaily.length,
                shown: _showDone,
                onToggle: () => setState(() => _showDone = !_showDone),
              ),
              if (_showDone)
                for (final h in doneDaily) ...[
                  tile(h),
                  const SizedBox(height: 8),
                ],
            ],
            if (shownMonthly.isNotEmpty) ...[
              const SizedBox(height: 12),
              Semantics(
                header: true,
                child: Text(
                  'THIS MONTH · ${monthNames[day.month - 1].toUpperCase()}',
                  style: AppFonts.label(),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Monthly goals don't count toward today's progress.",
                style: AppFonts.body(size: 12, color: Neon.muted),
              ),
              const SizedBox(height: 10),
              for (final h in shownMonthly) ...[
                tile(h),
                const SizedBox(height: 8),
              ],
            ],
          ],
        ],
      ),
    );
  }
}

class _WeekStrip extends StatelessWidget {
  const _WeekStrip({required this.selected, required this.onSelect});

  final DateTime selected;
  final ValueChanged<DateTime> onSelect;

  @override
  Widget build(BuildContext context) {
    final habitsState = context.watch<HabitsCubit>().state;
    final settings = context.watch<SettingsCubit>().state;
    final today = context.read<AppClock>().today;
    final accent = Theme.of(context).colorScheme.primary;
    final start = settings.weekStart(today);
    final total = habitsState.daily.length;
    return Row(
      children: [
        for (var i = 0; i < 7; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: Builder(
              builder: (context) {
                final d = addDays(start, i);
                final future = d.isAfter(today);
                final on = sameDay(d, selected);
                final isToday = sameDay(d, today);
                final done = habitsState.doneCount(d);
                final dot = future || done == 0
                    ? Colors.transparent
                    : done == total
                    ? (on ? Neon.bg : accent)
                    : (on ? Neon.bg : Neon.muted);
                return NeonBox(
                  height: 62,
                  radius: 16,
                  color: on ? accent : Neon.surface,
                  borderColor: on || isToday ? accent : Neon.line,
                  glow: on ? neonGlow(accent, alpha: 0.45) : null,
                  onTap: future ? null : () => onSelect(d),
                  selected: on,
                  semanticLabel:
                      '${weekdayNames[d.weekday - 1]} ${d.day} ${monthNames[d.month - 1]}',
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        weekdayNames[d.weekday - 1][0],
                        style: AppFonts.body(
                          size: 11,
                          weight: FontWeight.w600,
                          color: on
                              ? Neon.bg
                              : future
                              ? Neon.muted
                              : Neon.text,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${d.day}',
                        style: AppFonts.display(
                          size: 17,
                          color: on
                              ? Neon.bg
                              : future
                              ? Neon.muted
                              : Neon.text,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: dot,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _HabitTile extends StatelessWidget {
  const _HabitTile({
    required this.habit,
    required this.day,
    required this.onAct,
    required this.onLongPress,
  });

  final Habit habit;
  final DateTime day;
  final VoidCallback onAct;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;
    final today = context.read<AppClock>().today;
    final h = habit;
    final c = h.color;
    final done = h.isDoneOn(day);
    final v = h.valueOn(day);
    final stats = settings.stats(h, today);
    final streak = stats.currentStreak;
    final String meta;
    if (h.isMeasurable) {
      meta = h.target == null
          ? '${fmtNum(v)} ${h.unit}'
          : '${fmtNum(v)} / ${fmtNum(h.target!)} ${h.unit}';
    } else if (h.isPeriodic) {
      final p = stats.periodProgress(day);
      meta = '${p.done} of ${p.goal} this ${h.isMonthly ? 'month' : 'week'}';
    } else if (h.isQuit) {
      meta = streak == 0
          ? 'Quitting · start today'
          : 'Quitting · day $streak clean';
    } else {
      meta = streak == 0 ? 'Start a streak today' : '$streak-day streak';
    }

    final IconData btnIcon = h.isMeasurable && !done
        ? Icons.add_rounded
        : Icons.check_rounded;
    final btnBg = done
        ? c
        : (h.isMeasurable ? c.withValues(alpha: 0.14) : Colors.transparent);
    final btnBorder = done
        ? c
        : (h.isMeasurable ? c.withValues(alpha: 0.5) : Neon.line3);
    final btnFg = done ? Neon.bg : (h.isMeasurable ? c : Neon.muted);
    final actLabel = h.isMeasurable
        ? 'Add ${fmtNum(h.step)} ${h.unit} to ${h.name}'
        : 'Mark ${h.name}${done ? ' not done' : ' done'}';

    // The whole row logs: tap ticks (or adds a step), long-press opens the
    // quick-log sheet or the options. The circle on the right shows state
    // and is a second, labelled target for screen readers.
    return Semantics(
      onLongPressHint: h.isMeasurable ? 'Log an amount' : 'Habit options',
      child: NeonBox(
        height: 64,
        radius: 18,
        padding: const EdgeInsets.fromLTRB(12, 0, 10, 0),
        onTap: onAct,
        onLongPress: onLongPress,
        child: Row(
          children: [
            HabitIconTile(icon: h.icon, color: c),
            const SizedBox(width: 12),
            Expanded(
              child: Semantics(
                label: '${h.name}, $meta',
                excludeSemantics: true,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      h.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppFonts.body(size: 15, weight: FontWeight.w600),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      meta,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppFonts.body(size: 12, color: Neon.muted),
                    ),
                    if (h.isMeasurable && h.target != null) ...[
                      const SizedBox(height: 5),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: h.progressOn(day),
                          minHeight: 3,
                          backgroundColor: Neon.line,
                          color: c,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            CircleIconButton(
              icon: btnIcon,
              label: actLabel,
              onTap: onAct,
              color: btnBg,
              borderColor: btnBorder,
              borderWidth: 1.5,
              iconColor: btnFg,
              glow: done ? neonGlow(c, blur: 16) : null,
            ),
          ],
        ),
      ),
    );
  }
}

/// "DONE · 3" above the finished habits, with a Hide / Show toggle.
class _DoneHeader extends StatelessWidget {
  const _DoneHeader({
    required this.count,
    required this.shown,
    required this.onToggle,
  });

  final int count;
  final bool shown;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 4, bottom: 4),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text('DONE · $count', style: AppFonts.label()),
          ),
        ),
        TextButton.icon(
          onPressed: onToggle,
          iconAlignment: IconAlignment.end,
          icon: Icon(
            shown ? Icons.expand_less_rounded : Icons.expand_more_rounded,
            size: 18,
          ),
          label: Text(shown ? 'Hide' : 'Show'),
          style: TextButton.styleFrom(foregroundColor: Neon.muted),
        ),
      ],
    ),
  );
}

/// The Undo bar's text for a log on [day].
String describeLog(Habit h, DateTime day, {required bool isToday}) {
  final when = isToday ? '' : ' for ${shortDate(day)}';
  if (h.isMeasurable) {
    final v = h.valueOn(day);
    final t = h.target;
    final amount = t == null
        ? '${fmtNum(v)} ${h.unit}'
        : '${fmtNum(v)} / ${fmtNum(t)} ${h.unit}';
    return '${h.name}: $amount$when';
  }
  if (h.isQuit) {
    return h.isDoneOn(day)
        ? '${h.name}: clean day logged$when'
        : '${h.name}: clean day removed$when';
  }
  return h.isDoneOn(day)
      ? '${h.name} marked done$when'
      : '${h.name} marked not done$when';
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onAdd, this.onSamples});

  final VoidCallback onAdd;
  final VoidCallback? onSamples;

  @override
  Widget build(BuildContext context) => NeonCard(
    padding: const EdgeInsets.all(22),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('No habits yet', style: AppFonts.display(size: 22)),
        const SizedBox(height: 8),
        Text(
          'Build a routine or quit a pattern. Tick it off or log a number, '
          'and keep the streak lit.',
          style: AppFonts.body(size: 14, color: Neon.muted, height: 1.45),
        ),
        const SizedBox(height: 20),
        PrimaryButton(label: 'Create a habit', onPressed: onAdd),
        if (onSamples != null) ...[
          const SizedBox(height: 8),
          TextButton(
            onPressed: onSamples,
            child: const Text('Load sample habits'),
          ),
        ],
      ],
    ),
  );
}
