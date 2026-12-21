import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/reminders/reminder_plan.dart';

import '../helpers.dart';

/// 9 AM on Saturday 28 November 2026.
final now = DateTime(2026, 11, 28, 9);

Habit remind(
  String id, {
  int at = 7 * 60,
  List<bool>? days,
  bool reminder = true,
  bool archived = false,
  bool doneToday = false,
  HabitType type = HabitType.tick,
  HabitDirection direction = HabitDirection.build,
  double? target,
  String unit = '',
  GoalKind goal = GoalKind.daily,
  int monthlyDays = 10,
  List<int> doneDaysAgo = const [],
}) => Habit(
  id: id,
  name: 'Habit $id',
  createdAt: ago(10),
  reminder: reminder,
  reminderMinutes: at,
  reminderDays: days,
  archived: archived,
  type: type,
  direction: direction,
  target: target,
  unit: unit,
  goal: goal,
  monthlyDays: monthlyDays,
  log: {
    for (final n in doneDaysAgo) dayKey(ago(n)): 1,
    if (doneToday) dayKey(today): target ?? 1,
  },
);

const weekdaysOnly = [true, true, true, true, true, false, false];

void main() {
  group('planReminders', () {
    test('a habit on every day gets one daily slot', () {
      final slots = planReminders(
        [remind('a', at: 20 * 60 + 15)],
        now: now,
        l10n: en,
      );
      expect(slots, hasLength(1));
      final s = slots.single;
      expect(s.daily, isTrue);
      expect(s.weekday, isNull);
      expect((s.hour, s.minute), (20, 15));
      expect(s.first, DateTime(2026, 11, 28, 20, 15));
      expect(s.title, 'Habit a');
      expect(s.habitId, 'a');
    });

    test('a time already gone today starts tomorrow', () {
      final s = planReminders(
        [remind('a', at: 7 * 60)],
        now: now,
        l10n: en,
      ).single;
      expect(s.first, DateTime(2026, 11, 29, 7));
    });

    test('late: due within the last hour and not done', () {
      bool late(Habit h) => planReminders([h], now: now, l10n: en).single.late;
      expect(late(remind('a', at: 8 * 60 + 1)), isTrue);
      expect(late(remind('a', at: 9 * 60)), isTrue);
      expect(late(remind('a', at: 8 * 60)), isFalse);
      expect(late(remind('a', at: 9 * 60 + 1)), isFalse);
      expect(late(remind('a', at: 8 * 60 + 30, doneToday: true)), isFalse);
    });

    test('late: only the slot for today', () {
      final slots = planReminders(
        [
          remind(
            'a',
            at: 8 * 60 + 30,
            days: [true, false, false, false, false, true, false],
          ),
        ],
        now: now,
        l10n: en,
      );
      expect(
        {for (final s in slots) s.weekday: s.late},
        {DateTime.monday: false, DateTime.saturday: true},
      );
    });

    test('exactly now counts as gone', () {
      final s = planReminders(
        [remind('a', at: 9 * 60)],
        now: now,
        l10n: en,
      ).single;
      expect(s.first, DateTime(2026, 11, 29, 9));
    });

    test('done today skips today but keeps the reminder', () {
      final s = planReminders(
        [remind('a', at: 21 * 60, doneToday: true)],
        now: now,
        l10n: en,
      ).single;
      expect(s.daily, isTrue);
      expect(s.first, DateTime(2026, 11, 29, 21));
    });

    test('chosen days get one weekly slot each', () {
      final slots = planReminders(
        [remind('a', at: 18 * 60, days: weekdaysOnly)],
        now: now,
        l10n: en,
      );
      expect(slots.map((s) => s.weekday), [1, 2, 3, 4, 5]);
      // Saturday today, so Monday 30 November is first.
      expect(slots.first.first, DateTime(2026, 11, 30, 18));
      expect(slots.last.first, DateTime(2026, 12, 4, 18));
      for (final s in slots) {
        expect(s.first.weekday, s.weekday);
        expect(s.daily, isFalse);
      }
    });

    test('a weekly slot for today, done today, starts next week', () {
      final days = [false, false, false, false, false, true, true];
      final slots = planReminders(
        [remind('a', at: 20 * 60, days: days, doneToday: true)],
        now: now,
        l10n: en,
      );
      final sat = slots.firstWhere((s) => s.weekday == DateTime.saturday);
      final sun = slots.firstWhere((s) => s.weekday == DateTime.sunday);
      expect(sat.first, DateTime(2026, 12, 5, 20));
      expect(sun.first, DateTime(2026, 11, 29, 20));
    });

    test('a weekly slot for today still ahead fires today', () {
      final days = [false, false, false, false, false, true, false];
      final s = planReminders(
        [remind('a', at: 20 * 60, days: days)],
        now: now,
        l10n: en,
      ).single;
      expect(s.first, DateTime(2026, 11, 28, 20));
    });

    test('skips habits with the reminder off, archived, or no days', () {
      final slots = planReminders(
        [
          remind('off', reminder: false),
          remind('archived', archived: true),
          remind('none', days: List.filled(7, false)),
        ],
        now: now,
        l10n: en,
      );
      expect(slots, isEmpty);
    });

    test('the Reminders setting off schedules nothing', () {
      expect(
        planReminders([remind('a')], now: now, l10n: en, enabled: false),
        isEmpty,
      );
    });

    test('soonest first, cut to the limit', () {
      final slots = planReminders(
        [
          remind('late', at: 22 * 60),
          remind('early', at: 10 * 60),
          remind('week', at: 12 * 60, days: weekdaysOnly),
        ],
        now: now,
        l10n: en,
        limit: 3,
      );
      expect(slots.map((s) => s.habitId), ['early', 'late', 'week']);
      expect(slots.last.weekday, DateTime.monday);
    });

    test('no limit keeps every slot', () {
      final habits = [
        for (var i = 0; i < 20; i++) remind('$i', days: weekdaysOnly),
      ];
      expect(planReminders(habits, now: now, l10n: en), hasLength(100));
      expect(
        planReminders(habits, now: now, l10n: en, limit: 64),
        hasLength(64),
      );
    });

    test('ids are stable, positive, distinct, and leave room for weekdays', () {
      final habits = [
        for (var i = 0; i < 50; i++) remind('habit-$i', days: weekdaysOnly),
        remind('daily'),
      ];
      final a = planReminders(habits, now: now, l10n: en);
      final b = planReminders(habits.reversed.toList(), now: now, l10n: en);
      final ids = a.map((s) => s.id).toSet();
      expect(ids, hasLength(a.length));
      expect(ids, b.map((s) => s.id).toSet());
      for (final s in a) {
        expect(s.id, greaterThan(0));
        expect(s.id, lessThanOrEqualTo(0x7fffffff));
        expect(s.id % 8, s.weekday ?? 0);
      }
    });

    test('the same id across runs for the same habit', () {
      final one = planReminders([remind('abc')], now: now, l10n: en).single.id;
      final two = planReminders(
        [remind('abc', at: 22 * 60)],
        now: now.add(const Duration(days: 3)),
        l10n: en,
      ).single.id;
      expect(one, two);
    });

    test('slots compare by value', () {
      final a = planReminders([remind('a')], now: now, l10n: en).single;
      final b = planReminders([remind('a')], now: now, l10n: en).single;
      expect(a, b);
      expect(a.toString(), contains('daily 07:00'));
      final w = planReminders(
        [remind('a', at: 6 * 60 + 5, days: weekdaysOnly)],
        now: now,
        l10n: en,
      ).first;
      expect(w.toString(), contains('1 06:05'));
    });

    test('a monthly goal met this month waits for next month', () {
      final daily = planReminders(
        [
          remind(
            'm',
            at: 20 * 60,
            goal: GoalKind.monthly,
            monthlyDays: 2,
            doneDaysAgo: [1, 3],
          ),
        ],
        now: now,
        l10n: en,
      ).single;
      expect(daily.daily, isTrue);
      expect(daily.first, DateTime(2026, 12, 1, 20));

      final weekly = planReminders(
        [
          remind(
            'm',
            at: 20 * 60,
            days: weekdaysOnly,
            goal: GoalKind.monthly,
            monthlyDays: 2,
            doneDaysAgo: [1, 3],
          ),
        ],
        now: now,
        l10n: en,
      );
      final byDay = {for (final s in weekly) s.weekday: s.first};
      // Monday 30 Nov is still this month, so Mondays start 7 Dec.
      expect(byDay[DateTime.monday], DateTime(2026, 12, 7, 20));
      expect(byDay[DateTime.tuesday], DateTime(2026, 12, 1, 20));
      expect(byDay[DateTime.friday], DateTime(2026, 12, 4, 20));
    });

    test('a monthly goal not yet met keeps nudging this month', () {
      final s = planReminders(
        [
          remind(
            'm',
            at: 20 * 60,
            goal: GoalKind.monthly,
            monthlyDays: 3,
            doneDaysAgo: [1, 3],
          ),
        ],
        now: now,
        l10n: en,
      ).single;
      expect(s.first, DateTime(2026, 11, 28, 20));
    });
  });

  group('reminderBody', () {
    test('tick habit', () {
      expect(reminderBody(remind('a'), en), contains('Keep your streak going'));
    });

    test('measurable with a target names the amount', () {
      final h = remind('a', type: HabitType.measurable, target: 5, unit: 'km');
      expect(reminderBody(h, en), 'Time for 5 km. Tap to log it.');
      final half = remind(
        'b',
        type: HabitType.measurable,
        target: 2.5,
        unit: 'hr',
      );
      expect(reminderBody(half, en), 'Time for 2.5 hr. Tap to log it.');
      final noUnit = remind('c', type: HabitType.measurable, target: 3);
      expect(reminderBody(noUnit, en), 'Time for 3. Tap to log it.');
    });

    test('measurable without a target is a plain check-in', () {
      final h = remind('a', type: HabitType.measurable);
      expect(reminderBody(h, en), contains('check in'));
    });

    test('quit habit', () {
      final h = remind('a', direction: HabitDirection.quit);
      expect(reminderBody(h, en), 'Stay on track. Check in for today.');
    });
  });
}
