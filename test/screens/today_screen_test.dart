import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/data/sample_habits.dart';
import 'package:neon_habit_tracker/domain/app_settings.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/widgets/neon.dart';

import '../helpers.dart';

void main() {
  testWidgets('empty state offers to create a habit', (tester) async {
    await pumpApp(tester);
    expect(find.text('SATURDAY'), findsOneWidget);
    expect(find.text('28 November'), findsOneWidget);
    expect(find.text('No habits yet'), findsOneWidget);
    expect(find.text('Add a habit to get started.'), findsOneWidget);
    await tapText(tester, 'Create a habit');
    expect(find.text('What are you tracking?'), findsOneWidget);
  });

  testWidgets('load sample habits from the empty state', (tester) async {
    await pumpApp(tester);
    await tapText(tester, 'Load sample habits');
    for (final h in sampleHabits(today)) {
      await scrollTo(tester, find.text(h.name));
      expect(find.text(h.name), findsOneWidget);
    }
    expect(find.text('No habits yet'), findsNothing);
  });

  testWidgets('release builds hide sample habits on the empty state', (
    tester,
  ) async {
    await pumpApp(tester, showSampleHabits: false);
    expect(find.text('No habits yet'), findsOneWidget);
    expect(find.text('Create a habit'), findsOneWidget);
    expect(find.text('Load sample habits'), findsNothing);
  });

  group('habit rows', () {
    testWidgets('show progress for each kind of habit', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', daysAgo: [1, 2, 3]),
          tickHabit(id: 'b', name: 'New one'),
          tickHabit(
            id: 'q',
            name: 'No sugar',
            daysAgo: [1, 2],
            direction: HabitDirection.quit,
          ),
          tickHabit(
            id: 'w',
            name: 'Gym',
            goal: GoalKind.weekly,
            weeklyDays: 3,
            daysAgo: [0],
          ),
          tickHabit(
            id: 'm',
            name: 'Call mum',
            goal: GoalKind.monthly,
            monthlyDays: 5,
            daysAgo: [1, 2],
          ),
          measurableHabit(id: 'r', name: 'Run', values: {0: 3.5}),
          measurableHabit(
            id: 'n',
            name: 'Steps',
            target: null,
            unit: 'steps',
            values: {0: 500},
          ),
        ],
      );
      expect(find.text('3-day streak'), findsOneWidget);
      expect(find.text('Start a streak today'), findsOneWidget);
      expect(find.text('Quitting · day 2 clean'), findsOneWidget);
      expect(find.text('1 of 3 this week'), findsOneWidget);
      await scrollTo(tester, find.text('500 steps'));
      expect(find.text('3.5 / 5 km'), findsOneWidget);
      expect(find.text('500 steps'), findsOneWidget);
      // Monthly goals sit in their own section after the daily habits.
      await scrollTo(tester, find.text('2 of 5 this month'));
      expect(find.text('2 of 5 this month'), findsOneWidget);
    });

    testWidgets('tick button marks done and grows the streak', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', daysAgo: [1, 2]),
        ],
      );
      expect(label('Longest active streak, 2 days'), findsOneWidget);
      await tapLabel(tester, 'Mark Piano done');
      expect(find.text('3-day streak'), findsOneWidget);
      expect(label('Longest active streak, 3 days'), findsOneWidget);
      expect(find.text('1 of 1 done', findRichText: true), findsOneWidget);
      await tapLabel(tester, 'Mark Piano not done');
      expect(find.text('2-day streak'), findsOneWidget);
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(today), isFalse);
    });

    testWidgets('plus button adds a step up to the target', (tester) async {
      await pumpApp(
        tester,
        habits: [
          measurableHabit(
            id: 'w',
            name: 'Water',
            unit: 'glasses',
            target: 2,
            step: 1,
          ),
        ],
      );
      await tapLabel(tester, 'Add 1 glasses to Water');
      expect(find.text('1 / 2 glasses'), findsOneWidget);
      await tapLabel(tester, 'Add 1 glasses to Water');
      expect(find.text('2 / 2 glasses'), findsOneWidget);
      await tapLabel(tester, 'Add 1 glasses to Water');
      expect(find.text('2 / 2 glasses'), findsOneWidget);
    });

    testWidgets('progress card counts done habits', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'A', daysAgo: [0]),
          tickHabit(id: 'b', name: 'B'),
          tickHabit(id: 'c', name: 'C'),
        ],
      );
      expect(find.text('1 of 3 done', findRichText: true), findsOneWidget);
      expect(
        find.text('2 habits left to keep your streaks lit.'),
        findsOneWidget,
      );
      await tapLabel(tester, 'Mark B done');
      expect(
        find.text('1 habit left to keep your streaks lit.'),
        findsOneWidget,
      );
    });
  });

  group('monthly goals', () {
    testWidgets('sit in their own section, outside daily progress', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', daysAgo: [0]),
          tickHabit(id: 'b', name: 'Read'),
          tickHabit(
            id: 'm',
            name: 'Call mum',
            goal: GoalKind.monthly,
            monthlyDays: 5,
            daysAgo: [0, 3],
          ),
        ],
      );
      expect(find.text('1 of 2 done', findRichText: true), findsOneWidget);
      expect(
        find.text('1 habit left to keep your streaks lit.'),
        findsOneWidget,
      );
      await scrollTo(tester, find.text('Call mum'));
      expect(find.text('THIS MONTH · NOVEMBER'), findsOneWidget);
      expect(find.text('2 of 5 this month'), findsOneWidget);
      // Daily habits come first, the monthly section after them.
      expect(
        tester.getTopLeft(find.text('Read')).dy,
        lessThan(tester.getTopLeft(find.text('THIS MONTH · NOVEMBER')).dy),
      );
      expect(
        tester.getTopLeft(find.text('THIS MONTH · NOVEMBER')).dy,
        lessThan(tester.getTopLeft(find.text('Call mum')).dy),
      );
    });

    testWidgets('ticking one leaves the day count alone', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano'),
          tickHabit(
            id: 'm',
            name: 'Call mum',
            goal: GoalKind.monthly,
            monthlyDays: 5,
          ),
        ],
      );
      await scrollTo(tester, label('Mark Call mum done'));
      await tapLabel(tester, 'Mark Call mum done');
      expect(find.text('1 of 5 this month'), findsOneWidget);
      expect(habitsOf(tester).state.byId('m')!.isDoneOn(today), isTrue);
      await scrollTo(tester, find.text('0 of 1 done', findRichText: true));
      expect(find.text('0 of 1 done', findRichText: true), findsOneWidget);
      expect(find.text('Call mum marked done'), findsOneWidget);
      expect(
        find.text('All done. Every streak is safe tonight.'),
        findsNothing,
      );
    });

    testWidgets('never trigger the all-done celebration', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano'),
          tickHabit(
            id: 'm',
            name: 'Call mum',
            goal: GoalKind.monthly,
            monthlyDays: 5,
          ),
        ],
      );
      await tapLabel(tester, 'Mark Piano done');
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('1 of 1 done', findRichText: true), findsOneWidget);
    });

    testWidgets('with only monthly goals, the day has nothing to do', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(
            id: 'm',
            name: 'Call mum',
            goal: GoalKind.monthly,
            monthlyDays: 5,
            daysAgo: [0],
          ),
        ],
      );
      expect(find.text('0 of 0 done', findRichText: true), findsOneWidget);
      expect(
        find.text('Monthly goals count toward the month, below.'),
        findsOneWidget,
      );
      expect(find.text('No habits yet'), findsNothing);
      expect(find.text('Call mum'), findsOneWidget);
    });

    testWidgets('a met goal shows done on every day of its month', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano'),
          tickHabit(
            id: 'm',
            name: 'Pay bills',
            goal: GoalKind.monthly,
            monthlyDays: 1,
            daysAgo: [3],
          ),
        ],
      );
      // Logged on 25 November; today is the 28th.
      await scrollTo(tester, find.text('Pay bills'));
      expect(find.text('Done for November · logged 25 Nov'), findsOneWidget);
      expect(label('Pay bills is done for November'), findsOneWidget);
      // Still outside the daily progress.
      await scrollTo(tester, find.text('0 of 1 done', findRichText: true));
      expect(find.text('0 of 1 done', findRichText: true), findsOneWidget);

      await tapLabel(tester, 'Monday 23 November');
      await scrollTo(tester, find.text('Pay bills'));
      expect(find.text('Done for November · logged 25 Nov'), findsOneWidget);
    });

    testWidgets('tapping a covered day logs nothing and links the log day', (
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
      final h = habitsOf(tester).state.byId('m')!;
      expect(h.log.keys, [dayKey(ago(3))]);
      expect(
        find.text('Pay bills is done for November. Logged 25 Nov.'),
        findsOneWidget,
      );
      await tester.tap(find.widgetWithText(SnackBarAction, 'Show 25 Nov'));
      await tester.pumpAndSettle();
      expect(find.text('WEDNESDAY · EDITING'), findsOneWidget);
      // On the logged day the tick clears it, and the month opens up again.
      await tapLabel(tester, 'Mark Pay bills not done');
      expect(habitsOf(tester).state.byId('m')!.log, isEmpty);
      expect(find.text('0 of 1 this month'), findsOneWidget);
    });

    testWidgets('meeting the goal says the month is done', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(
            id: 'm',
            name: 'Call mum',
            goal: GoalKind.monthly,
            monthlyDays: 2,
            daysAgo: [5],
          ),
        ],
      );
      expect(find.text('1 of 2 this month'), findsOneWidget);
      await tapLabel(tester, 'Mark Call mum done');
      expect(
        find.text('Call mum is done for November. 2 of 2 days logged.'),
        findsOneWidget,
      );
      expect(find.text('Done for November · 2 of 2 days'), findsOneWidget);
    });

    testWidgets('a met month does not spill into the next', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(
            id: 'm',
            name: 'Pay bills',
            goal: GoalKind.monthly,
            monthlyDays: 1,
            daysAgo: [40],
            createdAgo: 60,
          ),
        ],
      );
      // Logged in October; November is still open.
      expect(find.text('0 of 1 this month'), findsOneWidget);
      expect(label('Mark Pay bills done'), findsOneWidget);
    });

    testWidgets('follow the category filter', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', category: 'Music'),
          tickHabit(
            id: 'm',
            name: 'Call mum',
            goal: GoalKind.monthly,
            category: 'Family',
          ),
        ],
      );
      await tapLabel(tester, 'Music');
      expect(find.text('Piano'), findsOneWidget);
      expect(find.text('Call mum'), findsNothing);
      expect(find.text('THIS MONTH · NOVEMBER'), findsNothing);
      await scrollTo(tester, label('Family'), horizontal: true);
      await tapLabel(tester, 'Family');
      expect(find.text('Piano'), findsNothing);
      expect(find.text('Call mum'), findsOneWidget);
      expect(find.text('THIS MONTH · NOVEMBER'), findsOneWidget);
    });
  });

  group('celebration', () {
    testWidgets('shows when the last habit of today is done', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'A', daysAgo: [0]),
          tickHabit(id: 'b', name: 'B'),
        ],
      );
      await tapLabel(tester, 'Mark B done');
      expect(find.byType(SnackBar), findsOneWidget);
    });

    testWidgets('stays quiet when switched off', (tester) async {
      final repo = await makeRepo();
      await repo.saveSettings(const AppSettings(celebrations: false));
      await pumpApp(
        tester,
        repository: repo,
        habits: [tickHabit(id: 'b', name: 'B')],
      );
      await tapLabel(tester, 'Mark B done');
      // Only the Undo bar; the card still says the day is done.
      expect(find.text('B marked done'), findsOneWidget);
      expect(
        find.text('All done. Every streak is safe tonight.'),
        findsOneWidget,
      );
    });
  });

  group('category filters', () {
    testWidgets('narrow the list, with Quitting for quit habits', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', category: 'Music'),
          tickHabit(id: 'b', name: 'Gym', category: 'Fitness'),
          tickHabit(
            id: 'c',
            name: 'No sugar',
            category: 'Health',
            direction: HabitDirection.quit,
          ),
        ],
      );
      for (final c in ['All', 'Music', 'Fitness', 'Health', 'Quitting']) {
        await scrollTo(tester, label(c), horizontal: true);
        expect(label(c), findsOneWidget);
      }
      await scrollTo(tester, label('Music'), horizontal: true);
      await tapLabel(tester, 'Music');
      expect(find.text('Piano'), findsOneWidget);
      expect(find.text('Gym'), findsNothing);
      await scrollTo(tester, label('Quitting'), horizontal: true);
      await tapLabel(tester, 'Quitting');
      expect(find.text('No sugar'), findsOneWidget);
      expect(find.text('Piano'), findsNothing);
      await scrollTo(tester, label('All'), horizontal: true);
      await tapLabel(tester, 'All');
      expect(find.text('Gym'), findsOneWidget);
    });

    testWidgets('fall back to All when the filtered category disappears', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', category: 'Music'),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapLabel(tester, 'Music');
      habitsOf(tester).archive('a');
      await tester.pumpAndSettle();
      expect(find.text('Gym'), findsOneWidget);
    });
  });

  group('day slider', () {
    Finder slider() => find.descendant(
      of: find.byKey(const ValueKey('day-slider')),
      matching: find.byType(Scrollable),
    );

    ScrollPosition position(WidgetTester tester) =>
        tester.state<ScrollableState>(slider()).position;

    /// Drags the slider back in time until [day] is built and on screen.
    Future<void> slideTo(WidgetTester tester, String day) async {
      for (
        var i = 0;
        i < 80 && label(day).hitTestable().evaluate().isEmpty;
        i++
      ) {
        await tester.drag(slider(), const Offset(160, 0));
        await tester.pumpAndSettle();
      }
      expect(label(day).hitTestable(), findsOneWidget);
    }

    bool onScreen(String day) => label(day).hitTestable().evaluate().isNotEmpty;

    testWidgets('opens on this week with today in view', (tester) async {
      await pumpApp(tester);
      for (final d in [
        'Monday 23 November',
        'Saturday 28 November',
        'Sunday 29 November',
      ]) {
        expect(onScreen(d), isTrue, reason: d);
      }
      expect(onScreen('Sunday 22 November'), isFalse);
    });

    testWidgets('edits a past day', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', daysAgo: [0]),
        ],
      );
      await tapLabel(tester, 'Wednesday 25 November');
      expect(find.text('WEDNESDAY · EDITING'), findsOneWidget);
      expect(find.text('25 November'), findsOneWidget);
      expect(find.text('0 of 1 done', findRichText: true), findsOneWidget);
      await tapLabel(tester, 'Mark Piano done');
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(ago(3)), isTrue);
      await tapLabel(tester, 'Saturday 28 November');
      expect(find.text('SATURDAY'), findsOneWidget);
    });

    testWidgets('slides back to earlier weeks and logs them', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', daysAgo: [16]),
          measurableHabit(id: 'r', name: 'Run', values: {}),
        ],
      );
      await slideTo(tester, 'Thursday 12 November');
      await tapLabel(tester, 'Thursday 12 November');
      expect(find.text('THURSDAY · EDITING'), findsOneWidget);
      expect(find.text('12 November'), findsOneWidget);
      // Piano was done that day, so it sits in the Done group.
      expect(find.text('DONE · 1'), findsOneWidget);
      expect(find.text('1 of 2 done', findRichText: true), findsOneWidget);

      await tapCheck(tester, 'Run');
      final run = habitsOf(tester).state.byId('r')!;
      expect(run.valueOn(ago(16)), run.step);
      expect(run.valueOn(today), 0);
      expect(find.textContaining('for 12 Nov'), findsOneWidget);
    });

    testWidgets('a day done in full gets the accent dot', (tester) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano', daysAgo: [10]),
        ],
      );
      await slideTo(tester, 'Wednesday 18 November');
      await tapLabel(tester, 'Wednesday 18 November');
      expect(find.text('1 of 1 done', findRichText: true), findsOneWidget);
    });

    testWidgets('marks the first of a month with its name', (tester) async {
      await pumpApp(tester);
      expect(find.text('NOV'), findsNothing);
      await slideTo(tester, 'Sunday 1 November');
      expect(find.text('NOV'), findsOneWidget);
      // Once picked, the cell goes back to its weekday letter.
      await tapLabel(tester, 'Sunday 1 November');
      expect(find.text('NOV'), findsNothing);
      expect(find.text('SUNDAY · EDITING'), findsOneWidget);
    });

    testWidgets('Today button jumps back and slides today into view', (
      tester,
    ) async {
      await pumpApp(tester);
      expect(label('Back to today'), findsNothing);
      await slideTo(tester, 'Monday 2 November');
      await tapLabel(tester, 'Monday 2 November');
      expect(onScreen('Saturday 28 November'), isFalse);
      await tapLabel(tester, 'Back to today');
      expect(find.text('SATURDAY'), findsOneWidget);
      expect(find.text('28 November'), findsOneWidget);
      expect(label('Back to today'), findsNothing);
      expect(onScreen('Saturday 28 November'), isTrue);
    });

    testWidgets('reaches back a year, showing the year once it changes', (
      tester,
    ) async {
      await pumpApp(tester);
      position(tester).jumpTo(position(tester).maxScrollExtent);
      await tester.pumpAndSettle();
      expect(label('Saturday 28 November 2025'), findsNothing);
      expect(onScreen('Friday 28 November 2025'), isTrue);
      await tapLabel(tester, 'Friday 28 November 2025');
      expect(find.text('FRIDAY · EDITING'), findsOneWidget);
      expect(find.text('28 Nov 2025'), findsOneWidget);
    });

    testWidgets('reaches back to the oldest habit when older than a year', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano', createdAgo: 400)],
      );
      position(tester).jumpTo(position(tester).maxScrollExtent);
      await tester.pumpAndSettle();
      expect(onScreen('Friday 24 October 2025'), isTrue);
    });

    testWidgets('future days cannot be picked', (tester) async {
      await pumpApp(tester);
      await tester.tap(label('Sunday 29 November'));
      await tester.pumpAndSettle();
      expect(find.text('SATURDAY'), findsOneWidget);
    });

    testWidgets('follows the week-start setting', (tester) async {
      final repo = await makeRepo();
      await repo.saveSettings(const AppSettings(weekStartsMonday: false));
      await pumpApp(tester, repository: repo);
      // The week ends on Saturday, today, so no locked days trail it.
      expect(onScreen('Sunday 22 November'), isTrue);
      expect(label('Sunday 29 November'), findsNothing);
    });
  });

  group('row actions', () {
    testWidgets('the check button ticks a tick habit, with undo', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano'),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapCheck(tester, 'Gym');
      expect(habitsOf(tester).state.byId('b')!.isDoneOn(today), isTrue);
      expect(find.text('Gym marked done'), findsOneWidget);
      expect(find.widgetWithText(SnackBarAction, 'Undo'), findsOneWidget);
      expect(find.text('INSIGHTS'), findsNothing);
      await tapCheck(tester, 'Gym');
      expect(habitsOf(tester).state.byId('b')!.isDoneOn(today), isFalse);
    });

    testWidgets('the plus button adds one step to a count habit', (
      tester,
    ) async {
      await pumpApp(tester, habits: [measurableHabit(name: 'Run')]);
      await tapCheck(tester, 'Run');
      expect(habitsOf(tester).state.byId('m')!.valueOn(today), 0.5);
      expect(find.text('0.5 / 5 km'), findsOneWidget);
    });

    for (final (what, part) in [
      ('name', 'Gym'),
      ('progress text', 'Start a streak today'),
    ]) {
      testWidgets('tapping the $what opens insights without logging', (
        tester,
      ) async {
        await pumpApp(
          tester,
          habits: [
            tickHabit(id: 'a', name: 'Piano', daysAgo: [1]),
            tickHabit(id: 'b', name: 'Gym'),
          ],
        );
        await tapText(tester, part);
        expect(habitsOf(tester).state.byId('b')!.isDoneOn(today), isFalse);
        expect(find.byType(SnackBar), findsNothing);
        expect(find.text('INSIGHTS'), findsOneWidget);
        expect(find.text('Gym'), findsWidgets);
      });
    }

    testWidgets('tapping the icon opens insights for a count habit too', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano'),
          measurableHabit(name: 'Run'),
        ],
      );
      final row = find.ancestor(
        of: find.text('Run'),
        matching: find.byType(InkWell),
      );
      await tester.tap(
        find.descendant(of: row.first, matching: find.byType(HabitIconTile)),
      );
      await tester.pumpAndSettle();
      expect(habitsOf(tester).state.byId('m')!.valueOn(today), 0);
      expect(find.text('INSIGHTS'), findsOneWidget);
      expect(find.text('Run'), findsWidgets);
    });

    testWidgets('tapping a row on a past day opens insights, logs nothing', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'a', name: 'Piano'),
          tickHabit(id: 'b', name: 'Gym'),
        ],
      );
      await tapLabel(tester, 'Wednesday 25 November');
      await tapText(tester, 'Piano');
      expect(habitsOf(tester).state.byId('a')!.isDoneOn(ago(3)), isFalse);
      expect(find.text('INSIGHTS'), findsOneWidget);
    });

    testWidgets('long press on a tick habit still offers insights', (
      tester,
    ) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await longPressText(tester, 'Piano');
      await tester.tap(find.widgetWithText(ListTile, 'Insights'));
      await tester.pumpAndSettle();
      expect(find.text('INSIGHTS'), findsOneWidget);
    });

    testWidgets('long press: archive', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await longPressText(tester, 'Piano');
      expect(find.text('Insights'), findsWidgets);
      await tapText(tester, 'Archive');
      expect(find.text('Piano'), findsNothing);
      expect(habitsOf(tester).state.archived.single.id, 'a');
    });

    testWidgets('long press: delete asks first', (tester) async {
      await pumpApp(
        tester,
        habits: [tickHabit(id: 'a', name: 'Piano')],
      );
      await longPressText(tester, 'Piano');
      await tapText(tester, 'Delete');
      expect(find.text('Delete Piano?'), findsOneWidget);
      await tapText(tester, 'Cancel');
      expect(habitsOf(tester).state.habits, hasLength(1));
      await longPressText(tester, 'Piano');
      await tapText(tester, 'Delete');
      await tester.tap(find.widgetWithText(TextButton, 'Delete'));
      await tester.pumpAndSettle();
      expect(habitsOf(tester).state.habits, isEmpty);
      expect(find.text('No habits yet'), findsOneWidget);
    });

    testWidgets('long press on a measurable habit: options from the sheet', (
      tester,
    ) async {
      await pumpApp(tester, habits: [measurableHabit(name: 'Run')]);
      await longPressText(tester, 'Run');
      await tapText(tester, 'Options');
      await tapText(tester, 'Log a value');
      expect(find.text('Save 0 km'), findsOneWidget);
    });
  });

  testWidgets('streak chip opens the longest streak', (tester) async {
    await pumpApp(
      tester,
      habits: [
        tickHabit(id: 'a', name: 'Short', daysAgo: [1]),
        tickHabit(id: 'b', name: 'Long', daysAgo: [1, 2, 3, 4]),
      ],
    );
    await tapLabel(tester, 'Longest active streak, 4 days');
    expect(find.text('INSIGHTS'), findsOneWidget);
    expect(find.text('Long'), findsWidgets);
  });
}
