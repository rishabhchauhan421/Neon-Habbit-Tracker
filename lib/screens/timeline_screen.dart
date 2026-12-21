import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/app_settings.dart';
import '../l10n/l10n.dart';
import '../logic/dates.dart';
import '../logic/stats.dart';
import '../logic/timeline.dart';
import '../models/habit.dart';
import '../state/app_clock.dart';
import '../state/habits_cubit.dart';
import '../state/settings_cubit.dart';
import '../theme.dart';
import '../widgets/neon.dart';
import 'log_screen.dart';
import 'today_screen.dart' show showMonthDone;

/// A habit's whole history: every month since it started, newest first,
/// with its streak milestones and notes. Tap a day to mark it done or undo
/// it; long-press for notes and logged values.
class TimelineScreen extends StatefulWidget {
  const TimelineScreen({super.key, required this.habitId});

  final String habitId;

  @override
  State<TimelineScreen> createState() => _TimelineScreenState();
}

class _TimelineScreenState extends State<TimelineScreen> {
  /// Months shown before the habit's first day, for backfilling.
  int _earlierMonths = 0;

  static const _earlierStep = 3;

  HabitsCubit get _cubit => context.read<HabitsCubit>();

  HabitStats _statsFor(Habit h) => context.read<SettingsCubit>().state.stats(
    h,
    context.read<AppClock>().today,
  );

  /// [logCovered]: log a day a met monthly goal already covers. A plain tap
  /// on one only says the month is done; "Mark done" on the long-press
  /// sheet still logs it.
  void _toggle(Habit h, DateTime day, {bool logCovered = false}) {
    if (!logCovered && h.isCoveredByMonthOn(day)) {
      return showMonthDone(context, h, day);
    }
    final before = _streakEvents(h);
    _cubit.toggleDone(h.id, day);
    final after = _cubit.state.byId(h.id);
    if (after == null || !context.read<SettingsCubit>().state.celebrations) {
      return;
    }
    final reached = _streakEvents(after).difference(before);
    if (reached.isEmpty) return;
    final best = reached.reduce((a, b) => a.length >= b.length ? a : b);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            context.l10n.keepItGoing(milestone: context.l10n.eventTitle(best)),
          ),
        ),
      );
  }

  Set<TimelineEvent> _streakEvents(Habit h) => {
    for (final e in buildTimeline(_statsFor(h)))
      if (e.kind == TimelineEventKind.streak) e,
  };

  Future<void> _editNote(Habit h, DateTime day) async {
    final l10n = context.l10n;
    final existing = h.notes[dayKey(day)] ?? '';
    final text = await promptText(
      context,
      title: existing.isEmpty
          ? l10n.noteFor(date: l10n.shortDate(day))
          : l10n.editNoteFor(date: l10n.shortDate(day)),
      hint: l10n.howDidItGo,
      initial: existing,
      action: l10n.save,
    );
    if (text == null || !mounted) return;
    final latest = _cubit.state.byId(h.id) ?? h;
    _cubit.setValue(h.id, day, latest.valueOn(day), note: text);
  }

  Future<void> _dayOptions(Habit h, DateTime day) async {
    final l10n = context.l10n;
    final done = h.isDoneOn(day);
    final hasNote = h.notes.containsKey(dayKey(day));
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                child: Text(
                  l10n.dayTitle(day),
                  style: AppFonts.display(size: 20),
                ),
              ),
              _option(
                context,
                'toggle',
                done ? Icons.undo_rounded : Icons.check_rounded,
                done ? l10n.markNotDone : l10n.markDone,
              ),
              if (h.isMeasurable)
                _option(context, 'log', Icons.edit_note_rounded, l10n.logValue),
              _option(
                context,
                'note',
                Icons.sticky_note_2_outlined,
                hasNote ? l10n.editNote : l10n.addNote,
              ),
              if (hasNote)
                _option(
                  context,
                  'clear-note',
                  Icons.delete_outline_rounded,
                  l10n.removeNote,
                ),
            ],
          ),
        ),
      ),
    );
    if (!mounted || choice == null) return;
    switch (choice) {
      case 'toggle':
        _toggle(h, day, logCovered: true);
      case 'log':
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => LogScreen(habitId: h.id, day: day),
          ),
        );
      case 'note':
        await _editNote(h, day);
      case 'clear-note':
        _cubit.setValue(h.id, day, h.valueOn(day), note: '');
    }
  }

  Widget _option(
    BuildContext context,
    String value,
    IconData icon,
    String label,
  ) => ListTile(
    leading: Icon(icon, color: Neon.text),
    title: Text(label, style: AppFonts.body(size: 15)),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    onTap: () => Navigator.pop(context, value),
  );

  @override
  Widget build(BuildContext context) {
    final h = context.watch<HabitsCubit>().state.byId(widget.habitId);
    final settings = context.watch<SettingsCubit>().state;
    final today = context.read<AppClock>().today;
    if (h == null) {
      return Scaffold(body: Center(child: Text(context.l10n.habitNotFound)));
    }
    final stats = settings.stats(h, today);
    final events = buildTimeline(stats);
    final months = monthsBetween(
      addMonths(startOfMonth(stats.firstDay), -_earlierMonths),
      today,
    );
    final byMonth = <DateTime, List<TimelineEvent>>{};
    for (final e in events) {
      byMonth.putIfAbsent(startOfMonth(e.date), () => []).add(e);
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          itemCount: months.length + 3,
          itemBuilder: (context, i) {
            if (i == 0) return _header(h, today);
            if (i == 1) return _summary(h, stats);
            if (i == months.length + 2) {
              return Padding(
                padding: const EdgeInsets.only(top: 24),
                child: NeonBox(
                  height: 48,
                  radius: 14,
                  dashed: true,
                  borderColor: Neon.line2,
                  onTap: () => setState(() => _earlierMonths += _earlierStep),
                  child: Center(
                    child: Text(
                      context.l10n.showEarlier,
                      style: AppFonts.display(
                        size: 15,
                        weight: FontWeight.w600,
                        color: Neon.muted,
                      ),
                    ),
                  ),
                ),
              );
            }
            final month = months[i - 2];
            return _MonthSection(
              key: ValueKey(month),
              habit: h,
              month: month,
              today: today,
              monday: settings.weekStartsMonday,
              events: byMonth[month] ?? const [],
              onTapDay: (d) => _toggle(h, d),
              onLongPressDay: (d) => _dayOptions(h, d),
              onTapNote: (d) => _editNote(h, d),
            );
          },
        ),
      ),
    );
  }

  Widget _header(Habit h, DateTime today) => Row(
    children: [
      CircleIconButton(
        icon: Icons.chevron_left_rounded,
        label: context.l10n.back,
        onTap: () => Navigator.pop(context),
      ),
      const SizedBox(width: 12),
      HabitIconTile(icon: h.icon, color: h.color, size: 40, radius: 12),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.timelineHeader, style: AppFonts.label()),
            const SizedBox(height: 2),
            Text(
              h.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppFonts.display(size: 22),
            ),
          ],
        ),
      ),
      const SizedBox(width: 8),
      NeonBox(
        height: 40,
        radius: 12,
        color: h.color.withValues(alpha: 0.12),
        borderColor: h.color.withValues(alpha: 0.5),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        semanticLabel: context.l10n.addNoteToday,
        onTap: () => _editNote(h, today),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add_rounded, size: 18, color: h.color),
            const SizedBox(width: 4),
            Text(
              context.l10n.note,
              style: AppFonts.display(
                size: 14,
                weight: FontWeight.w600,
                color: h.color,
              ),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _summary(Habit h, HabitStats stats) {
    final l10n = context.l10n;
    Widget tile(String value, String label, Color? c) => Expanded(
      child: NeonBox(
        radius: 18,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: AppFonts.display(size: 22, color: c)),
            const SizedBox(height: 4),
            Text(label, style: AppFonts.body(size: 12, color: Neon.muted)),
          ],
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                tile(
                  l10n.streakLength(stats.currentStreak, h.goal),
                  l10n.streak,
                  h.color,
                ),
                const SizedBox(width: 10),
                tile(
                  l10n.streakLength(stats.bestStreak, h.goal),
                  l10n.bestStreak,
                  null,
                ),
                const SizedBox(width: 10),
                tile('${stats.totalDone}', l10n.daysDone, null),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            h.isMeasurable ? l10n.timelineHintValues : l10n.timelineHint,
            style: AppFonts.body(size: 12, color: Neon.muted, height: 1.4),
          ),
        ],
      ),
    );
  }
}

/// One month: its calendar and the milestones that happened in it.
class _MonthSection extends StatelessWidget {
  const _MonthSection({
    super.key,
    required this.habit,
    required this.month,
    required this.today,
    required this.monday,
    required this.events,
    required this.onTapDay,
    required this.onLongPressDay,
    required this.onTapNote,
  });

  final Habit habit;
  final DateTime month;
  final DateTime today;
  final bool monday;
  final List<TimelineEvent> events;
  final ValueChanged<DateTime> onTapDay;
  final ValueChanged<DateTime> onLongPressDay;
  final ValueChanged<DateTime> onTapNote;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final days = daysInMonth(month);
    final lead = weekdayIndex(month, monday: monday);
    final rows = ((lead + days) / 7).ceil();
    var done = 0;
    for (var i = 0; i < days; i++) {
      final d = addDays(month, i);
      if (!d.isAfter(today) && habit.isDoneOn(d)) done++;
    }
    final labels = [
      for (var i = 0; i < 7; i++)
        l10n.weekdayShort((i + (monday ? 0 : 6)) % 7 + 1),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.monthYear(month),
                  style: AppFonts.display(size: 18),
                ),
              ),
              Text(
                l10n.monthDoneCount(count: done),
                style: AppFonts.body(size: 13, color: Neon.muted),
              ),
            ],
          ),
          const SizedBox(height: 10),
          NeonCard(
            padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
            child: Column(
              children: [
                Row(
                  children: [
                    for (final l in labels)
                      Expanded(
                        child: Text(
                          l,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.visible,
                          textAlign: TextAlign.center,
                          style: AppFonts.body(size: 11, color: Neon.muted),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                for (var r = 0; r < rows; r++)
                  Row(
                    children: [
                      for (var c = 0; c < 7; c++)
                        Expanded(
                          child: Builder(
                            builder: (context) {
                              final n = r * 7 + c - lead;
                              if (n < 0 || n >= days) {
                                return const AspectRatio(aspectRatio: 1);
                              }
                              final d = addDays(month, n);
                              return _DayCell(
                                habit: habit,
                                day: d,
                                today: today,
                                onTap: () => onTapDay(d),
                                onLongPress: () => onLongPressDay(d),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          ),
          if (events.isNotEmpty) ...[
            const SizedBox(height: 14),
            for (var i = 0; i < events.length; i++)
              _EventRow(
                event: events[i],
                color: habit.color,
                last: i == events.length - 1,
                onTap: events[i].kind == TimelineEventKind.note
                    ? () => onTapNote(events[i].date)
                    : null,
              ),
          ],
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.habit,
    required this.day,
    required this.today,
    required this.onTap,
    required this.onLongPress,
  });

  final Habit habit;
  final DateTime day;
  final DateTime today;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = habit.color;
    final future = day.isAfter(today);
    final isToday = sameDay(day, today);
    final done = !future && habit.isDoneOn(day);
    // A met monthly goal fills every day of its month, a shade lighter
    // than the days it was logged.
    final covered = habit.isCoveredByMonthOn(day);
    final partial = !future && !done && habit.progressOn(day) > 0;
    final hasNote = habit.notes.containsKey(dayKey(day));
    final bg = done
        ? c
        : covered
        ? c.withValues(alpha: 0.55)
        : partial
        ? c.withValues(alpha: 0.3)
        : future
        ? Colors.transparent
        : Neon.surface2;
    final fg = done || covered
        ? Neon.bg
        : future
        ? Neon.line3
        : Neon.text;
    final label = [
      l10n.longDateYear(day),
      covered
          ? l10n.stateDoneForMonth(month: l10n.month(day))
          : future
          ? l10n.stateUpcoming
          : done
          ? l10n.stateDone
          : partial
          ? l10n.statePartlyDone
          : l10n.stateNotDone,
      if (hasNote) l10n.stateHasNote,
    ].join(', ');

    return Padding(
      padding: const EdgeInsets.all(3),
      child: AspectRatio(
        aspectRatio: 1,
        child: Semantics(
          container: true,
          button: !future,
          label: label,
          excludeSemantics: true,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              boxShadow: done ? neonGlow(c, blur: 10, alpha: 0.35) : null,
            ),
            child: Material(
              color: bg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: isToday
                    ? BorderSide(color: done ? Neon.text : c, width: 2)
                    : BorderSide(
                        color: future && !covered
                            ? Neon.line
                            : Colors.transparent,
                      ),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: future ? null : onTap,
                onLongPress: future ? null : onLongPress,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      '${day.day}',
                      style: AppFonts.display(
                        size: 14,
                        weight: isToday ? FontWeight.w700 : FontWeight.w500,
                        color: fg,
                      ),
                    ),
                    if (hasNote)
                      Positioned(
                        bottom: 4,
                        child: Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: done ? Neon.bg : c,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EventRow extends StatelessWidget {
  const _EventRow({
    required this.event,
    required this.color,
    required this.last,
    this.onTap,
  });

  final TimelineEvent event;
  final Color color;
  final bool last;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = event.date;
    final title = l10n.eventTitle(event);
    final icon = switch (event.kind) {
      TimelineEventKind.started => Icons.flag_rounded,
      TimelineEventKind.streak => Icons.local_fire_department_rounded,
      TimelineEventKind.note => Icons.sticky_note_2_outlined,
    };
    final isNote = event.kind == TimelineEventKind.note;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    boxShadow: neonGlow(color, blur: 12, alpha: 0.45),
                  ),
                  child: Icon(icon, size: 15, color: Neon.bg),
                ),
                if (!last)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: Neon.line2,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: last ? 0 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: l10n.eventDate(d),
                            style: AppFonts.display(size: 15),
                          ),
                          TextSpan(
                            text: '  ${l10n.weekdayShort(d.weekday)}',
                            style: AppFonts.body(size: 13, color: Neon.muted),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  NeonBox(
                    radius: 14,
                    onTap: onTap,
                    semanticLabel: isNote ? l10n.noteLabel(note: title) : null,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          icon,
                          size: 18,
                          color: isNote ? Neon.muted : color,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            title,
                            style: isNote
                                ? AppFonts.body(size: 14, height: 1.4)
                                : AppFonts.display(
                                    size: 15,
                                    weight: FontWeight.w600,
                                    color: color,
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
