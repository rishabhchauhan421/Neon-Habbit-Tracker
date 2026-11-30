import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/models/habit.dart';

import '../helpers.dart';

Future<void> openLog(WidgetTester tester, Habit h) async {
  await pumpApp(tester, habits: [h]);
  await longPressText(tester, h.name);
  await tapText(tester, 'Timer & more');
}

void main() {
  testWidgets('shows the habit, today and the target', (tester) async {
    await openLog(tester, measurableHabit(name: 'Run', values: {0: 3.5}));
    expect(find.text('Today · target 5 km'), findsOneWidget);
    expect(find.text('3.5'), findsOneWidget);
    expect(find.text("70% of today's target"), findsOneWidget);
    expect(find.text('1.5 km to go'), findsOneWidget);
    expect(find.text('Save 3.5 km'), findsOneWidget);
  });

  testWidgets('stepper, quick add and hit target', (tester) async {
    await openLog(tester, measurableHabit(name: 'Run'));
    await tapLabel(tester, 'Add 0.5 km');
    expect(find.text('Save 0.5 km'), findsOneWidget);
    await tapLabel(tester, 'Subtract 0.5 km');
    expect(find.text('Save 0 km'), findsOneWidget);
    await tapText(tester, '+1 km');
    expect(find.text('Save 1 km'), findsOneWidget);
    await tapText(tester, '+2 km');
    expect(find.text('Save 3 km'), findsOneWidget);
    await tapText(tester, 'Hit target');
    expect(find.text('Save 5 km'), findsOneWidget);
    expect(find.text('Target reached'), findsOneWidget);
    await tapText(tester, 'Hit target');
    expect(find.text('Save 5 km'), findsOneWidget, reason: 'never lowers');
  });

  testWidgets('cannot go below zero', (tester) async {
    await openLog(tester, measurableHabit(name: 'Run'));
    await tester.tap(label('Subtract 0.5 km'));
    await tester.pumpAndSettle();
    expect(find.text('Save 0 km'), findsOneWidget);
  });

  testWidgets('save stores the value and note', (tester) async {
    await openLog(tester, measurableHabit(id: 'r', name: 'Run'));
    await tapText(tester, 'Hit target');
    await tester.enterText(find.byType(TextField), 'Hills today');
    await tapText(tester, 'Save 5 km');
    final h = habitsOf(tester).state.byId('r')!;
    expect(h.valueOn(today), 5);
    expect(h.notes[dayKey(today)], 'Hills today');
    expect(find.text('5 / 5 km'), findsOneWidget);
  });

  testWidgets('the saved note comes back', (tester) async {
    await openLog(
      tester,
      measurableHabit(name: 'Run').withValue(today, 2, note: 'Easy pace'),
    );
    expect(find.text('Easy pace'), findsOneWidget);
  });

  testWidgets('back discards changes', (tester) async {
    await openLog(tester, measurableHabit(id: 'r', name: 'Run'));
    await tapText(tester, '+2 km');
    await tapLabel(tester, 'Back');
    expect(habitsOf(tester).state.byId('r')!.valueOn(today), 0);
  });

  testWidgets('no target: no "Hit target" and any value counts', (
    tester,
  ) async {
    await openLog(
      tester,
      measurableHabit(name: 'Steps', unit: 'steps', target: null, step: 500),
    );
    expect(find.text('Hit target'), findsNothing);
    expect(find.text('No daily target'), findsOneWidget);
    expect(find.text('Today'), findsWidgets);
  });

  testWidgets('daily habits show the current streak', (tester) async {
    await openLog(tester, measurableHabit(name: 'Run', values: {1: 5, 2: 5}));
    await scrollTo(tester, find.text('Current streak'));
    expect(find.text('2 days'), findsOneWidget);
  });

  testWidgets('weekly goals show progress this week', (tester) async {
    await openLog(
      tester,
      measurableHabit(name: 'Gym', goal: GoalKind.weekly, values: {0: 5}),
    );
    await scrollTo(tester, find.text('Weekly goal'));
    expect(find.text('1 of 3 days'), findsOneWidget);
  });

  testWidgets('monthly goals show progress this month', (tester) async {
    await openLog(
      tester,
      measurableHabit(
        name: 'Bike',
        goal: GoalKind.monthly,
        values: {1: 5, 3: 6},
      ),
    );
    await scrollTo(tester, find.text('Monthly goal'));
    expect(find.text('2 of 10 days'), findsOneWidget);
  });

  testWidgets('logs for the day picked on Today', (tester) async {
    await pumpApp(
      tester,
      habits: [measurableHabit(id: 'r', name: 'Run')],
    );
    await tapLabel(tester, 'Thursday 26 November');
    await longPressText(tester, 'Run');
    await tapText(tester, 'Timer & more');
    expect(find.text('26 Nov · target 5 km'), findsOneWidget);
    await tapText(tester, 'Hit target');
    await tapText(tester, 'Save 5 km');
    final h = habitsOf(tester).state.byId('r')!;
    expect(h.valueOn(ago(2)), 5);
    expect(h.valueOn(today), 0);
  });

  group('live timer', () {
    testWidgets('explains itself for non-time units', (tester) async {
      await openLog(tester, measurableHabit(name: 'Run'));
      await tapLabel(tester, 'Live timer');
      expect(find.textContaining('minutes or hours'), findsOneWidget);
      await tapLabel(tester, 'Enter value');
      expect(find.text('Save 0 km'), findsOneWidget);
    });

    testWidgets('start, pause and resume for time units', (tester) async {
      await openLog(
        tester,
        measurableHabit(name: 'Practice', unit: 'min', step: 5, target: 30),
      );
      await tapLabel(tester, 'Live timer');
      expect(find.text('00:00'), findsOneWidget);
      await tapText(tester, 'Start');
      expect(find.text('Pause'), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      await tapText(tester, 'Pause');
      expect(find.text('Resume'), findsOneWidget);
    });
  });
}
