import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/data/habit_repository.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/state/habits_cubit.dart';

import '../helpers.dart';

void main() {
  late HabitRepository repo;
  setUp(() async => repo = await makeRepo());

  Future<HabitsCubit> seeded(Habit h) async {
    await repo.saveHabits([h]);
    return HabitsCubit(repo);
  }

  test('marks a tick habit done and back, and saves it', () async {
    final c = await seeded(tickHabit(id: 'a'));
    c.toggleDone('a', ago(3));
    expect(c.state.byId('a')!.isDoneOn(ago(3)), isTrue);
    expect(repo.loadHabits().single.isDoneOn(ago(3)), isTrue);
    c.toggleDone('a', ago(3));
    expect(c.state.byId('a')!.log, isEmpty);
    await c.close();
  });

  test('fills a measurable habit to its target, then clears it', () async {
    final c = await seeded(measurableHabit(id: 'm', target: 5));
    c.toggleDone('m', ago(1));
    expect(c.state.byId('m')!.valueOn(ago(1)), 5);
    c.toggleDone('m', ago(1));
    expect(c.state.byId('m')!.valueOn(ago(1)), 0);
    await c.close();
  });

  test('a partly logged day is topped up, never lowered', () async {
    final c = await seeded(measurableHabit(id: 'm', target: 5, values: {2: 3}));
    c.toggleDone('m', ago(2));
    expect(c.state.byId('m')!.valueOn(ago(2)), 5);
    await c.close();
  });

  test('without a target, one step counts as done', () async {
    final c = await seeded(measurableHabit(id: 'm', target: null, step: 0.5));
    c.toggleDone('m', today);
    expect(c.state.byId('m')!.valueOn(today), 0.5);
    expect(c.state.byId('m')!.isDoneOn(today), isTrue);
    await c.close();
  });

  test('keeps the day\'s note when undoing', () async {
    final c = await seeded(
      tickHabit(id: 'a').withValue(ago(1), 1, note: 'Nice'),
    );
    c.toggleDone('a', ago(1));
    final h = c.state.byId('a')!;
    expect(h.isDoneOn(ago(1)), isFalse);
    expect(h.notes[dayKey(ago(1))], 'Nice');
    await c.close();
  });
}
