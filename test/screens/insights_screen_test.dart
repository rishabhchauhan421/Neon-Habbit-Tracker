import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/models/habit.dart';

import '../helpers.dart';

void main() {
  testWidgets('empty state', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Insights');
    expect(find.text('Nothing to show yet'), findsOneWidget);
  });

  testWidgets('streak card and totals', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(
          name: 'Piano',
          daysAgo: [1, 2, 3, 10, 11, 12, 13, 14],
          createdAgo: 19,
        ),
      ],
    );
    await openTab(tester, 'Insights');
    expect(find.text('Piano'), findsWidgets);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('day\nstreak'), findsOneWidget);
    expect(find.text('5 days'), findsOneWidget);
    expect(find.text('25 Nov'), findsWidgets);
    // 8 done of 20 days.
    expect(find.text('40%'), findsOneWidget);
    expect(find.text('8'), findsNWidgets(2), reason: 'this month and all time');
  });

  testWidgets('weekly and monthly streak units', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(
          id: 'w',
          name: 'Gym',
          goal: GoalKind.weekly,
          weeklyDays: 1,
          daysAgo: [0, 7],
        ),
        tickHabit(
          id: 'm',
          name: 'Call',
          goal: GoalKind.monthly,
          monthlyDays: 1,
          daysAgo: [0, 30],
        ),
      ],
    );
    await openTab(tester, 'Insights');
    expect(find.text('week\nstreak'), findsOneWidget);
    expect(find.text('2 weeks'), findsOneWidget);
    await tapLabel(tester, 'Call');
    expect(find.text('month\nstreak'), findsOneWidget);
    expect(find.text('2 months'), findsOneWidget);
  });

  testWidgets('habit chips switch the habit', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(id: 'a', name: 'Piano'),
        tickHabit(id: 'b', name: 'Gym', daysAgo: [0], createdAgo: 0),
      ],
    );
    await openTab(tester, 'Insights');
    expect(find.text('0%'), findsOneWidget);
    await tapLabel(tester, 'Gym');
    expect(find.text('Gym'), findsWidgets);
    expect(find.text('100%'), findsOneWidget);
  });

  testWidgets('trend range buttons change the axis', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(name: 'Piano', daysAgo: [0]),
      ],
    );
    await openTab(tester, 'Insights');
    await scrollTo(tester, find.text('Completion trend'));
    expect(find.text('30 Oct'), findsOneWidget);
    await tapLabel(tester, '7d');
    expect(find.text('22 Nov'), findsOneWidget);
    await tapLabel(tester, '90d');
    expect(find.text('31 Aug'), findsOneWidget);
  });

  testWidgets('best days and streak history', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(name: 'Piano', daysAgo: [0, 1, 7, 8, 9]),
      ],
    );
    await openTab(tester, 'Insights');
    await scrollTo(tester, find.text('Streak history'));
    expect(find.text('Best days'), findsOneWidget);
    expect(find.textContaining('wins'), findsOneWidget);
    expect(find.text('3d'), findsOneWidget);
    expect(find.text('2d'), findsOneWidget);
    expect(find.text('27 Nov – today'), findsOneWidget);
  });

  testWidgets('no streaks yet', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await openTab(tester, 'Insights');
    await scrollTo(tester, find.text('Streak history'));
    expect(find.textContaining('No streaks yet'), findsOneWidget);
  });

  testWidgets('options menu edits the habit', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await openTab(tester, 'Insights');
    await tapLabel(tester, 'Habit options');
    expect(find.text('Edit habit'), findsOneWidget);
    await tapText(tester, 'Archive');
    expect(find.text('Nothing to show yet'), findsOneWidget);
  });
}
