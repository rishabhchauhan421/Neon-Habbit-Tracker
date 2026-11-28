import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/main.dart';
import 'package:neon_habit_tracker/state/habit_store.dart';
import 'package:neon_habit_tracker/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<HabitStore> _store() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  return HabitStore(prefs, clock: () => DateTime(2026, 11, 28, 9));
}

void main() {
  setUpAll(() => AppFonts.useGoogleFonts = false);

  Future<void> pumpApp(WidgetTester tester, HabitStore store) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(NeonHabitApp(store: store));
    await tester.pumpAndSettle();
  }

  testWidgets('empty state, then sample habits on Today', (tester) async {
    final store = await _store();
    await pumpApp(tester, store);
    expect(find.text('No habits yet'), findsOneWidget);

    await tester.tap(find.text('Load sample habits'));
    await tester.pumpAndSettle();
    expect(find.text('Piano practice'), findsOneWidget);
    expect(find.text('12-day streak'), findsOneWidget);

    // Tick piano for today: streak grows.
    await tester.tap(find.bySemanticsLabel('Mark Piano practice done'));
    await tester.pumpAndSettle();
    expect(find.text('13-day streak'), findsOneWidget);
  });

  testWidgets('create a tick habit through the four steps', (tester) async {
    final store = await _store();
    await pumpApp(tester, store);

    await tester.tap(find.bySemanticsLabel('Add a habit'));
    await tester.pumpAndSettle();
    expect(find.text('What are you tracking?'), findsOneWidget);
    await tester.tap(
      find.bySemanticsLabel('Tick. Done or not done, once a day'),
    );
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Meditate');
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('How often?'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Where does it fit?'), findsOneWidget);
    await tester.tap(find.text('Create habit'));
    await tester.pumpAndSettle();

    expect(store.active.single.name, 'Meditate');
    expect(find.text('Meditate'), findsOneWidget);
  });

  testWidgets('other tabs render with data', (tester) async {
    final store = await _store();
    store.loadSamples();
    await pumpApp(tester, store);

    await tester.tap(find.bySemanticsLabel('Week'));
    await tester.pumpAndSettle();
    expect(find.text('THIS WEEK'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Insights'));
    await tester.pumpAndSettle();
    expect(find.text('Last 20 weeks'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Glow color'), findsOneWidget);
  });

  testWidgets('log screen saves a value', (tester) async {
    final store = await _store();
    store.loadSamples();
    await pumpApp(tester, store);

    await tester.tap(find.text('Morning run'));
    await tester.pumpAndSettle();
    expect(find.text('Save 3.5 km'), findsOneWidget);
    await tester.tap(find.text('Hit target'));
    await tester.pump();
    await tester.tap(find.text('Save 5 km'));
    await tester.pumpAndSettle();
    expect(store.byId('sample-run')!.valueOn(store.today), 5);
  });
}
