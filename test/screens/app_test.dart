import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show SizedBox;
import 'package:neon_habit_tracker/main.dart';

import '../helpers.dart';

void main() {
  testWidgets('bottom navigation reaches every tab', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Week');
    expect(find.text('THIS WEEK'), findsOneWidget);
    await openTab(tester, 'Insights');
    expect(find.text('INSIGHTS'), findsOneWidget);
    await openTab(tester, 'Settings');
    expect(find.text('Glow color'), findsOneWidget);
    await openTab(tester, 'Today');
    expect(find.text('SATURDAY'), findsOneWidget);
  });

  testWidgets('tabs keep their state when switching', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Week');
    await tapLabel(tester, 'Previous week');
    await openTab(tester, 'Today');
    await openTab(tester, 'Week');
    expect(find.text('LAST WEEK'), findsOneWidget);
  });

  testWidgets('data survives an app restart', (tester) async {
    await pumpApp(
      tester,
      habits: [tickHabit(id: 'a', name: 'Piano')],
    );
    await tapLabel(tester, 'Mark Piano done');
    await tester.pumpWidget(const SizedBox());
    final reopened = await reopenRepo();
    await tester.pumpWidget(
      NeonHabitApp(repository: reopened, clock: fixedClock),
    );
    await tester.pumpAndSettle();
    expect(find.text('1-day streak'), findsOneWidget);
  });

  test('sample habits are a debug-build only feature', () async {
    final app = NeonHabitApp(repository: await makeRepo());
    expect(app.showSampleHabits, kDebugMode);
  });
}
