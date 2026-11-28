import 'dart:math' as math;

import '../logic/dates.dart';
import '../models/habit.dart';

/// The example habits from the design (plus a monthly one), with a few
/// months of history. Deterministic for a given [today].
List<Habit> sampleHabits(DateTime today) {
  final r = math.Random(7);
  final pianoLog = <String, double>{};
  final runLog = <String, double>{};
  final readLog = <String, double>{};
  final waterLog = <String, double>{};
  final smokeLog = <String, double>{};
  final familyLog = <String, double>{};
  DateTime ago(int n) => addDays(today, -n);

  final piano = Habit(
    id: 'sample-piano',
    name: 'Piano practice',
    iconIndex: 4,
    colorIndex: 2,
    category: 'Music',
    createdAt: ago(140),
  );
  for (var n = 140; n >= 1; n--) {
    final done = n <= 12 || (n != 13 && r.nextDouble() < 0.72);
    if (done) pianoLog[dayKey(ago(n))] = 1;
  }

  final run = Habit(
    id: 'sample-run',
    name: 'Morning run',
    iconIndex: 0,
    colorIndex: 0,
    type: HabitType.measurable,
    unit: 'km',
    target: 5,
    step: 0.5,
    goal: GoalKind.weekly,
    weeklyDays: 3,
    category: 'Fitness',
    reminder: true,
    reminderDays: [true, false, true, false, true, false, false],
    createdAt: ago(100),
  );
  for (var n = 100; n >= 1; n--) {
    if (r.nextDouble() < 0.5) {
      runLog[dayKey(ago(n))] = 3 + (r.nextInt(9) / 2);
    }
  }
  runLog[dayKey(today)] = 3.5;

  final read = Habit(
    id: 'sample-read',
    name: 'Read',
    iconIndex: 2,
    colorIndex: 3,
    type: HabitType.measurable,
    unit: 'pages',
    target: 20,
    step: 5,
    category: 'Study',
    createdAt: ago(90),
  );
  for (var n = 90; n >= 1; n--) {
    readLog[dayKey(ago(n))] = r.nextDouble() < 0.75
        ? 20 + r.nextInt(4) * 5.0
        : r.nextInt(4) * 5.0;
  }
  readLog.removeWhere((_, v) => v == 0);

  final water = Habit(
    id: 'sample-water',
    name: 'Drink water',
    iconIndex: 3,
    colorIndex: 1,
    type: HabitType.measurable,
    unit: 'glasses',
    target: 8,
    step: 1,
    category: 'Health',
    createdAt: ago(60),
  );
  for (var n = 60; n >= 1; n--) {
    waterLog[dayKey(ago(n))] = r.nextDouble() < 0.6
        ? 8
        : 3 + r.nextInt(5).toDouble();
  }
  waterLog[dayKey(today)] = 5;

  final smoke = Habit(
    id: 'sample-smoke',
    name: 'No smoking',
    iconIndex: 10,
    colorIndex: 4,
    direction: HabitDirection.quit,
    category: 'Health',
    createdAt: ago(30),
  );
  for (var n = 30; n >= 1; n--) {
    if (n <= 9 || (n != 10 && r.nextDouble() < 0.8)) {
      smokeLog[dayKey(ago(n))] = 1;
    }
  }

  final family = Habit(
    id: 'sample-family',
    name: 'Call family',
    iconIndex: 6,
    colorIndex: 5,
    goal: GoalKind.monthly,
    monthlyDays: 4,
    category: 'Social',
    createdAt: ago(120),
  );
  for (var n = 120; n >= 1; n--) {
    if (r.nextDouble() < 0.18) familyLog[dayKey(ago(n))] = 1;
  }

  return [
    piano.copyWith(log: pianoLog),
    run.copyWith(log: runLog),
    read.copyWith(log: readLog),
    water.copyWith(log: waterLog),
    smoke.copyWith(log: smokeLog),
    family.copyWith(log: familyLog),
  ];
}
