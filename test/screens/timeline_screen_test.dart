import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Offset, TextField;
import 'package:neon_habit_tracker/l10n/l10n.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/screens/timeline_screen.dart';

import '../helpers.dart';

/// Opens the timeline for [name] from the Insights tab.
Future<void> openTimelineFor(WidgetTester tester, String name) async {
  await openTab(tester, 'Insights');
  if (label(name).evaluate().isNotEmpty) await tapLabel(tester, name);
  await tapLabel(tester, 'Open timeline');
  expect(find.byType(TimelineScreen), findsOneWidget);
}

Finder dayCell(DateTime d, String state) =>
    label('${en.longDateYear(d)}, $state');

Future<void> tapDay(WidgetTester tester, DateTime d, String state) async {
  final f = dayCell(d, state);
  if (f.evaluate().isEmpty) await scrollTo(tester, f);
  await tester.ensureVisible(f);
  await tester.tap(f);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows every month since the habit started', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(name: 'Piano', daysAgo: [1, 2, 3], createdAgo: 70),
      ],
    );
    await openTimelineFor(tester, 'Piano');
    expect(find.text('TIMELINE'), findsOneWidget);
    expect(find.text('November 2026'), findsOneWidget);
    expect(find.text('3 days'), findsNWidgets(2), reason: 'current and best');
    expect(find.text('3 done'), findsOneWidget);
    await scrollTo(tester, find.text('September 2026'));
    await scrollTo(tester, find.text('Habit started'));
    expect(find.text('August 2026'), findsNothing);
  });

  testWidgets('tapping a day marks it done, tapping again undoes it', (
    tester,
  ) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await openTimelineFor(tester, 'Piano');
    await tapDay(tester, ago(2), 'not done');
    expect(habitsOf(tester).state.byId('t')!.isDoneOn(ago(2)), isTrue);
    expect(dayCell(ago(2), 'done'), findsOneWidget);
    expect(find.text('1 done'), findsOneWidget);
    await tapDay(tester, ago(2), 'done');
    expect(habitsOf(tester).state.byId('t')!.isDoneOn(ago(2)), isFalse);
    expect(find.text('1 done'), findsNothing);
  });

  group('monthly goal met', () {
    Habit bills() => tickHabit(
      id: 'm',
      name: 'Pay bills',
      goal: GoalKind.monthly,
      monthlyDays: 1,
      daysAgo: [3],
    );

    testWidgets('every day of the month shows done for the month', (
      tester,
    ) async {
      await pumpApp(tester, habits: [bills()]);
      await openTimelineFor(tester, 'Pay bills');
      expect(dayCell(ago(3), 'done'), findsOneWidget);
      for (final d in [DateTime(2026, 11, 1), today, DateTime(2026, 11, 30)]) {
        expect(dayCell(d, 'done for November'), findsOneWidget, reason: '$d');
      }
    });

    testWidgets('a tap on a covered day logs nothing', (tester) async {
      await pumpApp(tester, habits: [bills()]);
      await openTimelineFor(tester, 'Pay bills');
      await tapDay(tester, ago(1), 'done for November');
      expect(habitsOf(tester).state.byId('m')!.log.keys, [dayKey(ago(3))]);
      expect(
        find.text('Pay bills is done for November. Logged 25 Nov.'),
        findsOneWidget,
      );
    });

    testWidgets('Mark done on the day menu still logs it', (tester) async {
      await pumpApp(tester, habits: [bills()]);
      await openTimelineFor(tester, 'Pay bills');
      final f = dayCell(ago(1), 'done for November');
      await tester.longPress(f);
      await tester.pumpAndSettle();
      await tapText(tester, 'Mark done');
      expect(habitsOf(tester).state.byId('m')!.isDoneOn(ago(1)), isTrue);
      expect(dayCell(ago(1), 'done'), findsOneWidget);
    });
  });

  testWidgets('future days cannot be marked', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await openTimelineFor(tester, 'Piano');
    await tester.tap(dayCell(addDays(today, 1), 'upcoming'));
    await tester.pumpAndSettle();
    expect(habitsOf(tester).state.byId('t')!.log, isEmpty);
  });

  testWidgets('completing a streak adds the milestone and celebrates', (
    tester,
  ) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(name: 'Piano', daysAgo: [1, 2, 3, 4, 5, 6]),
      ],
    );
    await openTimelineFor(tester, 'Piano');
    expect(find.text('7-Day Streak!'), findsNothing);
    await tapDay(tester, today, 'not done');
    expect(find.text('7-Day Streak! Keep it going.'), findsOneWidget);
    await scrollTo(tester, find.text('Best streak'));
    expect(find.text('7 days'), findsNWidgets(2));
    await scrollTo(tester, find.text('7-Day Streak!'));

    // Undo it: the milestone goes away again.
    await scrollTo(tester, dayCell(today, 'done'));
    await tapDay(tester, today, 'done');
    expect(find.text('7-Day Streak!'), findsNothing);
  });

  testWidgets('no snackbar when celebrations are off', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(name: 'Piano', daysAgo: [1, 2, 3, 4, 5, 6]),
      ],
    );
    settingsOf(tester).setCelebrations(false);
    await openTimelineFor(tester, 'Piano');
    await tapDay(tester, today, 'not done');
    expect(find.text('7-Day Streak! Keep it going.'), findsNothing);
  });

  testWidgets('measurable habits fill to their target on tap', (tester) async {
    await pumpApp(tester, habits: [measurableHabit(name: 'Run', target: 5)]);
    await openTimelineFor(tester, 'Run');
    expect(
      find.textContaining('Long-press for notes and values'),
      findsOneWidget,
    );
    await tapDay(tester, ago(1), 'not done');
    expect(habitsOf(tester).state.byId('m')!.valueOn(ago(1)), 5);
  });

  testWidgets('partly logged days are shown as partly done', (tester) async {
    await pumpApp(
      tester,
      habits: [
        measurableHabit(name: 'Run', target: 5, values: {1: 2}),
      ],
    );
    await openTimelineFor(tester, 'Run');
    expect(dayCell(ago(1), 'partly done'), findsOneWidget);
  });

  testWidgets('long-press to add, edit and remove a note', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await openTimelineFor(tester, 'Piano');
    await tester.longPress(dayCell(ago(1), 'not done'));
    await tester.pumpAndSettle();
    expect(find.text('Friday, 27 Nov 2026'), findsOneWidget);
    await tapText(tester, 'Add note');
    await tester.enterText(find.byType(TextField), 'Learned a new song');
    await tapText(tester, 'Save');
    expect(
      habitsOf(tester).state.byId('t')!.notes[dayKey(ago(1))],
      'Learned a new song',
    );
    expect(dayCell(ago(1), 'not done, has a note'), findsOneWidget);
    await scrollTo(tester, find.text('Learned a new song'));

    // Tap the note in the timeline to edit it.
    await tester.tap(label('Note: Learned a new song'));
    await tester.pumpAndSettle();
    expect(find.text('Edit note for 27 Nov'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Two new songs');
    await tapText(tester, 'Save');
    expect(find.text('Two new songs'), findsOneWidget);

    // Remove it from the day menu.
    final cell = dayCell(ago(1), 'not done, has a note');
    await scrollTo(tester, cell);
    await tester.longPress(cell);
    await tester.pumpAndSettle();
    expect(find.text('Edit note'), findsOneWidget);
    await tapText(tester, 'Remove note');
    expect(habitsOf(tester).state.byId('t')!.notes, isEmpty);
    expect(find.text('Two new songs'), findsNothing);
  });

  testWidgets('cancelling the note dialog changes nothing', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await openTimelineFor(tester, 'Piano');
    await tapLabel(tester, 'Add note for today');
    expect(find.text('Note for 28 Nov'), findsOneWidget);
    await tapText(tester, 'Cancel');
    expect(habitsOf(tester).state.byId('t')!.notes, isEmpty);
  });

  testWidgets('the Note button adds a note for today', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await openTimelineFor(tester, 'Piano');
    await tapLabel(tester, 'Add note for today');
    await tester.enterText(find.byType(TextField), 'Morning practice');
    await tapText(tester, 'Save');
    expect(
      habitsOf(tester).state.byId('t')!.notes[dayKey(today)],
      'Morning practice',
    );
    expect(dayCell(today, 'not done, has a note'), findsOneWidget);
  });

  testWidgets('day menu marks done and opens the value log', (tester) async {
    await pumpApp(tester, habits: [measurableHabit(name: 'Run', target: 5)]);
    await openTimelineFor(tester, 'Run');
    await tester.longPress(dayCell(ago(1), 'not done'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Mark done');
    expect(habitsOf(tester).state.byId('m')!.valueOn(ago(1)), 5);

    await tester.longPress(dayCell(ago(1), 'done'));
    await tester.pumpAndSettle();
    expect(find.text('Mark not done'), findsOneWidget);
    await tapText(tester, 'Log a value');
    expect(find.text('Save 5 km'), findsOneWidget);
    await tapLabel(tester, 'Back');
    expect(find.byType(TimelineScreen), findsOneWidget);
  });

  testWidgets('show earlier months lets you backfill', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano', createdAgo: 5)]);
    await openTimelineFor(tester, 'Piano');
    expect(find.text('October 2026'), findsNothing);
    await tester.drag(find.byType(TimelineScreen), const Offset(0, -2000));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show earlier months'));
    await tester.pumpAndSettle();
    await scrollTo(tester, find.text('August 2026'));
    final aug = DateTime(2026, 8, 10);
    await tapDay(tester, aug, 'not done');
    expect(habitsOf(tester).state.byId('t')!.isDoneOn(aug), isTrue);
    // The habit now starts in August.
    await scrollTo(tester, find.text('Habit started'));
    expect(find.textContaining('Aug 10'), findsOneWidget);
  });

  testWidgets('weekly habits show week streaks', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(
          name: 'Gym',
          goal: GoalKind.weekly,
          weeklyDays: 1,
          daysAgo: [0, 7],
        ),
      ],
    );
    await openTimelineFor(tester, 'Gym');
    expect(find.text('2 weeks'), findsNWidgets(2));
    await scrollTo(tester, find.text('2-Week Streak!'));
  });

  testWidgets('weeks can start on Sunday', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    settingsOf(tester).setWeekStartsMonday(false);
    await openTimelineFor(tester, 'Piano');
    final sun = tester.getTopLeft(find.text('Sun').first);
    final mon = tester.getTopLeft(find.text('Mon').first);
    expect(sun.dx, lessThan(mon.dx));
  });

  testWidgets('opens from the habit options sheet', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await longPressText(tester, 'Piano');
    await tapText(tester, 'Timeline');
    expect(find.byType(TimelineScreen), findsOneWidget);
    await tapLabel(tester, 'Back');
    expect(find.byType(TimelineScreen), findsNothing);
  });

  testWidgets('closes cleanly when the habit is deleted', (tester) async {
    await pumpApp(tester, habits: [tickHabit(name: 'Piano')]);
    await openTimelineFor(tester, 'Piano');
    habitsOf(tester).delete('t');
    await tester.pumpAndSettle();
    expect(find.text('Habit not found'), findsOneWidget);
  });
}
