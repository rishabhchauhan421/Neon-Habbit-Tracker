import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/data/habit_repository.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/widgets/neon.dart';

import '../helpers.dart';
import 'new_habit_flow_test.dart' show next, name, openFlow;

Habit reminded(String id, {int at = 20 * 60}) => Habit(
  id: id,
  name: 'Read $id',
  createdAt: ago(3),
  reminder: true,
  reminderMinutes: at,
);

/// Makes a tick-free default habit through the flow. Its reminder starts on.
Future<void> createHabit(WidgetTester tester, String habitName) async {
  await openFlow(tester);
  await next(tester);
  await name(tester, habitName);
  await next(tester);
  await next(tester);
  await tapText(tester, 'Create habit');
  await tester.pumpAndSettle();
}

/// The "Remind me" switch on the last step of the flow.
Future<void> toggleReminder(WidgetTester tester) async {
  await scrollTo(tester, find.byType(NeonSwitch));
  await tester.tap(find.byType(NeonSwitch));
  await tester.pumpAndSettle();
}

Future<void> openSettings(WidgetTester tester) async {
  await openTab(tester, 'Settings');
  await scrollTo(tester, find.text('Reminders'));
}

void main() {
  testWidgets('launch schedules saved reminders on the phone', (tester) async {
    final phone = FakeReminderScheduler();
    await pumpApp(tester, reminders: phone, habits: [reminded('a')]);
    expect(phone.scheduled.single.title, 'Read a');
    expect(phone.scheduled.single.first, DateTime(2026, 11, 28, 20));
    expect(remindersOf(tester).state.scheduled, 1);
  });

  testWidgets('creating a habit with a reminder asks and schedules it', (
    tester,
  ) async {
    final phone = FakeReminderScheduler(notifications: false);
    await pumpApp(tester, reminders: phone);
    expect(phone.calls, isNot(contains('requestNotifications')));

    await openFlow(tester);
    await next(tester);
    await name(tester, 'Stretch');
    await next(tester);
    await next(tester);
    await tapText(tester, 'Create habit');
    await tester.pumpAndSettle();

    expect(phone.calls, contains('requestNotifications'));
    // The flow's default days: Monday, Wednesday, Friday.
    expect(phone.scheduled.map((s) => s.weekday), [1, 3, 5]);
    expect(phone.scheduled.every((s) => s.title == 'Stretch'), isTrue);
  });

  testWidgets('ticking a habit off today skips today\'s reminder', (
    tester,
  ) async {
    final phone = FakeReminderScheduler();
    await pumpApp(tester, reminders: phone, habits: [reminded('a')]);
    habitsOf(tester).toggleTick('a', today);
    await tester.pumpAndSettle();
    expect(phone.scheduled.single.first, DateTime(2026, 11, 29, 20));
  });

  testWidgets('the Reminders switch cancels and restores them', (tester) async {
    final phone = FakeReminderScheduler();
    await pumpApp(tester, reminders: phone, habits: [reminded('a')]);
    await openSettings(tester);
    expect(find.text("Rings on this phone at each habit's time"), findsOne);

    final toggle = find.byType(NeonSwitch).first;
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(phone.scheduled, isEmpty);
    expect(find.text('Off for every habit'), findsOneWidget);

    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(phone.scheduled, hasLength(1));
  });

  testWidgets('blocked notifications show a fix that opens settings', (
    tester,
  ) async {
    final phone = FakeReminderScheduler(
      notifications: false,
      grantOnRequest: false,
    );
    await pumpApp(tester, reminders: phone, habits: [reminded('a')]);
    await openSettings(tester);
    expect(
      find.text('Notifications are blocked. Tap to allow.'),
      findsOneWidget,
    );
    await tapText(tester, 'Notifications are blocked. Tap to allow.');
    expect(phone.calls, contains('openSettings'));

    // The user allowed them in system settings and came back.
    phone.notifications = true;
    remindersOf(tester).refresh();
    await tester.pumpAndSettle();
    expect(find.text('Notifications are blocked. Tap to allow.'), findsNothing);
  });

  testWidgets('launch never asks, even with saved reminders', (tester) async {
    final phone = FakeReminderScheduler(
      notifications: false,
      exactAlarms: false,
    );
    await pumpApp(tester, reminders: phone, habits: [reminded('a')]);
    expect(phone.calls, isNot(contains('requestNotifications')));
    expect(find.text('Ring on time?'), findsNothing);
    expect(phone.scheduled, hasLength(1));
  });

  testWidgets('switching Remind me on in the flow asks right away', (
    tester,
  ) async {
    final phone = FakeReminderScheduler(notifications: false);
    await pumpApp(tester, reminders: phone);
    await openFlow(tester);
    await next(tester);
    await name(tester, 'Walk');
    await next(tester);
    await next(tester);
    await toggleReminder(tester); // off
    expect(phone.calls, isNot(contains('requestNotifications')));
    await toggleReminder(tester); // on again
    expect(phone.calls, contains('requestNotifications'));
    await toggleReminder(tester);
    await toggleReminder(tester);
    await tapText(tester, 'Create habit');
    await tester.pumpAndSettle();
    expect(phone.calls.where((c) => c == 'requestNotifications'), hasLength(1));
  });

  testWidgets('a habit saved with its reminder off asks nothing', (
    tester,
  ) async {
    final phone = FakeReminderScheduler(notifications: false);
    await pumpApp(tester, reminders: phone);
    await openFlow(tester);
    await next(tester);
    await name(tester, 'Walk');
    await next(tester);
    await next(tester);
    await toggleReminder(tester);
    await tapText(tester, 'Create habit');
    await tester.pumpAndSettle();
    expect(phone.calls, isNot(contains('requestNotifications')));
    expect(phone.scheduled, isEmpty);
  });

  testWidgets('editing a habit whose reminder was already on asks nothing', (
    tester,
  ) async {
    final phone = FakeReminderScheduler(notifications: false);
    await pumpApp(tester, reminders: phone, habits: [reminded('a')]);
    await longPressText(tester, 'Read a');
    await tapText(tester, 'Edit habit');
    await next(tester);
    await name(tester, 'Read more');
    await next(tester);
    await next(tester);
    await tapText(tester, 'Save changes');
    expect(habitsOf(tester).state.habits.single.name, 'Read more');
    expect(phone.calls, isNot(contains('requestNotifications')));
  });

  testWidgets('editing a habit to switch its reminder on asks', (tester) async {
    final phone = FakeReminderScheduler(notifications: false);
    final off = reminded('a').copyWith(reminder: false);
    await pumpApp(tester, reminders: phone, habits: [off]);
    await longPressText(tester, 'Read a');
    await tapText(tester, 'Edit habit');
    await next(tester);
    await next(tester);
    await next(tester);
    await toggleReminder(tester);
    expect(phone.calls, contains('requestNotifications'));
    await tapText(tester, 'Save changes');
    expect(phone.calls.where((c) => c == 'requestNotifications'), hasLength(1));
    expect(phone.scheduled, isNotEmpty);
  });

  testWidgets('turning the Settings switch on asks', (tester) async {
    final phone = FakeReminderScheduler(notifications: false);
    await pumpApp(tester, reminders: phone, habits: [reminded('a')]);
    await openSettings(tester);
    final toggle = find.byType(NeonSwitch).first;
    await tester.tap(toggle); // off: nothing asked
    await tester.pumpAndSettle();
    expect(phone.calls, isNot(contains('requestNotifications')));
    await tester.tap(toggle); // on
    await tester.pumpAndSettle();
    expect(phone.calls, contains('requestNotifications'));
    expect(phone.scheduled, hasLength(1));
  });

  testWidgets('exact alarms: asks once, and Allow opens the system page', (
    tester,
  ) async {
    final phone = FakeReminderScheduler(exactAlarms: false);
    final repo = await pumpApp(tester, reminders: phone);
    expect(find.text('Ring on time?'), findsNothing);
    await createHabit(tester, 'Read');
    expect(find.text('Ring on time?'), findsOneWidget);
    await tester.tap(find.text('Allow'));
    await tester.pumpAndSettle();
    expect(find.text('Ring on time?'), findsNothing);
    expect(phone.calls, contains('requestExactAlarms'));
    expect(phone.lastExact, isTrue);
    expect(repo.loadExactAlarmOffered(), isTrue);
  });

  testWidgets('exact alarms: Not now leaves a fix in Settings', (tester) async {
    final phone = FakeReminderScheduler(exactAlarms: false);
    await pumpApp(tester, reminders: phone);
    await createHabit(tester, 'Read');
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(phone.calls, isNot(contains('requestExactAlarms')));
    expect(phone.lastExact, isFalse);

    // A second reminder doesn't ask again.
    await createHabit(tester, 'Write');
    expect(find.text('Ring on time?'), findsNothing);

    await openSettings(tester);
    const fix = 'May arrive a few minutes late. Tap to ring on time.';
    expect(find.text(fix), findsOneWidget);
    await tapText(tester, fix);
    expect(phone.calls, contains('requestExactAlarms'));
    expect(phone.lastExact, isTrue);
    expect(find.text(fix), findsNothing);
  });

  testWidgets('no exact-alarm prompt once it was answered', (tester) async {
    final repo = await makeRepo(
      initial: {HabitRepository.kExactAlarmOffered: true},
    );
    await pumpApp(
      tester,
      repository: repo,
      reminders: FakeReminderScheduler(exactAlarms: false),
    );
    await createHabit(tester, 'Read');
    expect(find.text('Ring on time?'), findsNothing);
  });

  testWidgets('returning to the app refreshes reminders', (tester) async {
    final phone = FakeReminderScheduler();
    await pumpApp(tester, reminders: phone, habits: [reminded('a')]);
    final inits = phone.calls.where((c) => c == 'init').length;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(phone.calls.where((c) => c == 'init').length, inits + 1);
  });

  testWidgets('web and desktop show no reminder status', (tester) async {
    await pumpApp(tester, reminders: FakeReminderScheduler(maxPending: 0));
    await openSettings(tester);
    expect(find.text("Rings on this phone at each habit's time"), findsNothing);
    expect(remindersOf(tester).state.supported, isFalse);
  });
}
