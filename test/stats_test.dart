import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/logic/stats.dart';
import 'package:neon_habit_tracker/models/habit.dart';

void main() {
  // Saturday 28 November 2026.
  final today = DateTime(2026, 11, 28);

  Habit tick(List<int> daysAgo, {int createdAgo = 30}) {
    final h = Habit(
      id: 't',
      name: 'Tick',
      createdAt: addDays(today, -createdAgo),
    );
    for (final n in daysAgo) {
      h.log[dayKey(addDays(today, -n))] = 1;
    }
    return h;
  }

  test('streak counts back from yesterday when today is not done yet', () {
    final s = HabitStats(tick([1, 2, 3, 5]), today);
    expect(s.currentStreak, 3);
    expect(s.currentStreakStart, addDays(today, -3));
  });

  test('streak includes today when done', () {
    expect(HabitStats(tick([0, 1, 2]), today).currentStreak, 3);
  });

  test('missing yesterday breaks the streak', () {
    expect(HabitStats(tick([2, 3, 4]), today).currentStreak, 0);
  });

  test('best streak and runs', () {
    final s = HabitStats(tick([1, 2, 10, 11, 12, 13, 20]), today);
    expect(s.bestStreak, 4);
    expect(s.runs.map((r) => r.length).toList(), [1, 4, 2]);
  });

  test('measurable habits need the target', () {
    final h = Habit(
      id: 'm',
      name: 'Run',
      type: HabitType.measurable,
      unit: 'km',
      target: 5,
      createdAt: addDays(today, -5),
    );
    h.log[dayKey(addDays(today, -1))] = 5;
    h.log[dayKey(addDays(today, -2))] = 3;
    expect(h.isDoneOn(addDays(today, -1)), isTrue);
    expect(h.isDoneOn(addDays(today, -2)), isFalse);
    expect(h.progressOn(addDays(today, -2)), closeTo(0.6, 1e-9));
    expect(HabitStats(h, today).currentStreak, 1);
  });

  test('weekly goal streak counts weeks', () {
    final h = Habit(
      id: 'w',
      name: 'Gym',
      goal: GoalKind.weekly,
      weeklyDays: 2,
      createdAt: addDays(today, -40),
    );
    // Week of 16 Nov and week of 9 Nov hit twice; week of 23 Nov only once.
    for (final d in [
      DateTime(2026, 11, 10),
      DateTime(2026, 11, 12),
      DateTime(2026, 11, 17),
      DateTime(2026, 11, 19),
      DateTime(2026, 11, 24),
    ]) {
      h.log[dayKey(d)] = 1;
    }
    final s = HabitStats(h, today);
    expect(s.currentStreak, 2);
    expect(s.streakUnit, 'week');
  });

  test('week starts follow the setting', () {
    expect(startOfWeek(today), DateTime(2026, 11, 23));
    expect(startOfWeek(today, monday: false), DateTime(2026, 11, 22));
    expect(
      startOfWeek(DateTime(2026, 11, 22), monday: false),
      DateTime(2026, 11, 22),
    );
  });

  test('json round trip keeps the log', () {
    final h = tick([0, 1]);
    final back = Habit.fromJson(h.toJson());
    expect(back.log, h.log);
    expect(back.createdAt, h.createdAt);
  });

  test('fmtNum trims zeros', () {
    expect(fmtNum(3.5), '3.5');
    expect(fmtNum(20), '20');
    expect(fmtNum(0.25), '0.25');
  });
}
