import 'package:flutter_test/flutter_test.dart';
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
}
