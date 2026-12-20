import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/models/habit.dart';

import '../helpers.dart';

/// Two habits, so a single tick never finishes the day.
List<Habit> twoHabits() => [
  tickHabit(id: 'a', name: 'Piano'),
  tickHabit(id: 'b', name: 'Gym'),
];

/// Waits out the bar's 4 second duration plus its exit animation.
Future<void> waitOut(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
}

void main() {
  group('log bars time out', () {
    testWidgets('after ticking a habit for today', (tester) async {
      await pumpApp(tester, habits: twoHabits());
      await tapLabel(tester, 'Mark Piano done');
      expect(find.byType(SnackBar), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      expect(find.byType(SnackBar), findsOneWidget, reason: 'not yet');
      await waitOut(tester);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('after tapping a row for today', (tester) async {
      await pumpApp(tester, habits: twoHabits());
      await tapText(tester, 'Piano');
      expect(find.byType(SnackBarAction), findsOneWidget);
      await waitOut(tester);
      expect(find.byType(SnackBar), findsNothing);
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(today), isTrue);
    });

    testWidgets('after finishing the day (celebration bar)', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await tapLabel(tester, 'Mark Piano done');
      expect(
        find.descendant(
          of: find.byType(SnackBar),
          matching: find.text('All done. Every streak is safe tonight.'),
        ),
        findsOneWidget,
      );
      await waitOut(tester);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('after ticking a habit for yesterday', (tester) async {
      await pumpApp(tester, habits: twoHabits());
      await tapLabel(tester, 'Friday 27 November');
      expect(find.text('FRIDAY · EDITING'), findsOneWidget);
      await tapLabel(tester, 'Mark Piano done');
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(ago(1)), isTrue);
      expect(find.byType(SnackBar), findsOneWidget);
      await waitOut(tester);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('after unticking a habit', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', daysAgo: [0]),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapLabel(tester, 'Mark Piano not done');
      expect(find.byType(SnackBar), findsOneWidget);
      await waitOut(tester);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('after logging two habits in a row', (tester) async {
      await pumpApp(tester, habits: twoHabits());
      await tapLabel(tester, 'Mark Piano done');
      await tapLabel(tester, 'Mark Gym done');
      expect(find.byType(SnackBar), findsOneWidget);
      await waitOut(tester);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('after meeting a monthly goal', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(
            id: 'm',
            name: 'Pay bills',
            goal: GoalKind.monthly,
            monthlyDays: 1,
          ),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapLabel(tester, 'Mark Pay bills done');
      expect(find.byType(SnackBar), findsOneWidget);
      await waitOut(tester);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('the "month already done" bar with its Show button', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(
            id: 'm',
            name: 'Pay bills',
            goal: GoalKind.monthly,
            monthlyDays: 1,
            daysAgo: [3],
          ),
        ],
      );
      await tapLabel(tester, 'Pay bills is done for November');
      expect(find.widgetWithText(SnackBarAction, 'Show 25 Nov'), findsOne);
      await waitOut(tester);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('on the Week screen', (tester) async {
      await pumpApp(tester, habits: twoHabits());
      await openTab(tester, 'Week');
      await tapLabel(tester, 'Piano, Thursday 26 November, not done');
      expect(find.byType(SnackBar), findsOneWidget);
      await waitOut(tester);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('Undo still works before the bar leaves', (tester) async {
      await pumpApp(tester, habits: twoHabits());
      await tapLabel(tester, 'Mark Piano done');
      await tester.pump(const Duration(seconds: 2));
      await tester.tap(find.widgetWithText(SnackBarAction, 'Undo'));
      await tester.pumpAndSettle();
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(today), isFalse);
      expect(find.byType(SnackBar), findsNothing);
    });
  });

  group('with a screen reader on', () {
    setUp(() {
      TestWidgetsFlutterBinding
          .instance
          .platformDispatcher
          .accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
        accessibleNavigation: true,
      );
    });
    tearDown(
      TestWidgetsFlutterBinding
          .instance
          .platformDispatcher
          .clearAccessibilityFeaturesTestValue,
    );

    testWidgets('the Undo bar waits so the button can be reached', (
      tester,
    ) async {
      await pumpApp(tester, habits: twoHabits());
      await tapLabel(tester, 'Mark Piano done');
      await waitOut(tester);
      await tester.pump(const Duration(seconds: 10));
      expect(find.widgetWithText(SnackBarAction, 'Undo'), findsOneWidget);
      await tester.tap(find.widgetWithText(SnackBarAction, 'Undo'));
      await tester.pumpAndSettle();
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(today), isFalse);
    });
  });
}
