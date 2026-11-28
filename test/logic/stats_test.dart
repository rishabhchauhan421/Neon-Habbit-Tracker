import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/logic/stats.dart';
import 'package:neon_habit_tracker/models/habit.dart';

import '../helpers.dart';

void main() {
  group('daily streaks', () {
    test('counts back from yesterday when today is not done yet', () {
      final s = HabitStats(tickHabit(daysAgo: [1, 2, 3, 5]), today);
      expect(s.currentStreak, 3);
      expect(s.currentStreakStart, ago(3));
      expect(s.streakUnit, 'day');
    });

    test('includes today when done', () {
      expect(HabitStats(tickHabit(daysAgo: [0, 1, 2]), today).currentStreak, 3);
    });

    test('a missed yesterday breaks it', () {
      final s = HabitStats(tickHabit(daysAgo: [2, 3, 4]), today);
      expect(s.currentStreak, 0);
      expect(s.currentStreakStart, isNull);
    });

    test('no history', () {
      final s = HabitStats(tickHabit(), today);
      expect(s.currentStreak, 0);
      expect(s.bestStreak, 0);
      expect(s.runs, isEmpty);
      expect(s.totalDone, 0);
      expect(s.completionRate, 0);
    });

    test('runs and best streak', () {
      final s = HabitStats(
        tickHabit(daysAgo: [1, 2, 10, 11, 12, 13, 20]),
        today,
      );
      expect(s.runs.map((r) => r.length).toList(), [1, 4, 2]);
      expect(s.runs[1].start, ago(13));
      expect(s.runs[1].end, ago(10));
      expect(s.bestStreak, 4);
    });

    test('quit habits count clean days the same way', () {
      final h = tickHabit(
        daysAgo: [0, 1, 2, 3],
        direction: HabitDirection.quit,
      );
      expect(HabitStats(h, today).currentStreak, 4);
    });

    test('streak crosses a month boundary', () {
      final h = tickOn([
        DateTime(2026, 10, 30),
        DateTime(2026, 10, 31),
        DateTime(2026, 11, 1),
        DateTime(2026, 11, 2),
      ]);
      expect(HabitStats(h, DateTime(2026, 11, 2)).currentStreak, 4);
    });

    test('logs before the creation date still count', () {
      final h = tickHabit(daysAgo: [40, 41], createdAgo: 5);
      final s = HabitStats(h, today);
      expect(s.firstDay, ago(41));
      expect(s.bestStreak, 2);
    });

    test('future logs are ignored for totals and streaks', () {
      final h = tickHabit(daysAgo: [1]).withValue(addDays(today, 2), 1);
      final s = HabitStats(h, today);
      expect(s.totalDone, 1);
      expect(s.currentStreak, 1);
    });
  });

  group('measurable habits', () {
    test('need the target to count', () {
      final h = measurableHabit(values: {1: 5, 2: 3, 3: 7});
      final s = HabitStats(h, today);
      expect(s.currentStreak, 1);
      expect(s.totalDone, 2);
    });

    test('without a target any value counts', () {
      final h = measurableHabit(target: null, values: {0: 0.5, 1: 1});
      expect(HabitStats(h, today).currentStreak, 2);
    });
  });

  group('weekly goals', () {
    // Weeks start Monday: 9, 16 and 23 Nov 2026.
    Habit gym(List<DateTime> days) => tickOn(
      days,
      goal: GoalKind.weekly,
      goalDays: 2,
      created: DateTime(2026, 11, 2),
    );

    test('streak counts met weeks; the current week never breaks it', () {
      final s = HabitStats(
        gym([
          DateTime(2026, 11, 10),
          DateTime(2026, 11, 12),
          DateTime(2026, 11, 17),
          DateTime(2026, 11, 19),
          DateTime(2026, 11, 24),
        ]),
        today,
      );
      expect(s.streakUnit, 'week');
      expect(s.currentStreak, 2);
      expect(s.doneInWeek(DateTime(2026, 11, 23)), 1);
      expect(s.weekMet(DateTime(2026, 11, 16)), isTrue);
      expect(s.periodProgress(today), (done: 1, goal: 2));
    });

    test('the current week counts once met', () {
      final s = HabitStats(
        gym([
          DateTime(2026, 11, 17),
          DateTime(2026, 11, 19),
          DateTime(2026, 11, 24),
          DateTime(2026, 11, 25),
        ]),
        today,
      );
      expect(s.currentStreak, 2);
      expect(s.runs.single.end, today);
    });

    test('a missed week breaks it', () {
      final s = HabitStats(
        gym([
          DateTime(2026, 11, 3),
          DateTime(2026, 11, 4),
          DateTime(2026, 11, 24),
        ]),
        today,
      );
      expect(s.currentStreak, 0);
      expect(s.bestStreak, 1);
    });

    test('completion caps each week at the goal', () {
      // 4 weeks (2, 9, 16, 23 Nov), goal 2: 2 + 2 + 0 + 1 of 8.
      final s = HabitStats(
        gym([
          DateTime(2026, 11, 2),
          DateTime(2026, 11, 3),
          DateTime(2026, 11, 4),
          DateTime(2026, 11, 9),
          DateTime(2026, 11, 10),
          DateTime(2026, 11, 24),
        ]),
        today,
      );
      expect(s.completionRate, closeTo(5 / 8, 1e-9));
    });

    test('Sunday week start shifts the periods', () {
      final h = gym([DateTime(2026, 11, 21), DateTime(2026, 11, 22)]);
      // Monday weeks: 21 Nov (Sat) and 22 Nov (Sun) are in the same week.
      expect(HabitStats(h, today).bestStreak, 1);
      // Sunday weeks: they fall in different weeks, neither reaches 2.
      expect(HabitStats(h, today, weekStartsMonday: false).bestStreak, 0);
    });
  });

  group('monthly goals', () {
    Habit monthly(List<DateTime> days, {int goal = 3}) => tickOn(
      days,
      goal: GoalKind.monthly,
      goalDays: goal,
      created: DateTime(2026, 7, 1),
    );

    test('periods are calendar months', () {
      final s = HabitStats(monthly([]), today);
      expect(s.streakUnit, 'month');
      expect(s.periodStart(today), DateTime(2026, 11, 1));
      expect(s.periodEnd(DateTime(2026, 11, 1)), DateTime(2026, 11, 30));
      expect(s.periodEnd(DateTime(2026, 2, 1)), DateTime(2026, 2, 28));
      expect(s.nextPeriod(DateTime(2026, 12, 1)), DateTime(2027, 1, 1));
      expect(s.previousPeriod(DateTime(2026, 1, 1)), DateTime(2025, 12, 1));
    });

    test('streak counts met months; the current month never breaks it', () {
      final s = HabitStats(
        monthly([
          DateTime(2026, 9, 1),
          DateTime(2026, 9, 10),
          DateTime(2026, 9, 20),
          DateTime(2026, 10, 2),
          DateTime(2026, 10, 3),
          DateTime(2026, 10, 31),
          DateTime(2026, 11, 5),
        ]),
        today,
      );
      expect(s.currentStreak, 2);
      expect(s.periodProgress(today), (done: 1, goal: 3));
      expect(s.currentStreakStart, DateTime(2026, 9, 1));
    });

    test('the current month counts once met', () {
      final s = HabitStats(
        monthly([
          DateTime(2026, 11, 1),
          DateTime(2026, 11, 2),
          DateTime(2026, 11, 3),
        ]),
        today,
      );
      expect(s.currentStreak, 1);
      expect(s.runs.single.end, today);
    });

    test('a missed month breaks it', () {
      final s = HabitStats(
        monthly([
          DateTime(2026, 8, 1),
          DateTime(2026, 8, 2),
          DateTime(2026, 8, 3),
          DateTime(2026, 10, 1),
          DateTime(2026, 10, 2),
          DateTime(2026, 10, 3),
        ]),
        today,
      );
      expect(s.currentStreak, 1);
      expect(s.runs.map((r) => r.length).toList(), [1, 1]);
      expect(s.bestStreak, 1);
    });

    test('streak crosses the new year', () {
      final h = monthly([
        DateTime(2026, 12, 1),
        DateTime(2026, 12, 2),
        DateTime(2026, 12, 3),
        DateTime(2027, 1, 4),
        DateTime(2027, 1, 5),
        DateTime(2027, 1, 6),
      ]);
      expect(HabitStats(h, DateTime(2027, 1, 10)).currentStreak, 2);
    });

    test('doneInMonth and doneThisMonth stop at today', () {
      final h = monthly([
        DateTime(2026, 11, 3),
        DateTime(2026, 11, 27),
        DateTime(2026, 11, 29),
      ]);
      final s = HabitStats(h, today);
      expect(s.doneInMonth(DateTime(2026, 11, 15)), 2);
      expect(s.doneThisMonth, 2);
    });

    test('completion caps each month at the goal', () {
      // Jul..Nov = 5 months, goal 2: Jul 2, Aug 1, Sep 0, Oct 2 (of 4 done), Nov 0 -> 5 of 10.
      final h = monthly([
        DateTime(2026, 7, 1),
        DateTime(2026, 7, 2),
        DateTime(2026, 8, 9),
        DateTime(2026, 10, 1),
        DateTime(2026, 10, 2),
        DateTime(2026, 10, 3),
        DateTime(2026, 10, 4),
      ], goal: 2);
      expect(HabitStats(h, today).completionRate, closeTo(0.5, 1e-9));
    });

    test('weekly-only helpers ignore monthly settings', () {
      final h = monthly([
        DateTime(2026, 11, 23),
        DateTime(2026, 11, 24),
        DateTime(2026, 11, 25),
      ]);
      final s = HabitStats(h, today);
      expect(s.doneInWeek(DateTime(2026, 11, 23)), 3);
    });
  });

  group('rates and trends', () {
    test('daily completion rate', () {
      // Created 9 days ago: 10 days including today, 4 done.
      final s = HabitStats(
        tickHabit(daysAgo: [0, 2, 4, 6], createdAgo: 9),
        today,
      );
      expect(s.completionRate, closeTo(0.4, 1e-9));
    });

    test('weekday rates line up with the week start', () {
      // Done on every Saturday for 3 weeks, created on a Monday.
      final h = tickOn([
        DateTime(2026, 11, 14),
        DateTime(2026, 11, 21),
        DateTime(2026, 11, 28),
      ], created: DateTime(2026, 11, 9));
      final monday = HabitStats(h, today).weekdayRates;
      expect(monday[5], 1.0);
      expect(monday.where((r) => r > 0).length, 1);
      final sunday = HabitStats(h, today, weekStartsMonday: false).weekdayRates;
      expect(sunday[6], 1.0);
    });

    test('trend is a rolling 7-day rate, oldest first', () {
      final s = HabitStats(
        tickHabit(daysAgo: [0, 1, 2, 3, 4, 5, 6], createdAgo: 30),
        today,
      );
      final t = s.trend(14);
      expect(t, hasLength(14));
      expect(t.last, 1.0);
      expect(t.first, 0.0);
      expect(t[7], closeTo(1 / 7, 1e-9));
    });

    test('trend only counts days since the habit started', () {
      final s = HabitStats(tickHabit(daysAgo: [0], createdAgo: 0), today);
      expect(s.trend(7).last, 1.0);
    });
  });

  test('plural', () {
    expect(plural(1, 'day'), '1 day');
    expect(plural(0, 'week'), '0 weeks');
    expect(plural(3, 'month'), '3 months');
  });
}
