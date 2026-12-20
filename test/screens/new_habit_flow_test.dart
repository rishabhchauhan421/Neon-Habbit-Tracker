import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/widgets/neon.dart';

import '../helpers.dart';

Future<void> openFlow(WidgetTester tester) async {
  await tapLabel(tester, 'Add a habit');
  expect(find.text('What are you tracking?'), findsOneWidget);
  expect(find.text('Step 1 of 4'), findsOneWidget);
}

Future<void> next(WidgetTester tester) => tapText(tester, 'Continue');

Future<void> name(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.pump();
}

/// Opens an icon tab in the "Make it yours" step.
Future<void> iconGroup(WidgetTester tester, String group) async {
  final chip = find.descendant(
    of: find.byKey(const ValueKey('icon-groups')),
    matching: find.text(group),
  );
  bool onScreen() =>
      chip.evaluate().isNotEmpty &&
      tester.getRect(chip).right < 380 &&
      tester.getRect(chip).left > 10;
  for (var i = 0; i < 30 && !onScreen(); i++) {
    // Scroll towards the chip (forward unless it is off the left edge).
    final back = chip.evaluate().isNotEmpty && tester.getRect(chip).left <= 10;
    await tester.drag(
      find.byKey(const ValueKey('icon-groups')),
      Offset(back ? 120 : -120, 0),
    );
    await tester.pump();
  }
  await tester.tap(chip);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('defaults create a daily measurable habit', (tester) async {
    await pumpApp(tester);
    await openFlow(tester);
    await next(tester);
    expect(find.text('Make it yours'), findsOneWidget);
    await name(tester, '  Morning run  ');
    await next(tester);
    expect(find.text('How do you measure it?'), findsOneWidget);
    await next(tester);
    expect(find.text('Where does it fit?'), findsOneWidget);
    await tapText(tester, 'Create habit');

    final h = habitsOf(tester).state.habits.single;
    expect(h.name, 'Morning run');
    expect(h.type, HabitType.measurable);
    expect(h.direction, HabitDirection.build);
    expect(h.unit, 'km');
    expect(h.target, isNull);
    expect(h.step, 0.5);
    expect(h.goal, GoalKind.daily);
    expect(h.category, 'Fitness');
    expect(h.reminder, isTrue);
    expect(h.reminderMinutes, 7 * 60);
    expect(h.reminderDays, everyElement(isTrue));
    expect(h.createdAt, today);
    expect(find.text('Morning run'), findsOneWidget);
  });

  testWidgets('tick habit asks "How often?" and skips units', (tester) async {
    await pumpApp(tester);
    await openFlow(tester);
    await tapLabel(tester, 'Tick. Done or not done, once a day');
    await next(tester);
    await name(tester, 'Meditate');
    await next(tester);
    expect(find.text('How often?'), findsOneWidget);
    expect(find.text('UNIT'), findsNothing);
    await next(tester);
    await tapText(tester, 'Create habit');
    final h = habitsOf(tester).state.habits.single;
    expect(h.type, HabitType.tick);
    expect(h.unit, '');
    expect(h.target, isNull);
    expect(h.step, 1);
  });

  testWidgets('a name is required to continue', (tester) async {
    await pumpApp(tester);
    await openFlow(tester);
    await next(tester);
    await next(tester);
    expect(find.text('Make it yours'), findsOneWidget);
    await name(tester, '   ');
    await next(tester);
    expect(find.text('Make it yours'), findsOneWidget);
    await name(tester, 'Read');
    await next(tester);
    expect(find.text('Step 3 of 4'), findsOneWidget);
  });

  testWidgets('quit direction explains relapses', (tester) async {
    await pumpApp(tester);
    await openFlow(tester);
    expect(find.textContaining('Every completed day'), findsOneWidget);
    await tapLabel(tester, 'Quit it');
    expect(find.textContaining('a relapse resets it'), findsOneWidget);
    await tapLabel(tester, 'Tick. Done or not done, once a day');
    await next(tester);
    await name(tester, 'No sugar');
    await next(tester);
    await next(tester);
    await tapText(tester, 'Create habit');
    expect(habitsOf(tester).state.habits.single.isQuit, isTrue);
  });

  testWidgets('icon and glow are saved', (tester) async {
    await pumpApp(tester);
    await openFlow(tester);
    await next(tester);
    await name(tester, 'Lift');
    await tapLabel(tester, 'Gym icon');
    await tapLabel(tester, 'Pink');
    await next(tester);
    await next(tester);
    await tapText(tester, 'Create habit');
    final h = habitsOf(tester).state.habits.single;
    expect(habitIcons[h.iconIndex].label, 'Gym');
    expect(h.colorIndex, 2);
  });

  group('icon picker', () {
    testWidgets('opens on Fitness with its icons', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      for (final i in habitIconsIn('Fitness')) {
        expect(label('${habitIcons[i].label} icon'), findsOneWidget);
      }
      expect(label('Travel icon'), findsNothing);
      final fitness = tester.widget<NeonChip>(
        find.ancestor(
          of: find.text('Fitness'),
          matching: find.byType(NeonChip),
        ),
      );
      expect(fitness.selected, isTrue);
    });

    testWidgets('a travel icon can be picked and is saved', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      await name(tester, 'Plan a trip');
      await iconGroup(tester, 'Travel');
      expect(label('Run icon'), findsNothing);
      for (final i in habitIconsIn('Travel')) {
        expect(label('${habitIcons[i].label} icon'), findsOneWidget);
      }
      await tapLabel(tester, 'Travel icon');
      await next(tester);
      await next(tester);
      await tapText(tester, 'Create habit');
      final h = habitsOf(tester).state.habits.single;
      expect(habitIcons[h.iconIndex].label, 'Travel');
      expect(h.icon, Icons.flight_takeoff_rounded);
    });

    testWidgets('switching tabs keeps the picked icon', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      await name(tester, 'Cook dinner');
      await iconGroup(tester, 'Food');
      await tapLabel(tester, 'Cook icon');
      await iconGroup(tester, 'Quit');
      expect(label('No smoking icon'), findsOneWidget);
      await next(tester);
      await next(tester);
      await tapText(tester, 'Create habit');
      final h = habitsOf(tester).state.habits.single;
      expect(habitIcons[h.iconIndex].label, 'Cook');
    });

    testWidgets('every tab shows its icons', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      for (final g in habitIconGroups) {
        await iconGroup(tester, g);
        for (final i in habitIconsIn(g)) {
          expect(label('${habitIcons[i].label} icon'), findsOneWidget);
        }
      }
    });

    testWidgets('editing opens on the tab of the habit\'s icon', (
      tester,
    ) async {
      final travel = habitIcons.indexWhere((i) => i.label == 'Luggage');
      await pumpApp(
        tester,
        habits: [
          tickHabit(id: 'trip', name: 'Pack').copyWith(iconIndex: travel),
        ],
      );
      await longPressText(tester, 'Pack');
      await tapText(tester, 'Edit habit');
      await next(tester);
      expect(label('Luggage icon'), findsOneWidget);
      expect(label('Run icon'), findsNothing);
      final box = tester.widget<NeonBox>(
        find
            .ancestor(of: label('Luggage icon'), matching: find.byType(NeonBox))
            .first,
      );
      expect(box.selected, isTrue);
      await next(tester);
      await next(tester);
      await tapText(tester, 'Save changes');
      expect(habitsOf(tester).state.habits.single.iconIndex, travel);
    });
  });

  group('tracking step', () {
    testWidgets('unit, target and step', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      await name(tester, 'Read');
      await next(tester);
      await tapLabel(tester, 'pages');
      await tester.enterText(find.byType(TextField), '20');
      await tester.pump();
      await next(tester);
      await tapText(tester, 'Create habit');
      final h = habitsOf(tester).state.habits.single;
      expect(h.unit, 'pages');
      expect(h.target, 20);
      expect(h.step, unitSteps['pages']);
    });

    testWidgets('a comma decimal target is understood', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      await name(tester, 'Swim');
      await next(tester);
      await tester.enterText(find.byType(TextField), '1,5');
      await next(tester);
      await tapText(tester, 'Create habit');
      expect(habitsOf(tester).state.habits.single.target, 1.5);
    });

    testWidgets('custom unit from the dialog', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      await name(tester, 'Pool');
      await next(tester);
      await scrollTo(tester, label('Custom unit'));
      await tapLabel(tester, 'Custom unit');
      expect(find.text('Custom unit'), findsOneWidget);
      await tester.enterText(find.byType(TextField).last, 'laps');
      await tapText(tester, 'Add');
      expect(label('laps'), findsOneWidget);
      await next(tester);
      await tapText(tester, 'Create habit');
      final h = habitsOf(tester).state.habits.single;
      expect(h.unit, 'laps');
      expect(h.step, 1);
    });

    testWidgets('cancelling the custom unit dialog changes nothing', (
      tester,
    ) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      await name(tester, 'Pool');
      await next(tester);
      await scrollTo(tester, label('Custom unit'));
      await tapLabel(tester, 'Custom unit');
      await tapText(tester, 'Cancel');
      await next(tester);
      await tapText(tester, 'Create habit');
      expect(habitsOf(tester).state.habits.single.unit, 'km');
    });

    testWidgets('weekly goal: 1 to 6 days', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      await name(tester, 'Gym');
      await next(tester);
      await scrollTo(tester, label('Weekly'));
      await tapLabel(tester, 'Weekly');
      await scrollTo(tester, label('More days per week'));
      expect(find.text('3'), findsOneWidget);
      for (var i = 0; i < 10; i++) {
        await tester.tap(label('More days per week'));
        await tester.pump();
      }
      expect(find.text('6'), findsOneWidget);
      for (var i = 0; i < 10; i++) {
        await tester.tap(label('Fewer days per week'));
        await tester.pump();
      }
      expect(find.text('1'), findsOneWidget);
      expect(find.text('day per week'), findsOneWidget);
      await tester.tap(label('More days per week'));
      await tester.pump();
      await next(tester);
      await tapText(tester, 'Create habit');
      final h = habitsOf(tester).state.habits.single;
      expect(h.goal, GoalKind.weekly);
      expect(h.weeklyDays, 2);
    });

    testWidgets('monthly goal: 1 to 28 days', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await tapLabel(tester, 'Tick. Done or not done, once a day');
      await next(tester);
      await name(tester, 'Call family');
      await next(tester);
      await tapLabel(tester, 'Monthly');
      expect(find.text('10'), findsOneWidget);
      expect(find.text('days per month'), findsOneWidget);
      expect(find.textContaining('10 days a month'), findsOneWidget);
      for (var i = 0; i < 25; i++) {
        await tester.tap(label('More days per month'));
        await tester.pump();
      }
      expect(find.text('28'), findsOneWidget);
      for (var i = 0; i < 24; i++) {
        await tester.tap(label('Fewer days per month'));
        await tester.pump();
      }
      expect(find.text('4'), findsOneWidget);
      await next(tester);
      await tapText(tester, 'Create habit');
      final h = habitsOf(tester).state.habits.single;
      expect(h.goal, GoalKind.monthly);
      expect(h.monthlyDays, 4);
      expect(h.goalDays, 4);
      expect(find.text('0 of 4 this month'), findsOneWidget);
    });

    testWidgets('weekly and monthly counts are kept separately', (
      tester,
    ) async {
      await pumpApp(tester);
      await openFlow(tester);
      await tapLabel(tester, 'Tick. Done or not done, once a day');
      await next(tester);
      await name(tester, 'X');
      await next(tester);
      await tapLabel(tester, 'Weekly');
      await tester.tap(label('More days per week'));
      await tester.pump();
      await tapLabel(tester, 'Monthly');
      expect(find.text('10'), findsOneWidget);
      await tapLabel(tester, 'Weekly');
      expect(find.text('4'), findsOneWidget);
      await tapLabel(tester, 'Every day');
      expect(label('More days per week'), findsNothing);
    });
  });

  group('category and reminder step', () {
    Future<void> toLastStep(WidgetTester tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      await name(tester, 'Habit');
      await next(tester);
      await next(tester);
      expect(find.text('Step 4 of 4'), findsOneWidget);
    }

    testWidgets('pick, unpick and create a category', (tester) async {
      await toLastStep(tester);
      await tapLabel(tester, 'Music');
      await tapText(tester, 'Create habit');
      expect(habitsOf(tester).state.habits.single.category, 'Music');
    });

    testWidgets('tapping the selected category clears it', (tester) async {
      await toLastStep(tester);
      await tapLabel(tester, 'Fitness');
      await tapText(tester, 'Create habit');
      expect(habitsOf(tester).state.habits.single.category, '');
    });

    testWidgets('new category from the dialog', (tester) async {
      await toLastStep(tester);
      await scrollTo(tester, label('New category'));
      await tapLabel(tester, 'New category');
      await tester.enterText(find.byType(TextField).last, 'Mindfulness');
      await tapText(tester, 'Add');
      await tapText(tester, 'Create habit');
      expect(habitsOf(tester).state.habits.single.category, 'Mindfulness');
    });

    testWidgets('reminder switch and days', (tester) async {
      await toLastStep(tester);
      await scrollTo(tester, label('Tuesday'));
      await tapLabel(tester, 'Tuesday');
      await tapLabel(tester, 'Monday');
      await tapText(tester, 'Create habit');
      final h = habitsOf(tester).state.habits.single;
      expect(h.reminder, isTrue);
      expect(h.reminderDays, [false, false, true, true, true, true, true]);
    });

    testWidgets('reminder can be turned off', (tester) async {
      await toLastStep(tester);
      await scrollTo(tester, find.byType(NeonSwitch));
      await tester.tap(find.byType(NeonSwitch));
      await tester.pumpAndSettle();
      expect(label('Monday'), findsNothing);
      await tapText(tester, 'Create habit');
      expect(habitsOf(tester).state.habits.single.reminder, isFalse);
    });
  });

  group('navigation', () {
    testWidgets('back goes to the previous step; close leaves', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      await tapLabel(tester, 'Back');
      expect(find.text('What are you tracking?'), findsOneWidget);
      await tapLabel(tester, 'Close');
      expect(find.text('No habits yet'), findsOneWidget);
      expect(habitsOf(tester).state.habits, isEmpty);
    });

    testWidgets('answers survive going back and forth', (tester) async {
      await pumpApp(tester);
      await openFlow(tester);
      await next(tester);
      await name(tester, 'Stretch');
      await next(tester);
      await tapLabel(tester, 'Back');
      expect(find.text('Stretch'), findsOneWidget);
    });
  });

  testWidgets('editing keeps the id and history', (tester) async {
    final original = tickHabit(
      id: 'keep',
      name: 'Piano',
      daysAgo: [0, 1, 2],
      category: 'Music',
    );
    await pumpApp(tester, habits: [original]);
    await longPressText(tester, 'Piano');
    await tapText(tester, 'Edit habit');
    expect(find.text('Step 1 of 4'), findsOneWidget);
    await next(tester);
    expect(find.text('Piano'), findsOneWidget);
    await name(tester, 'Piano scales');
    await next(tester);
    await tapLabel(tester, 'Monthly');
    await next(tester);
    await tapText(tester, 'Save changes');
    final h = habitsOf(tester).state.habits.single;
    expect(h.id, 'keep');
    expect(h.name, 'Piano scales');
    expect(h.goal, GoalKind.monthly);
    expect(h.category, 'Music');
    expect(h.log, original.log);
    expect(h.createdAt, original.createdAt);
    expect(find.text('Piano scales'), findsOneWidget);
  });
}
