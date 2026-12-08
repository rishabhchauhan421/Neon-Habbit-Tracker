import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/theme.dart';

import '../helpers.dart';

void main() {
  group('monthly goal covers its whole month', () {
    test('once the goal is met, every day of the month is covered', () {
      // Logged once on 3 November, goal one day a month.
      final h = tickOn(
        [DateTime(2026, 11, 3)],
        goal: GoalKind.monthly,
        goalDays: 1,
      );
      expect(h.doneDaysInMonth(today), [DateTime(2026, 11, 3)]);
      for (final d in [DateTime(2026, 11, 1), today, DateTime(2026, 11, 30)]) {
        expect(h.isMonthDoneOn(d), isTrue, reason: '$d');
      }
      expect(h.isCoveredByMonthOn(today), isTrue);
      expect(
        h.isCoveredByMonthOn(DateTime(2026, 11, 3)),
        isFalse,
        reason: 'logged that day itself',
      );
      expect(h.isMonthDoneOn(DateTime(2026, 10, 31)), isFalse);
      expect(h.isMonthDoneOn(DateTime(2026, 12, 1)), isFalse);
    });

    test('not before the goal is met', () {
      final h = tickOn(
        [DateTime(2026, 11, 3), DateTime(2026, 11, 9)],
        goal: GoalKind.monthly,
        goalDays: 3,
      );
      expect(h.isMonthDoneOn(today), isFalse);
      expect(h.isCoveredByMonthOn(today), isFalse);
      final met = h.withValue(DateTime(2026, 11, 20), 1);
      expect(met.isMonthDoneOn(today), isTrue);
      expect(met.doneDaysInMonth(today), hasLength(3));
    });

    test('daily and weekly habits are never covered', () {
      for (final goal in [GoalKind.daily, GoalKind.weekly]) {
        final h = tickOn([DateTime(2026, 11, 3)], goal: goal, goalDays: 1);
        expect(h.isMonthDoneOn(today), isFalse, reason: '$goal');
        expect(h.isCoveredByMonthOn(today), isFalse, reason: '$goal');
      }
    });

    test('a count habit counts days that hit the target', () {
      final h = Habit(
        id: 'm',
        name: 'Swim',
        createdAt: ago(30),
        type: HabitType.measurable,
        target: 2,
        goal: GoalKind.monthly,
        monthlyDays: 1,
        log: {dayKey(ago(2)): 1},
      );
      expect(h.isMonthDoneOn(today), isFalse, reason: 'short of target');
      expect(h.withValue(ago(2), 2).isMonthDoneOn(today), isTrue);
    });
  });

  group('isDoneOn / progressOn', () {
    test('tick', () {
      final h = tickHabit(daysAgo: [0]);
      expect(h.isDoneOn(today), isTrue);
      expect(h.progressOn(today), 1);
      expect(h.isDoneOn(ago(1)), isFalse);
      expect(h.progressOn(ago(1)), 0);
    });

    test('measurable with target', () {
      final h = measurableHabit(values: {0: 2.5, 1: 5, 2: 9});
      expect(h.isDoneOn(today), isFalse);
      expect(h.progressOn(today), closeTo(0.5, 1e-9));
      expect(h.isDoneOn(ago(1)), isTrue);
      expect(h.progressOn(ago(2)), 1, reason: 'clamped');
    });

    test('measurable without a target or with a zero target', () {
      for (final t in [null, 0.0]) {
        final h = measurableHabit(target: t, values: {0: 0.1});
        expect(h.isDoneOn(today), isTrue);
        expect(h.progressOn(today), 1);
        expect(h.isDoneOn(ago(1)), isFalse);
      }
    });

    test('valueOn defaults to zero', () {
      expect(measurableHabit().valueOn(today), 0);
    });
  });

  group('goal helpers', () {
    test('goalDays follows the goal kind', () {
      var h = tickHabit(weeklyDays: 4, monthlyDays: 12);
      expect(h.isPeriodic, isFalse);
      h = h.copyWith(goal: GoalKind.weekly);
      expect(h.isWeekly, isTrue);
      expect(h.isPeriodic, isTrue);
      expect(h.goalDays, 4);
      h = h.copyWith(goal: GoalKind.monthly);
      expect(h.isMonthly, isTrue);
      expect(h.goalDays, 12);
    });

    test('colour and icon wrap around safely', () {
      final h = tickHabit().copyWith(
        colorIndex: Neon.palette.length + 1,
        iconIndex: habitIcons.length + 2,
      );
      expect(h.color, Neon.palette[1]);
      expect(h.icon, habitIcons[2].icon);
    });
  });

  group('icon set', () {
    test('the original twelve keep their positions', () {
      // Saved habits store the position, so these must never move.
      expect(habitIcons.take(12).map((i) => i.label), [
        'Run',
        'Gym',
        'Read',
        'Water',
        'Music',
        'Sleep',
        'Heart',
        'Energy',
        'Focus',
        'Fire',
        'Quit',
        'Money',
      ]);
    });

    test('labels are unique and icons are not repeated', () {
      final labels = habitIcons.map((i) => i.label).toList();
      expect(labels.toSet(), hasLength(labels.length));
      final glyphs = habitIcons.map((i) => i.icon).toList();
      expect(glyphs.toSet(), hasLength(glyphs.length));
    });

    test('every icon sits in a known tab', () {
      for (final i in habitIcons) {
        expect(habitIconGroups, contains(i.group), reason: i.label);
      }
      expect(habitIconGroups.toSet(), hasLength(habitIconGroups.length));
    });

    test('every tab has at least five icons', () {
      for (final g in habitIconGroups) {
        expect(habitIconsIn(g).length, greaterThanOrEqualTo(5), reason: g);
      }
      expect(habitIcons.length, greaterThanOrEqualTo(100));
    });

    test('habitIconsIn returns positions in list order', () {
      final travel = habitIconsIn('Travel');
      expect(travel, orderedEquals([...travel]..sort()));
      expect(travel.map((i) => habitIcons[i].label), contains('Travel'));
      expect(habitIconsIn('Fitness').take(2), [0, 1]);
      expect(habitIconsIn('Nope'), isEmpty);
      final all = [for (final g in habitIconGroups) ...habitIconsIn(g)];
      expect(all.toSet(), hasLength(habitIcons.length));
    });
  });

  group('immutable updates', () {
    test('withValue sets, replaces and clears a day', () {
      final h = measurableHabit();
      final a = h.withValue(today, 3);
      expect(h.valueOn(today), 0, reason: 'original untouched');
      expect(a.valueOn(today), 3);
      expect(a.withValue(today, 4.5).valueOn(today), 4.5);
      expect(a.withValue(today, 0).log.containsKey(dayKey(today)), isFalse);
      expect(a.withValue(today, -1).log.containsKey(dayKey(today)), isFalse);
    });

    test('withValue notes: trimmed, cleared when blank, kept when null', () {
      final h = measurableHabit().withValue(today, 2, note: '  windy  ');
      expect(h.notes[dayKey(today)], 'windy');
      expect(h.withValue(today, 3).notes[dayKey(today)], 'windy');
      expect(h.withValue(today, 3, note: '   ').notes, isEmpty);
    });

    test('collections cannot be changed in place', () {
      final h = tickHabit(daysAgo: [0]);
      expect(() => h.log['x'] = 1, throwsUnsupportedError);
      expect(() => h.notes['x'] = 'y', throwsUnsupportedError);
      expect(() => h.reminderDays[0] = false, throwsUnsupportedError);
    });

    test('copyWith keeps the id and can clear the target', () {
      final h = measurableHabit(target: 5);
      final c = h.copyWith(name: 'Jog', target: null);
      expect(c.id, h.id);
      expect(c.name, 'Jog');
      expect(c.target, isNull);
      expect(h.copyWith(name: 'Jog').target, 5);
    });

    test('value equality', () {
      expect(tickHabit(daysAgo: [1]), tickHabit(daysAgo: [1]));
      expect(tickHabit(daysAgo: [1]), isNot(tickHabit(daysAgo: [2])));
    });
  });

  group('json', () {
    test('round trip keeps every field', () {
      final h = Habit(
        id: 'x',
        name: 'Read',
        createdAt: DateTime(2026, 9, 1),
        iconIndex: 2,
        colorIndex: 3,
        type: HabitType.measurable,
        direction: HabitDirection.quit,
        unit: 'pages',
        target: 20,
        step: 5,
        goal: GoalKind.monthly,
        weeklyDays: 4,
        monthlyDays: 15,
        category: 'Study',
        reminder: true,
        reminderMinutes: 21 * 60 + 30,
        reminderDays: [true, false, true, false, true, false, true],
        archived: true,
        log: {'2026-11-01': 25, '2026-11-02': 10},
        notes: {'2026-11-01': 'Great chapter'},
      );
      final back = Habit.fromJson(
        jsonDecode(jsonEncode(h.toJson())) as Map<String, dynamic>,
      );
      expect(back.toJson(), h.toJson());
      expect(back.goal, GoalKind.monthly);
      expect(back.monthlyDays, 15);
      expect(back.log['2026-11-01'], 25);
      expect(back.notes['2026-11-01'], 'Great chapter');
    });

    test('old saves without the newer fields load with defaults', () {
      final back = Habit.fromJson({
        'id': 'old',
        'name': 'Old habit',
        'createdAt': '2026-01-01',
        'log': {'2026-01-02': 1},
      });
      expect(back.type, HabitType.tick);
      expect(back.direction, HabitDirection.build);
      expect(back.goal, GoalKind.daily);
      expect(back.weeklyDays, 3);
      expect(back.monthlyDays, 10);
      expect(back.reminderDays, List.filled(7, true));
      expect(back.target, isNull);
      expect(back.isDoneOn(parseDayKey('2026-01-02')), isTrue);
    });

    test('integer values in the log are read as doubles', () {
      final back = Habit.fromJson({
        'id': 'i',
        'name': 'Int',
        'createdAt': '2026-01-01',
        'target': 5,
        'log': {'2026-01-02': 5},
      });
      expect(back.target, 5.0);
      expect(back.log['2026-01-02'], 5.0);
    });
  });

  test('unit steps cover every offered unit', () {
    for (final s in unitSteps.values) {
      expect(s, greaterThan(0));
    }
    expect(maxWeeklyDays, 6);
    expect(maxMonthlyDays, 28);
  });
}
