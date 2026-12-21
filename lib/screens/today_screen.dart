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
import 'day_slider.dart';
import 'habit_actions.dart';
import 'quick_log_sheet.dart';

/// Filters that aren't a saved category. Never shown as they are.
const _all = '\u0000all';
const _quitting = '\u0000quitting';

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
  String _filter = _all;
  bool _showDone = true;

  bool _matches(Habit h) => switch (_filter) {
    _all => true,
    _quitting => h.isQuit,
    _ => h.category == _filter,
  };

  /// The check button: ticks a tick habit, adds one step to a count habit.
  void _act(Habit h, DateTime day) {
    // A met monthly goal already covers every day of its month. Tapping a
    // day it wasn't logged on says so instead of logging a second day.
    if (h.isCoveredByMonthOn(day)) {
      final last = h.doneDaysInMonth(day).last;
      return showMonthDone(
        context,
        h,
        day,
        onShowDay: () => setState(
          () => _day = sameDay(last, context.read<AppClock>().today)
              ? null
              : last,
        ),
      );
    }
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
    final l10n = context.l10n;
    final message = allDone
        ? l10n.allDone
        : after.isMonthDoneOn(day) && !before.isMonthDoneOn(day)
        ? describeMonthDone(l10n, after, day)
        : describeLog(l10n, after, day, isToday: sameDay(day, today));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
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
    final day = _day ?? today;
    final active = habitsState.active;
    final filters = [
      _all,
      ...habitsState.categories,
      if (active.any((h) => h.isQuit)) _quitting,
    ];
    if (!filters.contains(_filter)) _filter = _all;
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
      onOpen: () => widget.onOpenInsights(h.id),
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
                          ? l10n.upper(l10n.weekday(day.weekday))
                          : l10n.editingDay(
                              weekday: l10n.upper(l10n.weekday(day.weekday)),
                            ),
                      style: AppFonts.label(),
                    ),
                    const SizedBox(height: 4),
                    // Keeps "26 November" on one line next to the Today button.
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        day.year == today.year
                            ? l10n.longDate(day)
                            : l10n.shortDateYear(day),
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
              if (!isToday) ...[
                NeonBox(
                  height: 44,
                  radius: 22,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  borderColor: accent,
                  semanticLabel: l10n.backToToday,
                  onTap: () => setState(() => _day = null),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.today,
                        style: AppFonts.body(
                          size: 14,
                          weight: FontWeight.w600,
                          color: accent,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
              ],
              NeonBox(
                height: 44,
                radius: 22,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                semanticLabel: l10n.longestStreakLabel(count: streak.days),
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
          const SizedBox(height: 6),
          DaySlider(
            selected: day,
            onSelect: (d) =>
                setState(() => _day = sameDay(d, today) ? null : d),
          ),
          const SizedBox(height: 6),
          NeonBox(
            radius: 24,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(
              children: [
                ProgressRing(
                  progress: total == 0 ? 0 : done / total,
                  color: accent,
                  semanticLabel: l10n.progressRing,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: _highlight(
                            l10n.doneOfTotal(done: done, total: total),
                            '$done',
                            accent,
                          ),
                        ),
                        style: AppFonts.display(size: 22, letterSpacing: -0.2),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        onlyMonthly
                            ? l10n.onlyMonthlyHint
                            : total == 0
                            ? l10n.addHabitHint
                            : left == 0
                            ? l10n.allDone
                            : l10n.habitsLeft(count: left),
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
                  label: switch (filters[i]) {
                    _all => l10n.filterAll,
                    _quitting => l10n.filterQuitting,
                    final saved => l10n.category(saved),
                  },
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
                  l10n.thisMonthHeader(month: l10n.upper(l10n.month(day))),
                  style: AppFonts.label(),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.monthlyNotToday,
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

class _HabitTile extends StatelessWidget {
  const _HabitTile({
    required this.habit,
    required this.day,
    required this.onAct,
    required this.onOpen,
    required this.onLongPress,
  });

  final Habit habit;
  final DateTime day;
  final VoidCallback onAct;
  final VoidCallback onOpen;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = context.watch<SettingsCubit>().state;
    final today = context.read<AppClock>().today;
    final h = habit;
    final c = h.color;
    final monthDone = h.isMonthDoneOn(day);
    final done = h.isDoneOn(day) || monthDone;
    final v = h.valueOn(day);
    final stats = settings.stats(h, today);
    final streak = stats.currentStreak;
    final String meta;
    if (monthDone) {
      meta = monthDoneMeta(l10n, h, day);
    } else if (h.isMeasurable) {
      meta = l10n.progress(v, h.target, h.unit);
    } else if (h.isPeriodic) {
      final p = stats.periodProgress(day);
      meta = h.isMonthly
          ? l10n.goalThisMonth(done: p.done, goal: p.goal)
          : l10n.goalThisWeek(done: p.done, goal: p.goal);
    } else if (h.isQuit) {
      meta = streak == 0 ? l10n.quittingStart : l10n.quittingDay(count: streak);
    } else {
      meta = streak == 0 ? l10n.startStreak : l10n.dayStreak(count: streak);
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
    final actLabel = monthDone && !h.isDoneOn(day)
        ? l10n.doneForMonthLabel(habit: h.name, month: l10n.month(day))
        : h.isMeasurable
        ? l10n.addAmountTo(amount: l10n.amount(h.step, h.unit), habit: h.name)
        : done
        ? l10n.markHabitNotDone(habit: h.name)
        : l10n.markHabitDone(habit: h.name);

    // Only the circle on the right logs (tick, or add a step), so a stray tap
    // never changes a day. Tapping anywhere else on the row opens the habit's
    // insights; long-press opens the quick-log sheet or the options.
    return Semantics(
      onTapHint: l10n.openInsights,
      onLongPressHint: h.isMeasurable ? l10n.logAmount : l10n.habitOptions,
      child: NeonBox(
        height: 64,
        radius: 18,
        padding: const EdgeInsets.fromLTRB(12, 0, 10, 0),
        onTap: onOpen,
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
            child: Text(
              context.l10n.doneHeader(count: count),
              style: AppFonts.label(),
            ),
          ),
        ),
        TextButton.icon(
          onPressed: onToggle,
          iconAlignment: IconAlignment.end,
          icon: Icon(
            shown ? Icons.expand_less_rounded : Icons.expand_more_rounded,
            size: 18,
          ),
          label: Text(shown ? context.l10n.hide : context.l10n.show),
          style: TextButton.styleFrom(foregroundColor: Neon.muted),
        ),
      ],
    ),
  );
}

/// "Done for December · logged 3 Dec" under a monthly goal whose month is
/// met, on every day of that month.
String monthDoneMeta(AppLocalizations l10n, Habit h, DateTime day) {
  final days = h.doneDaysInMonth(day);
  final month = l10n.month(day);
  return days.length == 1
      ? l10n.monthMetaLogged(month: month, date: l10n.shortDate(days.first))
      : l10n.monthMetaDays(
          month: month,
          done: days.length,
          goal: h.monthlyDays,
        );
}

/// [text] with the first [part] in [color].
List<TextSpan> _highlight(String text, String part, Color color) {
  final at = text.indexOf(part);
  if (at < 0) return [TextSpan(text: text)];
  return [
    TextSpan(text: text.substring(0, at)),
    TextSpan(
      text: part,
      style: TextStyle(color: color),
    ),
    TextSpan(text: text.substring(at + part.length)),
  ];
}

/// The snack bar text when a monthly goal's month is met.
String describeMonthDone(AppLocalizations l10n, Habit h, DateTime day) {
  final days = h.doneDaysInMonth(day);
  final month = l10n.month(day);
  return days.length == 1
      ? l10n.monthDoneLogged(
          habit: h.name,
          month: month,
          date: l10n.shortDate(days.first),
        )
      : l10n.monthDoneDays(
          habit: h.name,
          month: month,
          done: days.length,
          goal: h.monthlyDays,
        );
}

/// Tells the user a monthly goal already covers [day]. [onShowDay], when
/// given, adds a button that jumps to the last logged day, where the log
/// can be undone.
void showMonthDone(
  BuildContext context,
  Habit h,
  DateTime day, {
  VoidCallback? onShowDay,
}) {
  HapticFeedback.selectionClick();
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(describeMonthDone(context.l10n, h, day)),
        duration: const Duration(seconds: 4),
        persist: keepActionBar(context),
        action: onShowDay == null
            ? null
            : SnackBarAction(
                label: context.l10n.showDate(
                  date: context.l10n.shortDate(h.doneDaysInMonth(day).last),
                ),
                onPressed: onShowDay,
              ),
      ),
    );
}

/// Whether a snack bar with an action should stay up past its duration.
///
/// Flutter keeps every bar that has an action on screen until it is tapped
/// or swiped away, so the log bars would never leave. They should time out,
/// except for screen reader users, who need time to reach the button.
bool keepActionBar(BuildContext context) =>
    MediaQuery.accessibleNavigationOf(context);

/// The Undo bar's text for a log on [day].
String describeLog(
  AppLocalizations l10n,
  Habit h,
  DateTime day, {
  required bool isToday,
}) {
  final name = h.name;
  final date = l10n.shortDate(day);
  if (h.isMeasurable) {
    final amount = l10n.progress(h.valueOn(day), h.target, h.unit);
    return isToday
        ? l10n.loggedAmount(habit: name, amount: amount)
        : l10n.loggedAmountOn(habit: name, amount: amount, date: date);
  }
  return switch ((quit: h.isQuit, done: h.isDoneOn(day), today: isToday)) {
    (quit: true, done: true, today: true) => l10n.cleanLogged(habit: name),
    (quit: true, done: true, today: false) => l10n.cleanLoggedOn(
      habit: name,
      date: date,
    ),
    (quit: true, done: false, today: true) => l10n.cleanRemoved(habit: name),
    (quit: true, done: false, today: false) => l10n.cleanRemovedOn(
      habit: name,
      date: date,
    ),
    (quit: false, done: true, today: true) => l10n.markedDone(habit: name),
    (quit: false, done: true, today: false) => l10n.markedDoneOn(
      habit: name,
      date: date,
    ),
    (quit: false, done: false, today: true) => l10n.markedNotDone(habit: name),
    (quit: false, done: false, today: false) => l10n.markedNotDoneOn(
      habit: name,
      date: date,
    ),
  };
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
        Text(context.l10n.noHabits, style: AppFonts.display(size: 22)),
        const SizedBox(height: 8),
        Text(
          context.l10n.noHabitsBody,
          style: AppFonts.body(size: 14, color: Neon.muted, height: 1.45),
        ),
        const SizedBox(height: 20),
        PrimaryButton(label: context.l10n.createAHabit, onPressed: onAdd),
        if (onSamples != null) ...[
          const SizedBox(height: 8),
          TextButton(
            onPressed: onSamples,
            child: Text(context.l10n.loadSamples),
          ),
        ],
      ],
    ),
  );
}
