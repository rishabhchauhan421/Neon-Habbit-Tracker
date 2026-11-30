import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/data/sample_habits.dart';
import 'package:neon_habit_tracker/screens/home_shell.dart';
import 'package:neon_habit_tracker/theme.dart';
import 'package:neon_habit_tracker/widgets/neon.dart';

import '../helpers.dart';

void main() {
  testWidgets('glow colour re-themes the app and is saved', (tester) async {
    final repo = await pumpApp(tester);
    await openTab(tester, 'Settings');
    expect(find.text('Neon dark'), findsOneWidget);
    await tapLabel(tester, 'Cyan');
    expect(settingsOf(tester).state.accent, Neon.cyan);
    final theme = Theme.of(tester.element(find.byType(HomeShell)));
    expect(theme.colorScheme.primary, Neon.cyan);
    expect(repo.loadSettings().accentIndex, 1);
  });

  testWidgets('week start flips between Monday and Sunday', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Settings');
    await tapText(tester, 'Monday');
    expect(find.text('Sunday'), findsOneWidget);
    expect(settingsOf(tester).state.weekStartsMonday, isFalse);
    await openTab(tester, 'Week');
    expect(find.text('22 – 28 Nov'), findsOneWidget);
  });

  testWidgets('reminders and celebrations switches', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Settings');
    final switches = find.byType(NeonSwitch);
    expect(switches, findsNWidgets(2));
    await tester.tap(switches.first);
    await tester.tap(switches.last);
    await tester.pumpAndSettle();
    expect(settingsOf(tester).state.reminders, isFalse);
    expect(settingsOf(tester).state.celebrations, isFalse);
  });

  testWidgets('load sample habits', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Settings');
    await tapText(tester, 'Load sample habits');
    expect(
      habitsOf(tester).state.habits,
      hasLength(sampleHabits(today).length),
    );
    expect(find.text('Add ${sampleHabits(today).length}'), findsOneWidget);
  });

  testWidgets('release builds hide sample habits', (tester) async {
    await pumpApp(tester, showSampleHabits: false);
    await openTab(tester, 'Settings');
    await scrollTo(tester, find.text('Erase all habits'));
    expect(find.text('Archived habits'), findsOneWidget);
    expect(find.text('Load sample habits'), findsNothing);
  });

  testWidgets('archived habits can be restored', (tester) async {
    await pumpApp(
      tester,
      habits: [tickHabit(id: 'a', name: 'Piano').copyWith(archived: true)],
    );
    await openTab(tester, 'Settings');
    await scrollTo(tester, find.text('Archived habits'));
    expect(find.text('1'), findsOneWidget);
    await tapText(tester, 'Archived habits');
    expect(find.text('Piano'), findsOneWidget);
    await tapLabel(tester, 'Piano, archived. Options');
    await tapText(tester, 'Restore');
    expect(find.textContaining('Nothing archived'), findsOneWidget);
    expect(habitsOf(tester).state.active.single.id, 'a');
    await tapLabel(tester, 'Back');
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('erase all asks first', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await openTab(tester, 'Settings');
    await scrollTo(tester, find.text('Erase all habits'));
    await tapText(tester, 'Erase all habits');
    await tapText(tester, 'Cancel');
    expect(habitsOf(tester).state.habits, hasLength(1));
    await tapText(tester, 'Erase all habits');
    await tapText(tester, 'Erase');
    expect(habitsOf(tester).state.habits, isEmpty);
  });
}
