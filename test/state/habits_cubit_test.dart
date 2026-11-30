import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/data/habit_repository.dart';
import 'package:neon_habit_tracker/data/sample_habits.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/state/habits_cubit.dart';

import '../helpers.dart';

void main() {
  late HabitRepository repo;
  setUp(() async => repo = await makeRepo());

  HabitsCubit seeded(List<Habit> habits) {
    repo.saveHabits(habits);
    return HabitsCubit(repo);
  }

  test('starts from saved habits', () async {
    await repo.saveHabits([tickHabit(id: 'a')]);
    final c = HabitsCubit(repo);
    expect(c.state.habits.single.id, 'a');
    await c.close();
  });

  test('starts empty when nothing is saved', () {
    expect(HabitsCubit(repo).state.habits, isEmpty);
  });

  group('editing habits', () {
    blocTest<HabitsCubit, HabitsState>(
      'add appends a habit',
      build: () => HabitsCubit(repo),
      act: (c) => c.add(tickHabit(id: 'a')),
      expect: () => [
        HabitsState([tickHabit(id: 'a')]),
      ],
      verify: (_) => expect(repo.loadHabits().single.id, 'a'),
    );

    blocTest<HabitsCubit, HabitsState>(
      'save replaces the habit with the same id, in place',
      build: () => seeded([tickHabit(id: 'a'), tickHabit(id: 'b')]),
      act: (c) => c.save(tickHabit(id: 'a', name: 'Renamed')),
      verify: (c) {
        expect(c.state.habits.map((h) => h.id), ['a', 'b']);
        expect(c.state.byId('a')!.name, 'Renamed');
      },
    );

    blocTest<HabitsCubit, HabitsState>(
      'saving an identical habit emits nothing',
      build: () => seeded([tickHabit(id: 'a')]),
      act: (c) => c.save(tickHabit(id: 'a')),
      expect: () => const <HabitsState>[],
    );

    blocTest<HabitsCubit, HabitsState>(
      'archive and restore',
      build: () => seeded([tickHabit(id: 'a')]),
      act: (c) => c
        ..archive('a')
        ..archive('a', archived: false),
      verify: (c) => expect(c.state.active.single.id, 'a'),
      expect: () => [
        isA<HabitsState>().having((s) => s.archived.length, 'archived', 1),
        isA<HabitsState>().having((s) => s.active.length, 'active', 1),
      ],
    );

    blocTest<HabitsCubit, HabitsState>(
      'delete removes it and saves',
      build: () => seeded([tickHabit(id: 'a'), tickHabit(id: 'b')]),
      act: (c) => c.delete('a'),
      verify: (c) {
        expect(c.state.habits.single.id, 'b');
        expect(repo.loadHabits().single.id, 'b');
      },
    );

    blocTest<HabitsCubit, HabitsState>(
      'actions on an unknown id do nothing',
      build: () => seeded([tickHabit(id: 'a')]),
      act: (c) => c
        ..toggleTick('nope', today)
        ..archive('nope')
        ..delete('nope'),
      expect: () => const <HabitsState>[],
    );
  });

  group('logging', () {
    blocTest<HabitsCubit, HabitsState>(
      'toggleTick flips done for the day',
      build: () => seeded([tickHabit(id: 'a')]),
      act: (c) => c
        ..toggleTick('a', today)
        ..toggleTick('a', today),
      expect: () => [
        isA<HabitsState>().having((s) => s.doneCount(today), 'done', 1),
        isA<HabitsState>().having((s) => s.doneCount(today), 'done', 0),
      ],
    );

    blocTest<HabitsCubit, HabitsState>(
      'setValue logs a value and a note, and persists them',
      build: () => seeded([measurableHabit(id: 'm')]),
      act: (c) => c.setValue('m', ago(1), 4, note: 'hills'),
      verify: (c) {
        final saved = repo.loadHabits().single;
        expect(saved.valueOn(ago(1)), 4);
        expect(saved.notes[dayKey(ago(1))], 'hills');
      },
    );

    blocTest<HabitsCubit, HabitsState>(
      'increment adds a step and stops at the target',
      build: () => seeded([measurableHabit(id: 'm', target: 1.2, step: 0.5)]),
      act: (c) {
        for (var i = 0; i < 4; i++) {
          c.increment('m', today);
        }
      },
      expect: () => [0.5, 1.0, 1.2]
          .map(
            (v) => isA<HabitsState>().having(
              (s) => s.byId('m')!.valueOn(today),
              'value',
              v,
            ),
          )
          .toList(),
    );

    blocTest<HabitsCubit, HabitsState>(
      'increment never lowers a value already above the target',
      build: () => seeded([
        measurableHabit(id: 'm', values: {0: 8}),
      ]),
      act: (c) => c.increment('m', today),
      expect: () => const <HabitsState>[],
    );

    blocTest<HabitsCubit, HabitsState>(
      'increment without a target keeps adding',
      build: () => seeded([measurableHabit(id: 'm', target: null, step: 0.1)]),
      act: (c) => c
        ..increment('m', today)
        ..increment('m', today)
        ..increment('m', today),
      verify: (c) =>
          expect(c.state.byId('m')!.valueOn(today), closeTo(0.3, 1e-9)),
    );
  });

  group('samples', () {
    blocTest<HabitsCubit, HabitsState>(
      'loadSamples adds them once',
      build: () => HabitsCubit(repo),
      act: (c) => c
        ..loadSamples(today)
        ..loadSamples(today),
      expect: () => [
        isA<HabitsState>().having(
          (s) => s.habits.length,
          'count',
          sampleHabits(today).length,
        ),
      ],
    );

    blocTest<HabitsCubit, HabitsState>(
      'clearAll empties and saves',
      build: () => seeded(sampleHabits(today)),
      act: (c) => c.clearAll(),
      verify: (_) => expect(repo.loadHabits(), isEmpty),
    );
  });

  group('HabitsState queries', () {
    test('active, archived and byId', () {
      final s = HabitsState([
        tickHabit(id: 'a'),
        tickHabit(id: 'b').copyWith(archived: true),
      ]);
      expect(s.active.map((h) => h.id), ['a']);
      expect(s.archived.map((h) => h.id), ['b']);
      expect(s.byId('b'), isNotNull);
      expect(s.byId('z'), isNull);
    });

    test('habits cannot be changed from outside', () {
      expect(
        () => HabitsState(const []).habits.add(tickHabit()),
        throwsUnsupportedError,
      );
    });

    test('categories: distinct, first-seen order, active only', () {
      final s = HabitsState([
        tickHabit(id: '1', category: 'Music'),
        tickHabit(id: '2', category: 'Health'),
        tickHabit(id: '3', category: 'Music'),
        tickHabit(id: '4'),
        tickHabit(id: '5', category: 'Work').copyWith(archived: true),
      ]);
      expect(s.categories, ['Music', 'Health']);
    });

    test('doneCount skips archived habits', () {
      final s = HabitsState([
        tickHabit(id: 'a', daysAgo: [0]),
        tickHabit(id: 'b', daysAgo: [0, 1]),
        tickHabit(id: 'c', daysAgo: [0]).copyWith(archived: true),
      ]);
      expect(s.doneCount(today), 2);
      expect(s.doneCount(ago(1)), 1);
    });

    test('monthly goals sit outside the daily tracker', () {
      final s = HabitsState([
        tickHabit(id: 'd', daysAgo: [0]),
        tickHabit(id: 'w', goal: GoalKind.weekly, daysAgo: [0]),
        tickHabit(id: 'm', goal: GoalKind.monthly, daysAgo: [0, 1]),
        tickHabit(id: 'old', goal: GoalKind.monthly).copyWith(archived: true),
      ]);
      expect(s.daily.map((h) => h.id), ['d', 'w']);
      expect(s.monthly.map((h) => h.id), ['m']);
      expect(s.doneCount(today), 2);
      expect(s.doneCount(ago(1)), 0);
    });

    test('longestActiveStreak picks the longest daily streak', () {
      final s = HabitsState([
        tickHabit(id: 'short', daysAgo: [1]),
        tickHabit(id: 'long', daysAgo: [1, 2, 3]),
      ]);
      final r = s.longestActiveStreak(today);
      expect(r.habit!.id, 'long');
      expect(r.days, 3);
    });

    test('longestActiveStreak ignores weekly, monthly and archived', () {
      final s = HabitsState([
        tickHabit(
          id: 'w',
          goal: GoalKind.weekly,
          weeklyDays: 1,
          daysAgo: [1, 8],
        ),
        tickHabit(
          id: 'm',
          goal: GoalKind.monthly,
          monthlyDays: 1,
          daysAgo: [1, 40],
        ),
        tickHabit(id: 'a', daysAgo: [1, 2, 3, 4]).copyWith(archived: true),
      ]);
      final r = s.longestActiveStreak(today);
      expect(r.habit, isNull);
      expect(r.days, 0);
    });
  });
}
