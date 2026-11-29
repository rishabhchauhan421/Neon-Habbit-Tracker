import 'dart:math' as math;

import '../models/habit.dart';
import 'dates.dart';

class StreakRun {
  const StreakRun(this.start, this.end, this.length);
  final DateTime start;
  final DateTime end;

  /// In days for daily habits, weeks for weekly goals, months for monthly.
  final int length;
}

/// Streaks, completion and trends for one habit, as of [today].
///
/// Daily habits count streaks in days. Weekly and monthly goals ("N days a
/// week / month") count streaks in periods: a period counts once it has
/// [Habit.goalDays] done days, and the current period never breaks a streak.
class HabitStats {
  HabitStats(this.habit, DateTime today, {this.weekStartsMonday = true})
    : today = dateOnly(today);

  final Habit habit;
  final DateTime today;
  final bool weekStartsMonday;

  DateTime _week(DateTime d) => startOfWeek(d, monday: weekStartsMonday);

  /// The earliest day the habit existed or has a log entry.
  DateTime get firstDay {
    var f = dateOnly(habit.createdAt);
    for (final k in habit.log.keys) {
      final d = parseDayKey(k);
      if (d.isBefore(f)) f = d;
    }
    return f.isAfter(today) ? today : f;
  }

  /// "day", "week" or "month": what a streak counts.
  String get streakUnit => switch (habit.goal) {
    GoalKind.daily => 'day',
    GoalKind.weekly => 'week',
    GoalKind.monthly => 'month',
  };

  // ---- Periods (weekly and monthly goals) -------------------------------

  /// First day of the period holding [d].
  DateTime periodStart(DateTime d) =>
      habit.isMonthly ? startOfMonth(d) : _week(d);

  DateTime nextPeriod(DateTime start) =>
      habit.isMonthly ? addMonths(start, 1) : addDays(start, 7);

  DateTime previousPeriod(DateTime start) =>
      habit.isMonthly ? addMonths(start, -1) : addDays(start, -7);

  /// Last day of the period that starts at [start].
  DateTime periodEnd(DateTime start) => addDays(nextPeriod(start), -1);

  /// Done days in the period starting at [start], up to today.
  int doneInPeriod(DateTime start) {
    var n = 0;
    final end = nextPeriod(start);
    for (
      var d = start;
      d.isBefore(end) && !d.isAfter(today);
      d = addDays(d, 1)
    ) {
      if (habit.isDoneOn(d)) n++;
    }
    return n;
  }

  bool periodMet(DateTime start) => doneInPeriod(start) >= habit.goalDays;

  /// Done days in the 7 days starting at [weekStart], up to today.
  int doneInWeek(DateTime weekStart) {
    var n = 0;
    for (var i = 0; i < 7; i++) {
      final d = addDays(weekStart, i);
      if (d.isAfter(today)) break;
      if (habit.isDoneOn(d)) n++;
    }
    return n;
  }

  /// Done days in the calendar month holding [d], up to today.
  int doneInMonth(DateTime d) {
    var n = 0;
    final start = startOfMonth(d);
    final end = addMonths(start, 1);
    for (
      var x = start;
      x.isBefore(end) && !x.isAfter(today);
      x = addDays(x, 1)
    ) {
      if (habit.isDoneOn(x)) n++;
    }
    return n;
  }

  bool weekMet(DateTime weekStart) => doneInWeek(weekStart) >= habit.weeklyDays;

  /// Progress toward the goal in the period holding [d]: "3 of 10".
  ({int done, int goal}) periodProgress(DateTime d) =>
      (done: doneInPeriod(periodStart(d)), goal: habit.goalDays);

  // ---- Streaks ----------------------------------------------------------

  /// Current streak. Today not being done yet never breaks it; nor does
  /// the current week or month for periodic goals.
  int get currentStreak {
    if (habit.isPeriodic) {
      final first = periodStart(firstDay);
      var p = periodStart(today);
      var n = periodMet(p) ? 1 : 0;
      p = previousPeriod(p);
      while (!p.isBefore(first) && periodMet(p)) {
        n++;
        p = previousPeriod(p);
      }
      return n;
    }
    final first = firstDay;
    var d = today;
    if (!habit.isDoneOn(d)) d = addDays(d, -1);
    var n = 0;
    while (!d.isBefore(first) && habit.isDoneOn(d)) {
      n++;
      d = addDays(d, -1);
    }
    return n;
  }

  /// Every streak, oldest first.
  List<StreakRun> get runs {
    final out = <StreakRun>[];
    DateTime? start;
    DateTime? end;
    var len = 0;
    void close() {
      if (len > 0) out.add(StreakRun(start!, end!, len));
      start = null;
      end = null;
      len = 0;
    }

    if (habit.isPeriodic) {
      final last = periodStart(today);
      for (var p = periodStart(firstDay); !p.isAfter(last); p = nextPeriod(p)) {
        if (periodMet(p)) {
          start ??= p;
          final e = periodEnd(p);
          end = e.isAfter(today) ? today : e;
          len++;
        } else if (p != last) {
          close();
        }
      }
    } else {
      for (var d = firstDay; !d.isAfter(today); d = addDays(d, 1)) {
        if (habit.isDoneOn(d)) {
          start ??= d;
          end = d;
          len++;
        } else if (d != today) {
          close();
        }
      }
    }
    close();
    return out;
  }

  int get bestStreak => runs.fold(0, (m, r) => math.max(m, r.length));

  DateTime? get currentStreakStart {
    if (currentStreak == 0) return null;
    final r = runs;
    return r.isEmpty ? null : r.last.start;
  }

  // ---- Totals -----------------------------------------------------------

  int get totalDone => habit.log.keys.where((k) {
    final d = parseDayKey(k);
    return !d.isAfter(today) && habit.isDoneOn(d);
  }).length;

  int get doneThisMonth => doneInMonth(today);

  /// Share of days (or goal slots for weekly and monthly goals) hit since
  /// the habit started.
  double get completionRate {
    if (habit.isPeriodic) {
      final last = periodStart(today);
      var hit = 0;
      var need = 0;
      for (var p = periodStart(firstDay); !p.isAfter(last); p = nextPeriod(p)) {
        hit += math.min(doneInPeriod(p), habit.goalDays);
        need += habit.goalDays;
      }
      return need == 0 ? 0 : hit / need;
    }
    final days = daysBetween(firstDay, today) + 1;
    var done = 0;
    for (var i = 0; i < days; i++) {
      if (habit.isDoneOn(addDays(firstDay, i))) done++;
    }
    return days <= 0 ? 0 : done / days;
  }

  /// Completion rate for each weekday, in week order.
  List<double> get weekdayRates {
    final done = List<int>.filled(7, 0);
    final seen = List<int>.filled(7, 0);
    for (var d = firstDay; !d.isAfter(today); d = addDays(d, 1)) {
      final i = weekdayIndex(d, monday: weekStartsMonday);
      seen[i]++;
      if (habit.isDoneOn(d)) done[i]++;
    }
    return List.generate(7, (i) => seen[i] == 0 ? 0 : done[i] / seen[i]);
  }

  /// Rolling 7-day completion for each of the last [range] days, oldest first.
  List<double> trend(int range) {
    final first = firstDay;
    return List.generate(range, (i) {
      final day = addDays(today, -(range - 1 - i));
      var done = 0;
      var count = 0;
      for (var j = 0; j < 7; j++) {
        final d = addDays(day, -j);
        if (d.isBefore(first)) break;
        count++;
        if (habit.isDoneOn(d)) done++;
      }
      return count == 0 ? 0 : done / count;
    });
  }
}

/// "1 day", "3 weeks".
String plural(int n, String unit) => '$n $unit${n == 1 ? '' : 's'}';
