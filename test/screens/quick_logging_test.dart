import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/screens/quick_log_sheet.dart';
import 'package:neon_habit_tracker/screens/today_screen.dart';
import 'package:neon_habit_tracker/widgets/neon.dart';

import '../helpers.dart';

Habit steps({Map<int, double> values = const {}, double? target = 8000}) =>
    measurableHabit(
      id: 's',
      name: 'Steps',
      unit: 'steps',
      step: 500,
      target: target,
      values: values,
    );

/// Records the haptic feedback the app asks for.
List<String> recordHaptics(WidgetTester tester) {
  final calls = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'HapticFeedback.vibrate') {
        calls.add(call.arguments as String);
      }
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
  return calls;
}

Future<void> tapUndo(WidgetTester tester) async {
  await tester.tap(find.widgetWithText(SnackBarAction, 'Undo'));
  await tester.pumpAndSettle();
}

void main() {
  group('undo bar', () {
    testWidgets('undoes a tick', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await tapCheck(tester, 'Piano');
      expect(find.text('Piano marked done'), findsNothing);
      // One habit: finishing it celebrates, and the bar still offers Undo.
      expect(find.byType(SnackBarAction), findsOneWidget);
      await tapUndo(tester);
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(today), isFalse);
      expect(find.text('0 of 1 done', findRichText: true), findsOneWidget);
    });

    testWidgets('Undo uses the accent colour, so it stands out', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      final theme = Theme.of(tester.element(find.text('Piano')));
      expect(theme.snackBarTheme.actionTextColor, theme.colorScheme.primary);
    });

    testWidgets('undoes an untick', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', daysAgo: [0]),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapLabel(tester, 'Mark Piano not done');
      expect(find.text('Piano marked not done'), findsOneWidget);
      await tapUndo(tester);
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(today), isTrue);
    });

    testWidgets('undoes a step on a count habit', (tester) async {
      await pumpApp(
        tester,
        habits: [
          steps(values: {0: 1000}),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapCheck(tester, 'Steps');
      expect(find.text('Steps: 1500 / 8000 steps'), findsOneWidget);
      await tapUndo(tester);
      expect(habitsOf(tester).state.byId('s')!.valueOn(today), 1000);
    });

    testWidgets('names quit habits as clean days', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'q', name: 'No sugar', direction: HabitDirection.quit),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapCheck(tester, 'No sugar');
      expect(find.text('No sugar: clean day logged'), findsOneWidget);
    });

    testWidgets('names the day when editing the past', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano'),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapLabel(tester, 'Wednesday 25 November');
      await tapCheck(tester, 'Piano');
      expect(find.text('Piano marked done for 25 Nov'), findsOneWidget);
      await tapUndo(tester);
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(ago(3)), isFalse);
    });

    testWidgets('shows even with celebrations off', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      settingsOf(tester).setCelebrations(false);
      await tester.pumpAndSettle();
      await tapCheck(tester, 'Piano');
      expect(find.text('Piano marked done'), findsOneWidget);
    });
  });

  group('haptics', () {
    testWidgets('a firmer buzz for done, a click otherwise', (tester) async {
      final haptics = recordHaptics(tester);
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano'),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapCheck(tester, 'Piano');
      expect(haptics.last, 'HapticFeedbackType.mediumImpact');
      await tapCheck(tester, 'Piano');
      expect(haptics.last, 'HapticFeedbackType.selectionClick');
    });

    testWidgets('a step that stays at the target does nothing', (tester) async {
      final haptics = recordHaptics(tester);
      await pumpApp(
        tester,
        habits: [
          steps(values: {0: 8000}),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapCheck(tester, 'Steps');
      expect(haptics, isEmpty);
      expect(find.byType(SnackBar), findsNothing);
    });
  });

  group('done group', () {
    testWidgets('finished habits sink below a Done header', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano'),
          tickHabit(id: 'b', name: 'Gym'),
          tickHabit(id: 'c', name: 'Read'),
        ],
      );
      expect(find.text('DONE · 1'), findsNothing);
      await tapCheck(tester, 'Piano');
      expect(find.text('DONE · 1'), findsOneWidget);
      double y(String t) => tester.getTopLeft(find.text(t)).dy;
      expect(y('Gym'), lessThan(y('Read')));
      expect(y('Read'), lessThan(y('DONE · 1')));
      expect(y('DONE · 1'), lessThan(y('Piano')));
    });

    testWidgets('hide and show the finished habits', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', daysAgo: [0]),
          tickHabit(id: 'b', name: 'Gym', daysAgo: [0]),
          tickHabit(id: 'c', name: 'Read'),
        ],
      );
      expect(find.text('DONE · 2'), findsOneWidget);
      await tapText(tester, 'Hide');
      expect(find.text('Piano'), findsNothing);
      expect(find.text('Gym'), findsNothing);
      expect(find.text('Read'), findsOneWidget);
      await tapText(tester, 'Show');
      expect(find.text('Piano'), findsOneWidget);
    });

    testWidgets('a count habit joins once it hits its target', (tester) async {
      await pumpApp(
        tester,
        habits: [
          steps(values: {0: 7500}),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      expect(find.text('DONE · 1'), findsNothing);
      await tapCheck(tester, 'Steps');
      expect(find.text('DONE · 1'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('Gym')).dy,
        lessThan(tester.getTopLeft(find.text('Steps')).dy),
      );
    });

    testWidgets('monthly goals stay in their own section', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano'),
          tickHabit(
            id: 'm',
            name: 'Call mum',
            goal: GoalKind.monthly,
            monthlyDays: 5,
            daysAgo: [0],
          ),
        ],
      );
      await scrollTo(tester, find.text('Call mum'));
      expect(find.text('THIS MONTH · NOVEMBER'), findsOneWidget);
      expect(find.textContaining('DONE ·'), findsNothing);
    });
  });

  group('quick-log sheet', () {
    testWidgets('opens on long press with the current value', (tester) async {
      await pumpApp(
        tester,
        habits: [
          steps(values: {0: 5800}),
        ],
      );
      await longPressText(tester, 'Steps');
      expect(find.text('Save 5800 steps'), findsOneWidget);
      expect(find.text('2200 steps to go'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(QuickLogSheet),
          matching: find.text('Today'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('stepper, chips and target', (tester) async {
      await pumpApp(tester, habits: [steps()]);
      await longPressText(tester, 'Steps');
      expect(
        tester
            .widget<CircleIconButton>(
              find.widgetWithIcon(CircleIconButton, Icons.remove_rounded),
            )
            .onTap,
        isNull,
        reason: 'cannot go below zero',
      );
      await tapLabel(tester, 'Add 500 steps');
      expect(find.text('Save 500 steps'), findsOneWidget);
      await tapLabel(tester, 'Subtract 500 steps');
      expect(find.text('Save 0 steps'), findsOneWidget);
      await tapLabel(tester, 'Add 1000 steps, quick');
      await tapLabel(tester, 'Add 2000 steps, quick');
      expect(find.text('Save 3000 steps'), findsOneWidget);
      await tapLabel(tester, 'Fill to target, 8000 steps');
      expect(find.text('Save 8000 steps'), findsOneWidget);
      expect(find.text('Target reached'), findsOneWidget);
      await tapLabel(tester, 'Add 500 steps, quick');
      await tapLabel(tester, 'Fill to target, 8000 steps');
      expect(
        find.text('Save 8500 steps'),
        findsOneWidget,
        reason: 'never lowers',
      );
    });

    testWidgets('type an amount and save, with a note and undo', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [
          steps(values: {0: 1200}),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await longPressText(tester, 'Steps');
      await tester.enterText(
        find.byKey(const Key('quick-log-amount')),
        '8,000',
      );
      await tester.pump();
      expect(find.text('Save 8000 steps'), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('quick-log-note')),
        'Evening walk',
      );
      await tapText(tester, 'Save 8000 steps');
      final h = habitsOf(tester).state.byId('s')!;
      expect(h.valueOn(today), 8000);
      expect(h.notes[dayKey(today)], 'Evening walk');
      expect(find.text('Steps: 8000 / 8000 steps'), findsOneWidget);
      await tapUndo(tester);
      final back = habitsOf(tester).state.byId('s')!;
      expect(back.valueOn(today), 1200);
      expect(back.notes[dayKey(today)], isNull);
    });

    testWidgets('pressing done on the keyboard saves', (tester) async {
      await pumpApp(tester, habits: [steps()]);
      await longPressText(tester, 'Steps');
      await tester.enterText(find.byKey(const Key('quick-log-amount')), '4200');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(habitsOf(tester).state.byId('s')!.valueOn(today), 4200);
    });

    testWidgets('a chip after typing replaces the typed text', (tester) async {
      await pumpApp(tester, habits: [steps()]);
      await longPressText(tester, 'Steps');
      final field = find.byKey(const Key('quick-log-amount'));
      await tester.enterText(field, '100');
      await tester.pump();
      await tapLabel(tester, 'Add 500 steps, quick');
      expect(find.text('Save 600 steps'), findsOneWidget);
      expect(tester.widget<TextField>(field).controller!.text, isEmpty);
    });

    testWidgets('dismissing changes nothing', (tester) async {
      await pumpApp(
        tester,
        habits: [
          steps(values: {0: 1000}),
        ],
      );
      await longPressText(tester, 'Steps');
      await tapLabel(tester, 'Add 2000 steps, quick');
      await tester.tapAt(const Offset(195, 40));
      await tester.pumpAndSettle();
      expect(find.text('Save 3000 steps'), findsNothing);
      expect(habitsOf(tester).state.byId('s')!.valueOn(today), 1000);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('no target: a Clear chip instead of Target', (tester) async {
      await pumpApp(
        tester,
        habits: [
          steps(values: {0: 900}, target: null),
        ],
      );
      await longPressText(tester, 'Steps');
      expect(label('Clear to zero'), findsOneWidget);
      expect(find.text('Target'), findsNothing);
      await tapLabel(tester, 'Clear to zero');
      expect(find.text('Save 0 steps'), findsOneWidget);
    });

    testWidgets('logs for the day picked on Today', (tester) async {
      await pumpApp(tester, habits: [steps()]);
      await tapLabel(tester, 'Thursday 26 November');
      await longPressText(tester, 'Steps');
      expect(find.text('26 Nov'), findsOneWidget);
      await tapLabel(tester, 'Fill to target, 8000 steps');
      await tapText(tester, 'Save 8000 steps');
      final h = habitsOf(tester).state.byId('s')!;
      expect(h.valueOn(ago(2)), 8000);
      expect(h.valueOn(today), 0);
      expect(find.text('Steps: 8000 / 8000 steps for 26 Nov'), findsOneWidget);
    });

    testWidgets('Timer & more opens the full log screen', (tester) async {
      await pumpApp(tester, habits: [steps()]);
      await longPressText(tester, 'Steps');
      await tapText(tester, 'Timer & more');
      expect(find.text('Live timer'), findsOneWidget);
    });
  });

  group('describeLog', () {
    test('tick, count, quit and past days', () {
      final tick = tickHabit(name: 'Piano', daysAgo: [0]);
      expect(describeLog(en, tick, today, isToday: true), 'Piano marked done');
      expect(
        describeLog(en, tick, ago(1), isToday: false),
        'Piano marked not done for 27 Nov',
      );
      final quit = tickHabit(name: 'No sugar', direction: HabitDirection.quit);
      expect(
        describeLog(en, quit, today, isToday: true),
        'No sugar: clean day removed',
      );
      expect(
        describeLog(
          en,
          steps(values: {0: 600}, target: null),
          today,
          isToday: true,
        ),
        'Steps: 600 steps',
      );
      expect(
        describeLog(
          en,
          measurableHabit(values: {0: 2.5}),
          today,
          isToday: true,
        ),
        'Run: 2.5 / 5 km',
      );
    });
  });

  group('parseAmount', () {
    test('reads plain, decimal and grouped numbers', () {
      expect(parseAmount('8000'), 8000);
      expect(parseAmount(' 8 000 '), 8000);
      expect(parseAmount('8,000'), 8000);
      expect(parseAmount('12,345,678.5'), 12345678.5);
      expect(parseAmount('2.5'), 2.5);
      expect(parseAmount('2,5'), 2.5);
      expect(parseAmount('0'), 0);
    });

    test('rejects what is not a number', () {
      expect(parseAmount(''), isNull);
      expect(parseAmount('   '), isNull);
      expect(parseAmount('.'), isNull);
      expect(parseAmount('1.2.3'), isNull);
      expect(parseAmount('1,2,3'), isNull);
    });
  });
}
