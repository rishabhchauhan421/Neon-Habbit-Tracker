import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/l10n/l10n.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/screens/log_screen.dart';
import 'package:neon_habit_tracker/screens/new_habit_flow.dart';
import 'package:neon_habit_tracker/screens/timeline_screen.dart';
import 'package:neon_habit_tracker/theme.dart';

import '../helpers.dart';

/// Opens every screen in every language. A layout that overflows or a
/// message that fails to format throws, which fails the test. The phone is
/// narrow, as wide words are what breaks first.
void main() {
  for (final code in languageNames.keys) {
    testWidgets('every screen works in ${languageNames[code]} ($code)', (
      tester,
    ) async {
      final l = lookupAppLocalizations(Locale(code));
      final phone = FakeReminderScheduler();
      final repo = await makeRepo(initial: {'settings.language': code});
      await repo.saveHabits([
        measurableHabit(values: {0: 2.5, 1: 5, 2: 5}),
        measurableHabit(id: 'w', name: 'Water', unit: 'glasses', target: 8),
        tickHabit(name: 'Read', daysAgo: [0, 1, 2, 3, 4, 5, 6]),
        tickHabit(id: 'q', name: 'Sugar', direction: HabitDirection.quit),
        tickHabit(id: 'g', name: 'Gym', goal: GoalKind.weekly, daysAgo: [1]),
        tickHabit(
          id: 'mo',
          name: 'Swim',
          goal: GoalKind.monthly,
          monthlyDays: 1,
          daysAgo: [2],
        ),
      ]);
      await pumpApp(tester, repository: repo, reminders: phone);
      tester.view.physicalSize = const Size(360 * 3, 740 * 3);
      await tester.pumpAndSettle();
      expect(phone.language, code);

      BuildContext ctx() => tester.element(find.byType(Navigator).first);
      expect(
        Directionality.of(ctx()),
        l.localeIsRtl ? TextDirection.rtl : TextDirection.ltr,
      );
      NavigatorState nav() => tester.state(find.byType(Navigator).first);
      void noErrors() {
        final e = tester.takeException();
        if (e != null) {
          fail(e is FlutterError ? e.toStringDeep() : '$e');
        }
      }

      Future<void> scrollThrough() async {
        noErrors();
        for (var i = 0; i < 12; i++) {
          final page = find.byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          );
          if (page.evaluate().isEmpty) return;
          await tester.drag(page.first, const Offset(0, -250));
          await tester.pumpAndSettle();
          noErrors();
        }
      }

      Future<void> visit(Widget screen) async {
        nav().push(MaterialPageRoute<void>(builder: (_) => screen));
        await tester.pumpAndSettle();
        await scrollThrough();
        nav().pop();
        await tester.pumpAndSettle();
      }

      // Tabs.
      expect(find.text(l.navToday), findsWidgets);
      await scrollThrough();
      for (final tab in [l.navWeek, l.navInsights, l.navSettings]) {
        await tester.tap(find.bySemanticsLabel(tab).last);
        await tester.pumpAndSettle();
        await scrollThrough();
      }
      expect(find.text(l.version), findsOneWidget);

      // Full-screen pages.
      await visit(const TimelineScreen(habitId: 'm'));
      await visit(const TimelineScreen(habitId: 'mo'));
      await visit(LogScreen(habitId: 'm', day: today));

      // Both habit types through all four steps.
      for (final type in [l.typeTick, l.typeMeasurable]) {
        nav().push(
          MaterialPageRoute<void>(builder: (_) => const NewHabitFlow()),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text(type));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l.continueButton));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextField).first, 'Walk');
        await tester.pumpAndSettle();
        await scrollThrough();
        await tester.tap(find.text(l.continueButton));
        await tester.pumpAndSettle();
        await scrollThrough();
        await tester.tap(find.text(l.continueButton));
        await tester.pumpAndSettle();
        await scrollThrough();
        expect(find.text(l.createHabit), findsOneWidget);
        nav().pop();
        await tester.pumpAndSettle();
      }
      noErrors();
      AppFonts.complexScript = false;
    });
  }

  testWidgets('the language can be changed in Settings', (tester) async {
    final phone = FakeReminderScheduler();
    final repo = await pumpApp(
      tester,
      habits: [tickHabit(name: 'Read')],
      reminders: phone,
    );
    expect(phone.language, 'en');
    await openTab(tester, 'Settings');
    await tapText(tester, 'Language');
    final list = find.byType(Scrollable).last;
    await tester.scrollUntilVisible(
      find.text('Deutsch'),
      120,
      scrollable: list,
    );
    await tester.tap(find.text('Deutsch'));
    await tester.pumpAndSettle();
    final de = lookupAppLocalizations(const Locale('de'));
    expect(find.text(de.language), findsOneWidget);
    expect(find.text('Deutsch'), findsOneWidget);
    expect(phone.language, 'de');
    expect(repo.loadSettings().language, 'de');
    expect((await reopenRepo()).loadSettings().language, 'de');

    settingsOf(tester).setLanguage(null);
    await tester.pumpAndSettle();
    expect(find.text('Same as phone'), findsOneWidget);
    expect(repo.loadSettings().language, isNull);
  });

  testWidgets('follows the phone, and falls back to English', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('fr', 'CA')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    final phone = FakeReminderScheduler();
    await pumpApp(tester, reminders: phone);
    final fr = lookupAppLocalizations(const Locale('fr'));
    expect(find.text(fr.noHabits), findsOneWidget);
    expect(phone.language, 'fr');
    tester.platformDispatcher.localesTestValue = const [Locale('xx')];
    await tester.pumpAndSettle();
    expect(find.text('No habits yet'), findsOneWidget);
  });
}
