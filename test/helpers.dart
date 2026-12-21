import 'dart:ui' show Locale, Size;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart'
    show AxisDirection, Offset, Scrollable;
import 'package:neon_habit_tracker/backup/cloud_backup_service.dart';
import 'package:neon_habit_tracker/l10n/l10n.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/state/backup_cubit.dart';
import 'package:neon_habit_tracker/main.dart';
import 'package:neon_habit_tracker/screens/home_shell.dart';
import 'package:neon_habit_tracker/state/habits_cubit.dart';
import 'package:neon_habit_tracker/state/reminders_cubit.dart';
import 'package:neon_habit_tracker/state/settings_cubit.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/data/habit_repository.dart';
import 'package:neon_habit_tracker/state/app_clock.dart';
import 'package:neon_habit_tracker/theme.dart';
import 'package:neon_habit_tracker/widgets/neon.dart' show CircleIconButton;
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_app_updater.dart';
import 'fake_backup_service.dart';
import 'fake_reminder_scheduler.dart';

export 'fake_app_updater.dart';
export 'fake_backup_service.dart';
export 'fake_reminder_scheduler.dart';

/// The app's English text.
final en = lookupAppLocalizations(const Locale('en'));

/// Saturday 28 November 2026, the "today" used across the tests.
final today = DateTime(2026, 11, 28);

DateTime ago(int n) => addDays(today, -n);

/// A repository over empty (or [initial]) saved preferences.
Future<HabitRepository> makeRepo({
  Map<String, Object> initial = const {},
}) async {
  SharedPreferences.setMockInitialValues(initial);
  return HabitRepository(await SharedPreferences.getInstance());
}

/// A second repository over the same saved preferences (an app restart).
Future<HabitRepository> reopenRepo() async =>
    HabitRepository(await SharedPreferences.getInstance());

/// Frozen at 9 AM on [today].
final fixedClock = AppClock(() => DateTime(2026, 11, 28, 9));

/// A tick habit done on each of [daysAgo].
Habit tickHabit({
  String id = 't',
  String name = 'Tick',
  List<int> daysAgo = const [],
  int createdAgo = 30,
  GoalKind goal = GoalKind.daily,
  int weeklyDays = 3,
  int monthlyDays = 10,
  HabitDirection direction = HabitDirection.build,
  String category = '',
}) {
  return Habit(
    id: id,
    name: name,
    createdAt: ago(createdAgo),
    goal: goal,
    weeklyDays: weeklyDays,
    monthlyDays: monthlyDays,
    direction: direction,
    category: category,
    log: {for (final n in daysAgo) dayKey(ago(n)): 1},
  );
}

/// A tick habit done on each of the given dates.
Habit tickOn(
  List<DateTime> dates, {
  GoalKind goal = GoalKind.daily,
  int goalDays = 3,
  DateTime? created,
}) {
  return Habit(
    id: 'd',
    name: 'Dated',
    createdAt:
        created ?? dates.fold<DateTime>(today, (m, d) => d.isBefore(m) ? d : m),
    goal: goal,
    weeklyDays: goalDays,
    monthlyDays: goalDays,
    log: {for (final d in dates) dayKey(d): 1},
  );
}

Habit measurableHabit({
  String id = 'm',
  String name = 'Run',
  double? target = 5,
  double step = 0.5,
  String unit = 'km',
  Map<int, double> values = const {},
  GoalKind goal = GoalKind.daily,
}) {
  return Habit(
    id: id,
    name: name,
    createdAt: ago(30),
    type: HabitType.measurable,
    unit: unit,
    target: target,
    step: step,
    goal: goal,
    log: {for (final e in values.entries) dayKey(ago(e.key)): e.value},
  );
}

/// Pumps the whole app at phone size.
Future<HabitRepository> pumpApp(
  WidgetTester tester, {
  HabitRepository? repository,
  List<Habit> habits = const [],
  CloudBackupService? backup,
  FakeReminderScheduler? reminders,
  FakeAppUpdater? updater,
  AppClock? clock,
  bool showSampleHabits = true,
}) async {
  final repo = repository ?? await makeRepo();
  if (habits.isNotEmpty) await repo.saveHabits(habits);
  AppFonts.useGoogleFonts = false;
  tester.view.physicalSize = const Size(390 * 3, 844 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    NeonHabitApp(
      repository: repo,
      clock: clock ?? fixedClock,
      backupService: backup ?? FakeBackupService(),
      reminderScheduler: reminders ?? FakeReminderScheduler(),
      appUpdater: updater ?? FakeAppUpdater(),
      showSampleHabits: showSampleHabits,
    ),
  );
  await tester.pumpAndSettle();
  return repo;
}

Finder label(String text) => find.bySemanticsLabel(text);

Future<void> tapLabel(WidgetTester tester, String text) async {
  await tester.tap(label(text));
  await tester.pumpAndSettle();
}

/// Taps the check (or +) button on [habit]'s Today row: the only part of
/// the row that logs.
Future<void> tapCheck(WidgetTester tester, String habit) async {
  final name = RegExp('\\b${RegExp.escape(habit)}\\b');
  final button = find.byWidgetPredicate(
    (w) => w is CircleIconButton && name.hasMatch(w.label),
  );
  await tester.ensureVisible(button.first);
  await tester.tap(button.first);
  await tester.pumpAndSettle();
}

Future<void> tapText(WidgetTester tester, String text) async {
  if (find.text(text).evaluate().isEmpty) {
    await scrollTo(tester, find.text(text));
  }
  await tester.ensureVisible(find.text(text).first);
  await tester.tap(find.text(text).first);
  await tester.pumpAndSettle();
}

/// The app's cubits, read from the widget tree.
HabitsCubit habitsOf(WidgetTester tester) => tester
    .element(find.byType(HomeShell, skipOffstage: false))
    .read<HabitsCubit>();

BackupCubit backupOf(WidgetTester tester) => tester
    .element(find.byType(HomeShell, skipOffstage: false))
    .read<BackupCubit>();

RemindersCubit remindersOf(WidgetTester tester) => tester
    .element(find.byType(HomeShell, skipOffstage: false))
    .read<RemindersCubit>();

SettingsCubit settingsOf(WidgetTester tester) => tester
    .element(find.byType(HomeShell, skipOffstage: false))
    .read<SettingsCubit>();

Future<void> openTab(WidgetTester tester, String name) =>
    tapLabel(tester, name);

Future<void> longPressText(WidgetTester tester, String text) async {
  await tester.longPress(find.text(text).first);
  await tester.pumpAndSettle();
}

/// Scrolls the page (or, with [horizontal], the first sideways list) until
/// [finder] is built and on screen. Tries forward first, then back.
Future<void> scrollTo(
  WidgetTester tester,
  Finder finder, {
  bool horizontal = false,
}) async {
  final scrollable = find
      .byWidgetPredicate(
        (w) =>
            w is Scrollable &&
            w.axisDirection ==
                (horizontal ? AxisDirection.right : AxisDirection.down),
      )
      .first;
  final step = horizontal ? const Offset(-120, 0) : const Offset(0, -120);
  for (final dir in [1.0, -1.0]) {
    for (var i = 0; i < 60 && finder.evaluate().isEmpty; i++) {
      await tester.drag(scrollable, step * dir);
      await tester.pump();
    }
    if (finder.evaluate().isNotEmpty) break;
  }
  await tester.ensureVisible(finder.first);
  await tester.pumpAndSettle();
}
