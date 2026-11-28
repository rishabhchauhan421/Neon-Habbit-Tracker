import 'dart:math' as math;

import '../models/habit.dart';
import 'dates.dart';

class StreakRun {
  const StreakRun(this.start, this.end, this.length);
  final DateTime start;
  final DateTime end;

  /// In days for daily habits, in weeks for weekly goals.
  final int length;
}

/// Streaks, completion and trends for one habit, as of [today].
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

  /// "day" or "week": what a streak counts.
  String get streakUnit => habit.isWeekly ? 'week' : 'day';

  int doneInWeek(DateTime weekStart) {
    var n = 0;
    for (var i = 0; i < 7; i++) {
      final d = addDays(weekStart, i);
      if (d.isAfter(today)) break;
      if (habit.isDoneOn(d)) n++;
    }
    return n;
  }

  bool weekMet(DateTime weekStart) => doneInWeek(weekStart) >= habit.weeklyDays;

  /// Current streak. Today not being done yet never breaks it; nor does
  /// the current week for weekly goals.
  int get currentStreak {
    if (habit.isWeekly) {
      final first = _week(firstDay);
      var ws = _week(today);
      var n = weekMet(ws) ? 1 : 0;
      ws = addDays(ws, -7);
      while (!ws.isBefore(first) && weekMet(ws)) {
        n++;
        ws = addDays(ws, -7);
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

    if (habit.isWeekly) {
      final last = _week(today);
      for (var ws = _week(firstDay); !ws.isAfter(last); ws = addDays(ws, 7)) {
        if (weekMet(ws)) {
          start ??= ws;
          end = addDays(ws, 6).isAfter(today) ? today : addDays(ws, 6);
          len++;
        } else if (ws != last) {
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

  int get totalDone =>
      habit.log.keys.where((k) => habit.isDoneOn(parseDayKey(k))).length;

  int get doneThisMonth => habit.log.keys.where((k) {
    final d = parseDayKey(k);
    return d.year == today.year &&
        d.month == today.month &&
        !d.isAfter(today) &&
        habit.isDoneOn(d);
  }).length;

  /// Share of days (or weekly goal slots) hit since the habit started.
  double get completionRate {
    if (habit.isWeekly) {
      final last = _week(today);
      var hit = 0;
      var need = 0;
      for (var ws = _week(firstDay); !ws.isAfter(last); ws = addDays(ws, 7)) {
        hit += math.min(doneInWeek(ws), habit.weeklyDays);
        need += habit.weeklyDays;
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
