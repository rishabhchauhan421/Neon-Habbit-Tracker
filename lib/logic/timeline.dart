import 'package:equatable/equatable.dart';

import '../models/habit.dart';
import 'dates.dart';
import 'stats.dart';

enum TimelineEventKind { started, streak, note }

/// One milestone on a habit's timeline: when it started, a streak
/// milestone it reached, or a note left on a day.
class TimelineEvent extends Equatable {
  const TimelineEvent.started(this.date)
    : kind = TimelineEventKind.started,
      length = 0,
      unit = '',
      note = null;

  const TimelineEvent.streak(this.date, this.length, this.unit)
    : kind = TimelineEventKind.streak,
      note = null;

  const TimelineEvent.note(this.date, String this.note)
    : kind = TimelineEventKind.note,
      length = 0,
      unit = '';

  final DateTime date;
  final TimelineEventKind kind;

  /// Streak length, in [unit]s ("day", "week", "month").
  final int length;
  final String unit;
  final String? note;

  /// "7-Day Streak!", "Habit started", or the note text.
  String get title => switch (kind) {
    TimelineEventKind.started => 'Habit started',
    TimelineEventKind.streak =>
      '$length-${unit[0].toUpperCase()}${unit.substring(1)} Streak!',
    TimelineEventKind.note => note!,
  };

  @override
  List<Object?> get props => [date, kind, length, unit, note];
}

/// Streak lengths worth celebrating, in days.
bool isDailyMilestone(int n) =>
    const {7, 14, 21, 30, 50, 75, 100, 150, 200, 250, 300}.contains(n) ||
    (n > 0 && n % 365 == 0) ||
    (n > 300 && n % 100 == 0);

/// Streak lengths worth celebrating, in weeks.
bool isWeeklyMilestone(int n) =>
    const {2, 4, 8, 12, 26}.contains(n) || (n > 0 && n % 52 == 0);

/// Streak lengths worth celebrating, in months.
bool isMonthlyMilestone(int n) =>
    const {2, 3, 6, 9}.contains(n) || (n > 0 && n % 12 == 0);

/// The whole history of a habit as milestones, newest first.
///
/// Built from the log on every call, so marking or clearing a day moves,
/// adds or removes the streak milestones that depend on it.
List<TimelineEvent> buildTimeline(HabitStats stats) {
  final habit = stats.habit;
  final today = stats.today;
  final first = stats.firstDay;
  final unit = stats.streakUnit;
  final out = <TimelineEvent>[TimelineEvent.started(first)];

  if (habit.isPeriodic) {
    final milestone = habit.isMonthly ? isMonthlyMilestone : isWeeklyMilestone;
    final last = stats.periodStart(today);
    var len = 0;
    for (
      var p = stats.periodStart(first);
      !p.isAfter(last);
      p = stats.nextPeriod(p)
    ) {
      final hit = _goalReachedOn(habit, p, stats.nextPeriod(p), today);
      if (hit != null) {
        len++;
        if (milestone(len)) out.add(TimelineEvent.streak(hit, len, unit));
      } else if (p != last) {
        len = 0;
      }
    }
  } else {
    var len = 0;
    for (var d = first; !d.isAfter(today); d = addDays(d, 1)) {
      if (habit.isDoneOn(d)) {
        len++;
        if (isDailyMilestone(len)) out.add(TimelineEvent.streak(d, len, unit));
      } else {
        len = 0;
      }
    }
  }

  for (final e in habit.notes.entries) {
    final d = parseDayKey(e.key);
    if (!d.isAfter(today)) out.add(TimelineEvent.note(d, e.value));
  }

  // Newest first. On the same day: notes, then streaks, then the start.
  out.sort((a, b) {
    final byDate = b.date.compareTo(a.date);
    if (byDate != 0) return byDate;
    return _sameDayOrder(a.kind).compareTo(_sameDayOrder(b.kind));
  });
  return out;
}

int _sameDayOrder(TimelineEventKind k) => switch (k) {
  TimelineEventKind.note => 0,
  TimelineEventKind.streak => 1,
  TimelineEventKind.started => 2,
};

/// The day inside [start, end) on which the period's goal was reached, or
/// null if it wasn't (counting only days up to [today]).
DateTime? _goalReachedOn(
  Habit habit,
  DateTime start,
  DateTime end,
  DateTime today,
) {
  var n = 0;
  for (var d = start; d.isBefore(end) && !d.isAfter(today); d = addDays(d, 1)) {
    if (habit.isDoneOn(d)) {
      n++;
      if (n >= habit.goalDays) return d;
    }
  }
  return null;
}

/// First days of every month from [from]'s month to [to]'s month, newest
/// first.
List<DateTime> monthsBetween(DateTime from, DateTime to) {
  final out = <DateTime>[];
  final first = startOfMonth(from);
  for (var m = startOfMonth(to); !m.isBefore(first); m = addMonths(m, -1)) {
    out.add(m);
  }
  return out;
}
