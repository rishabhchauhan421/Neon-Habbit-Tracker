import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../logic/dates.dart';
import '../models/habit.dart';
import '../domain/app_settings.dart';
import '../state/app_clock.dart';
import '../state/habits_cubit.dart';
import '../state/settings_cubit.dart';
import '../theme.dart';
import '../widgets/neon.dart';
import 'habit_actions.dart' show openLog, showHabitOptions;
import 'quick_log_sheet.dart';
import 'today_screen.dart'
    show describeLog, describeMonthDone, keepActionBar, showMonthDone;

class WeekScreen extends StatefulWidget {
  const WeekScreen({super.key, required this.onOpenInsights});

  final ValueChanged<String> onOpenInsights;

  @override
  State<WeekScreen> createState() => _WeekScreenState();
}

class _WeekScreenState extends State<WeekScreen> {
  int _offset = 0;

  String _title(AppLocalizations l10n) => switch (_offset) {
    0 => l10n.thisWeek,
    -1 => l10n.lastWeek,
    _ => l10n.weeksAgo(count: -_offset),
  };

  /// Tapping a day square logs that day: ticks a tick habit, fills a count
  /// habit to its target, or clears a day that's already done.
  void _toggle(Habit h, DateTime day) {
    // A met monthly goal covers its whole month: say so, don't log again.
    if (h.isCoveredByMonthOn(day)) return showMonthDone(context, h, day);
    _record(h, day, () => context.read<HabitsCubit>().toggleDone(h.id, day));
  }

  /// Long-press on a count habit's day: the quick-log sheet for that day.
  Future<void> _hold(Habit h, DateTime day) async {
    final today = context.read<AppClock>().today;
    final result = await showQuickLog(
      context,
      h,
      day,
      isToday: sameDay(day, today),
    );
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
        await showHabitOptions(
          context,
          h,
          day: day,
          onInsights: () => widget.onOpenInsights(h.id),
        );
      case null:
        break;
    }
  }

  /// Runs [change], buzzes, and offers Undo for that day's value and note.
  void _record(Habit before, DateTime day, VoidCallback change) {
    final cubit = context.read<HabitsCubit>();
    final today = context.read<AppClock>().today;
    final wasDone = before.isDoneOn(day);
    final prevValue = before.valueOn(day);
    final prevNote = before.notes[dayKey(day)] ?? '';
    change();
    final after = cubit.state.byId(before.id);
    if (after == null || after == before) return;
    if (after.isDoneOn(day) && !wasDone) {
      HapticFeedback.mediumImpact();
    } else {
      HapticFeedback.selectionClick();
    }
    final l10n = context.l10n;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            after.isMonthDoneOn(day) && !before.isMonthDoneOn(day)
                ? describeMonthDone(l10n, after, day)
                : describeLog(l10n, after, day, isToday: sameDay(day, today)),
          ),
          duration: const Duration(seconds: 4),
          // A bar with an action stays up forever unless told otherwise.
          persist: keepActionBar(context),
          action: SnackBarAction(
            label: l10n.undo,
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
    final l10n = context.l10n;
    final habitsState = context.watch<HabitsCubit>().state;
    final settings = context.watch<SettingsCubit>().state;
    final today = context.read<AppClock>().today;
    final accent = Theme.of(context).colorScheme.primary;
    final start = addDays(settings.weekStart(today), 7 * _offset);
    final end = addDays(start, 6);
    final habits = habitsState.active;
    final elapsed = List.generate(
      7,
      (i) => addDays(start, i),
    ).where((d) => !d.isAfter(today)).toList();
    final daysLeft = 7 - elapsed.length;
    // The week score is daily check-ins, so monthly goals stay out of it.
    final scored = habitsState.daily;
    var hits = 0;
    for (final h in scored) {
      for (final d in elapsed) {
        if (h.isDoneOn(d)) hits++;
      }
    }
    final checks = scored.length * elapsed.length;
    final score = checks == 0 ? 0 : (100 * hits / checks).round();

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
                    Text(_title(l10n), style: AppFonts.label()),
                    const SizedBox(height: 4),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        l10n.dateRange(start, end),
                        style: AppFonts.display(
                          size: 30,
                          height: 1,
                          letterSpacing: -0.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              CircleIconButton(
                icon: Icons.chevron_left_rounded,
                label: l10n.previousWeek,
                onTap: () => setState(() => _offset--),
              ),
              const SizedBox(width: 8),
              CircleIconButton(
                icon: Icons.chevron_right_rounded,
                label: l10n.nextWeek,
                onTap: _offset >= 0 ? null : () => setState(() => _offset++),
              ),
            ],
          ),
          const SizedBox(height: 20),
          NeonCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Row(
              children: [
                Text(
                  '$score%',
                  style: AppFonts.display(
                    size: 40,
                    height: 1,
                    color: accent,
                    shadows: [
                      Shadow(
                        color: accent.withValues(alpha: 0.5),
                        blurRadius: 18,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _offset == 0 ? l10n.weekScoreSoFar : l10n.weekScore,
                        style: AppFonts.body(size: 15, weight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        [
                          l10n.checkInsHit(hits: hits, total: checks),
                          if (daysLeft > 0) l10n.daysLeft(count: daysLeft),
                        ].join(' · '),
                        style: AppFonts.body(size: 13, color: Neon.muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (habits.isEmpty)
            Text(l10n.weekEmpty, style: AppFonts.body(color: Neon.muted)),
          for (final h in habits) ...[
            Builder(
              builder: (context) {
                final stats = settings.stats(h, today);
                final done = stats.doneInWeek(start);
                final String count;
                if (h.isMonthly) {
                  final m = end.isAfter(today) ? today : end;
                  count = l10n.doneInMonth(
                    done: stats.doneInMonth(m),
                    goal: h.monthlyDays,
                    month: l10n.monthShort(m),
                  );
                } else if (h.isWeekly) {
                  count = l10n.doneOfWeeklyGoal(done: done, goal: h.weeklyDays);
                } else {
                  count = l10n.doneOfSevenDays(done: done);
                }
                // The name row opens insights; each day square logs that day.
                return NeonBox(
                  radius: 18,
                  padding: const EdgeInsets.all(14),
                  onTap: () => widget.onOpenInsights(h.id),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Semantics(
                        button: true,
                        label: '${h.name}, $count',
                        excludeSemantics: true,
                        onTap: () => widget.onOpenInsights(h.id),
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: h.color,
                                shape: BoxShape.circle,
                                boxShadow: neonGlow(h.color, blur: 8),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                h.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppFonts.body(
                                  size: 15,
                                  weight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: MediaQuery.sizeOf(context).width / 2,
                              ),
                              child: Text(
                                count,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppFonts.body(
                                  size: 12,
                                  color: Neon.muted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          for (var i = 0; i < 7; i++) ...[
                            if (i > 0) const SizedBox(width: 6),
                            Expanded(child: _cell(h, addDays(start, i), today)),
                          ],
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 6),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _legend(accent, l10n.legendDone),
              _legend(accent.withValues(alpha: 0.28), l10n.legendPartial),
              _legend(Neon.surface2, l10n.legendMissed, border: Neon.line2),
              _legend(
                Colors.transparent,
                l10n.legendUpcoming,
                border: Neon.line3,
              ),
              if (habits.any((h) => h.isMonthly))
                _legend(
                  accent.withValues(alpha: _coveredAlpha),
                  l10n.legendMonthDone,
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// How strongly a day covered by a met monthly goal is filled.
  static const _coveredAlpha = 0.55;

  Widget _cell(Habit h, DateTime d, DateTime today) {
    final l10n = context.l10n;
    final future = d.isAfter(today);
    final isToday = sameDay(d, today);
    final p = future ? 0.0 : h.progressOn(d);
    final c = h.color;
    // A monthly goal that's met fills every day of its month, upcoming ones
    // too, a shade lighter than the days it was actually logged.
    final covered = h.isCoveredByMonthOn(d);
    final bg = covered
        ? c.withValues(alpha: _coveredAlpha)
        : future
        ? Colors.transparent
        : p >= 1
        ? c
        : p > 0
        ? c.withValues(alpha: 0.28)
        : Neon.surface2;
    final fg = p >= 1 || covered ? Neon.bg : (p > 0 ? Neon.text : Neon.muted);
    final border = isToday
        ? Neon.text
        : covered
        ? Colors.transparent
        : future
        ? Neon.line3
        : (p == 0 ? Neon.line2 : Colors.transparent);
    final done = !future && h.isDoneOn(d);
    final String state;
    if (covered) {
      state = l10n.stateDoneForMonth(month: l10n.month(d));
    } else if (future) {
      state = l10n.stateUpcoming;
    } else if (h.isMeasurable) {
      state = l10n.amount(h.valueOn(d), h.unit);
    } else {
      state = done ? l10n.stateDone : l10n.stateNotDone;
    }
    return Semantics(
      container: true,
      button: !future,
      label: '${h.name}, ${l10n.fullDate(d)}, $state',
      hint: future || covered ? null : (done ? l10n.tapToClear : l10n.tapToLog),
      excludeSemantics: true,
      child: AspectRatio(
        aspectRatio: 1,
        child: Material(
          color: bg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: border, width: isToday ? 1.5 : 1),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            // A future day swallows the tap so it never opens insights.
            onTap: future ? () {} : () => _toggle(h, d),
            splashFactory: future ? NoSplash.splashFactory : null,
            highlightColor: future ? Colors.transparent : null,
            onLongPress: future || !h.isMeasurable ? null : () => _hold(h, d),
            child: Center(
              child: Text(
                l10n.weekdayLetter(d.weekday),
                style: AppFonts.body(
                  size: 11,
                  weight: FontWeight.w600,
                  color: fg,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _legend(Color c, String label, {Color? border}) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: c,
          borderRadius: BorderRadius.circular(4),
          border: border == null ? null : Border.all(color: border),
        ),
      ),
      const SizedBox(width: 6),
      Flexible(
        child: Text(label, style: AppFonts.body(size: 12, color: Neon.muted)),
      ),
    ],
  );
}
