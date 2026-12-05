import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/models/habit.dart';

import '../helpers.dart';

void main() {
  testWidgets('empty week', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Week');
    expect(find.text('THIS WEEK'), findsOneWidget);
    expect(find.text('23 – 29 Nov'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);
    expect(
      find.text('Your habits show up here, one row per habit.'),
      findsOneWidget,
    );
  });

  testWidgets('score and one row per habit', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(id: 'a', name: 'Piano', daysAgo: [0, 1, 2]),
        tickHabit(
          id: 'w',
          name: 'Gym',
          goal: GoalKind.weekly,
          weeklyDays: 2,
          daysAgo: [1],
        ),
        tickHabit(
          id: 'm',
          name: 'Call mum',
          goal: GoalKind.monthly,
          monthlyDays: 4,
          daysAgo: [1, 10],
        ),
      ],
    );
    await openTab(tester, 'Week');
    // Mon..Sat elapsed = 6 days x 2 habits = 12 check-ins; 3 + 1 hit. The
    // monthly goal keeps its row but stays out of the daily score.
    expect(find.text('33%'), findsOneWidget);
    expect(find.text('4 of 12 check-ins hit · 1 day left'), findsOneWidget);
    expect(find.text('3 of 7 days'), findsOneWidget);
    expect(find.text('1 of 2 · weekly goal'), findsOneWidget);
    await scrollTo(tester, find.text('2 of 4 in Nov'));
    expect(find.text('2 of 4 in Nov'), findsOneWidget);
  });

  testWidgets('browse earlier weeks, never the future', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(name: 'Piano', daysAgo: [7, 8]),
      ],
    );
    await openTab(tester, 'Week');
    await tapLabel(tester, 'Next week');
    expect(find.text('THIS WEEK'), findsOneWidget);
    await tapLabel(tester, 'Previous week');
    expect(find.text('LAST WEEK'), findsOneWidget);
    expect(find.text('16 – 22 Nov'), findsOneWidget);
    expect(find.text('Week score'), findsOneWidget);
    expect(find.text('2 of 7 days'), findsOneWidget);
    await tapLabel(tester, 'Previous week');
    expect(find.text('2 WEEKS AGO'), findsOneWidget);
    await tapLabel(tester, 'Previous week');
    await tapLabel(tester, 'Previous week');
    expect(find.text('26 Oct – 1 Nov'), findsOneWidget);
    await tapLabel(tester, 'Next week');
    await tapLabel(tester, 'Next week');
    await tapLabel(tester, 'Next week');
    await tapLabel(tester, 'Next week');
    expect(find.text('THIS WEEK'), findsOneWidget);
  });

  testWidgets('tapping a row opens insights for that habit', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(id: 'a', name: 'Piano'),
        tickHabit(id: 'b', name: 'Gym'),
      ],
    );
    await openTab(tester, 'Week');
    await tapLabel(tester, 'Gym, 0 of 7 days');
    expect(find.text('INSIGHTS'), findsOneWidget);
    expect(find.text('Gym'), findsWidgets);
  });

  testWidgets('legend', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await openTab(tester, 'Week');
    for (final t in ['Done', 'Partial', 'Missed', 'Upcoming']) {
      expect(find.text(t), findsOneWidget);
    }
  });

  group('monthly goal met', () {
    testWidgets('fills every day of the month, upcoming ones too', (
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
      await openTab(tester, 'Week');
      expect(label('Pay bills, Wednesday 25 November, done'), findsOneWidget);
      for (final d in [
        'Monday 23 November',
        'Saturday 28 November',
        'Sunday 29 November',
      ]) {
        expect(
          label('Pay bills, $d, done for November'),
          findsOneWidget,
          reason: d,
        );
      }
      expect(find.text('Month done'), findsOneWidget);
    });

    testWidgets('tapping a covered day logs nothing', (tester) async {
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
      await openTab(tester, 'Week');
      await tapLabel(
        tester,
        'Pay bills, Monday 23 November, done for November',
      );
      expect(habitsOf(tester).state.byId('m')!.log.keys, [dayKey(ago(3))]);
      expect(
        find.text('Pay bills is done for November. Logged 25 Nov.'),
        findsOneWidget,
      );
    });

    testWidgets('meeting the goal on a square covers the rest', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(
            id: 'm',
            name: 'Pay bills',
            goal: GoalKind.monthly,
            monthlyDays: 1,
          ),
        ],
      );
      await openTab(tester, 'Week');
      expect(find.text('Month done'), findsOneWidget);
      await tapLabel(tester, 'Pay bills, Tuesday 24 November, not done');
      expect(
        find.text('Pay bills is done for November. Logged 24 Nov.'),
        findsOneWidget,
      );
      expect(
        label('Pay bills, Friday 27 November, done for November'),
        findsOneWidget,
      );
    });
  });

  group('tapping a day square', () {
    testWidgets('logs that day instead of opening insights', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await openTab(tester, 'Week');
      await tapLabel(tester, 'Piano, Wednesday 25 November, not done');
      expect(find.text('INSIGHTS'), findsNothing);
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(ago(3)), isTrue);
      expect(find.text('1 of 7 days'), findsOneWidget);
      expect(find.text('Piano marked done for 25 Nov'), findsOneWidget);
      expect(label('Piano, Wednesday 25 November, done'), findsOneWidget);
    });

    testWidgets('a done day clears on a second tap', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', daysAgo: [0]),
        ],
      );
      await openTab(tester, 'Week');
      await tapLabel(tester, 'Piano, Saturday 28 November, done');
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(today), isFalse);
      expect(find.text('Piano marked not done'), findsOneWidget);
    });

    testWidgets('Undo puts the day back', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await openTab(tester, 'Week');
      await tapLabel(tester, 'Piano, Monday 23 November, not done');
      await tester.tap(find.widgetWithText(SnackBarAction, 'Undo'));
      await tester.pumpAndSettle();
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(ago(5)), isFalse);
      expect(find.text('0 of 7 days'), findsOneWidget);
    });

    testWidgets('future days do nothing', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await openTab(tester, 'Week');
      await tester.tap(label('Piano, Sunday 29 November, upcoming'));
      await tester.pumpAndSettle();
      expect(habitsOf(tester).state.byId('a')!.log, isEmpty);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.text('INSIGHTS'), findsNothing);
    });

    testWidgets('works on an earlier week', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await openTab(tester, 'Week');
      await tapLabel(tester, 'Previous week');
      await tapLabel(tester, 'Piano, Tuesday 17 November, not done');
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(ago(11)), isTrue);
      expect(find.text('Piano marked done for 17 Nov'), findsOneWidget);
    });

    testWidgets('updates the week score', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await openTab(tester, 'Week');
      expect(find.text('0 of 6 check-ins hit · 1 day left'), findsOneWidget);
      await tapLabel(tester, 'Piano, Thursday 26 November, not done');
      expect(find.text('1 of 6 check-ins hit · 1 day left'), findsOneWidget);
    });

    testWidgets('fills a count habit to its target', (tester) async {
      await pumpApp(
        tester,
        habits: [
          measurableHabit(id: 'r', name: 'Run', values: {2: 1}),
        ],
      );
      await openTab(tester, 'Week');
      await tapLabel(tester, 'Run, Thursday 26 November, 1 km');
      expect(habitsOf(tester).state.byId('r')!.valueOn(ago(2)), 5);
      expect(find.text('Run: 5 / 5 km for 26 Nov'), findsOneWidget);
    });

    testWidgets('a firmer buzz when a day becomes done', (tester) async {
      final haptics = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'HapticFeedback.vibrate') {
            haptics.add(call.arguments as String);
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
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await openTab(tester, 'Week');
      await tapLabel(tester, 'Piano, Friday 27 November, not done');
      expect(haptics.last, 'HapticFeedbackType.mediumImpact');
      await tapLabel(tester, 'Piano, Friday 27 November, done');
      expect(haptics.last, 'HapticFeedbackType.selectionClick');
    });

    testWidgets('long press on a count habit opens the quick-log sheet', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [measurableHabit(id: 'r', name: 'Run')],
      );
      await openTab(tester, 'Week');
      await tester.longPress(label('Run, Tuesday 24 November, 0 km'));
      await tester.pumpAndSettle();
      expect(find.text('24 Nov'), findsOneWidget);
      await tester.enterText(find.byKey(const Key('quick-log-amount')), '3.5');
      await tester.pump();
      await tapText(tester, 'Save 3.5 km');
      final h = habitsOf(tester).state.byId('r')!;
      expect(h.valueOn(ago(4)), 3.5);
      expect(h.notes[dayKey(ago(4))], isNull);
      expect(find.text('Run: 3.5 / 5 km for 24 Nov'), findsOneWidget);
    });

    testWidgets('quick-log sheet links to options and the full log', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [measurableHabit(id: 'r', name: 'Run')],
      );
      await openTab(tester, 'Week');
      await tester.longPress(label('Run, Tuesday 24 November, 0 km'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Options');
      expect(find.text('Edit habit'), findsOneWidget);
      await tester.tapAt(const Offset(195, 40));
      await tester.pumpAndSettle();
      await tester.longPress(label('Run, Tuesday 24 November, 0 km'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Timer & more');
      expect(find.text('24 Nov · target 5 km'), findsOneWidget);
    });

    testWidgets('long press on a tick day logs it like a tap', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await openTab(tester, 'Week');
      await tester.longPress(label('Piano, Tuesday 24 November, not done'));
      await tester.pumpAndSettle();
      expect(find.text('Edit habit'), findsNothing);
      expect(find.text('INSIGHTS'), findsNothing);
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(ago(4)), isTrue);
    });
  });
}
