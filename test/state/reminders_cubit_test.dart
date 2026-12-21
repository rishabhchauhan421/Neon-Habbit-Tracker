import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/l10n/l10n.dart';
import 'package:neon_habit_tracker/data/habit_repository.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/reminders/reminder_scheduler.dart';
import 'package:neon_habit_tracker/state/app_clock.dart';
import 'package:neon_habit_tracker/state/habits_cubit.dart';
import 'package:neon_habit_tracker/state/reminders_cubit.dart';
import 'package:neon_habit_tracker/state/settings_cubit.dart';

import '../helpers.dart';

Habit withReminder(String id, {int at = 20 * 60, bool reminder = true}) =>
    Habit(
      id: id,
      name: 'Habit $id',
      createdAt: ago(5),
      reminder: reminder,
      reminderMinutes: at,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HabitRepository repo;
  late HabitsCubit habits;
  late SettingsCubit settings;
  late FakeReminderScheduler phone;
  late RemindersCubit cubit;
  var clockNow = DateTime(2026, 11, 28, 9);

  Future<void> setUpWith(
    List<Habit> saved, {
    FakeReminderScheduler? scheduler,
    Map<String, Object> prefs = const {},
  }) async {
    repo = await makeRepo(initial: prefs);
    await repo.saveHabits(saved);
    habits = HabitsCubit(repo);
    settings = SettingsCubit(repo);
    phone = scheduler ?? FakeReminderScheduler();
    cubit = RemindersCubit(
      scheduler: phone,
      repository: repo,
      habits: habits,
      settings: settings,
      clock: AppClock(() => clockNow),
    );
    addTearDown(() async {
      await cubit.close();
      await habits.close();
      await settings.close();
    });
  }

  /// Lets stream listeners and the sync they start finish.
  Future<void> settle() async {
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  setUp(() => clockNow = DateTime(2026, 11, 28, 9));

  test('start schedules every habit with a reminder', () async {
    await setUpWith([withReminder('a'), withReminder('b', reminder: false)]);
    await cubit.start();
    expect(phone.calls.take(2), ['init', 'check']);
    expect(phone.scheduled.map((s) => s.habitId), ['a']);
    expect(phone.lastExact, isTrue);
    expect(cubit.state.scheduled, 1);
    expect(cubit.state.permissions.canNotify, isTrue);
    expect(cubit.state.blocked, isFalse);
    expect(cubit.state.inexact, isFalse);
  });

  test('start runs once', () async {
    await setUpWith([withReminder('a')]);
    await cubit.start();
    await cubit.start();
    expect(phone.calls.where((c) => c == 'init'), hasLength(1));
  });

  test('adding, editing and deleting habits reschedules', () async {
    await setUpWith(const []);
    await cubit.start();
    expect(phone.scheduled, isEmpty);

    habits.add(withReminder('a', at: 21 * 60));
    await settle();
    expect(phone.scheduled.single.hour, 21);

    habits.save(withReminder('a', at: 6 * 60 + 30));
    await settle();
    expect(phone.scheduled.single.hour, 6);
    expect(phone.scheduled.single.minute, 30);

    habits.archive('a');
    await settle();
    expect(phone.scheduled, isEmpty);

    habits.archive('a', archived: false);
    await settle();
    expect(phone.scheduled, hasLength(1));

    habits.delete('a');
    await settle();
    expect(phone.scheduled, isEmpty);
    expect(cubit.state.scheduled, 0);
  });

  test('ticking today off moves the first reminder to tomorrow', () async {
    await setUpWith([withReminder('a', at: 20 * 60)]);
    await cubit.start();
    expect(phone.scheduled.single.first, DateTime(2026, 11, 28, 20));
    habits.toggleTick('a', today);
    await settle();
    expect(phone.scheduled.single.first, DateTime(2026, 11, 29, 20));
    habits.toggleTick('a', today);
    await settle();
    expect(phone.scheduled.single.first, DateTime(2026, 11, 28, 20));
  });

  test('the Reminders setting turns every reminder off and on', () async {
    await setUpWith([withReminder('a')]);
    await cubit.start();
    settings.setReminders(false);
    await settle();
    expect(phone.scheduled, isEmpty);
    settings.setReminders(true);
    await settle();
    expect(phone.scheduled, hasLength(1));
  });

  test('other settings changes do not reschedule', () async {
    await setUpWith([withReminder('a')]);
    await cubit.start();
    final before = phone.syncs;
    settings.setAccent(2);
    settings.setCelebrations(false);
    await settle();
    expect(phone.syncs, before);
  });

  test('nothing is asked at launch, even with saved reminders', () async {
    await setUpWith(
      [withReminder('a')],
      scheduler: FakeReminderScheduler(
        notifications: false,
        exactAlarms: false,
      ),
    );
    await cubit.start();
    habits.add(withReminder('b'));
    await settle();
    expect(phone.calls, isNot(contains('requestNotifications')));
    expect(cubit.state.offerExactAlarms, isFalse);
    expect(cubit.state.blocked, isTrue);
    // Still scheduled, so they ring as soon as notifications are allowed.
    expect(phone.scheduled, hasLength(2));
  });

  test('switching a reminder on asks for notifications', () async {
    await setUpWith(
      const [],
      scheduler: FakeReminderScheduler(notifications: false),
    );
    await cubit.start();
    habits.add(withReminder('a'));
    await cubit.reminderTurnedOn();
    expect(phone.calls, contains('requestNotifications'));
    expect(cubit.state.blocked, isFalse);
    expect(phone.scheduled, hasLength(1));
  });

  test('switching on with permission already granted asks nothing', () async {
    await setUpWith(const []);
    await cubit.start();
    await cubit.reminderTurnedOn();
    expect(phone.calls, isNot(contains('requestNotifications')));
    expect(cubit.state.offerExactAlarms, isFalse);
  });

  test('declined: no exact-alarm offer, no settings page', () async {
    await setUpWith(
      const [],
      scheduler: FakeReminderScheduler(
        notifications: false,
        exactAlarms: false,
        grantOnRequest: false,
      ),
    );
    await cubit.start();
    await cubit.reminderTurnedOn();
    expect(phone.calls, isNot(contains('openSettings')));
    expect(cubit.state.offerExactAlarms, isFalse);
    expect(cubit.state.blocked, isTrue);
  });

  test('a failing prompt still syncs', () async {
    await setUpWith([withReminder('a')], scheduler: _FailingRequest());
    await cubit.start();
    final before = phone.syncs;
    await cubit.reminderTurnedOn();
    expect(phone.syncs, before + 1);
  });

  test(
    'allowNotifications opens settings when the prompt is refused',
    () async {
      await setUpWith(
        const [],
        scheduler: FakeReminderScheduler(
          notifications: false,
          grantOnRequest: false,
        ),
      );
      await cubit.start();
      await cubit.allowNotifications();
      expect(
        phone.calls,
        containsAllInOrder(['requestNotifications', 'openSettings']),
      );
      expect(cubit.state.blocked, isTrue);
    },
  );

  test('allowNotifications skips settings when the prompt grants', () async {
    await setUpWith(
      const [],
      scheduler: FakeReminderScheduler(notifications: false),
    );
    await cubit.start();
    await cubit.allowNotifications();
    expect(phone.calls, isNot(contains('openSettings')));
    expect(cubit.state.blocked, isFalse);
  });

  test('without exact alarms schedules inexact and offers once', () async {
    await setUpWith([
      withReminder('a'),
    ], scheduler: FakeReminderScheduler(exactAlarms: false));
    await cubit.start();
    expect(phone.lastExact, isFalse);
    expect(cubit.state.inexact, isTrue);
    expect(cubit.state.offerExactAlarms, isFalse);

    await cubit.reminderTurnedOn();
    expect(cubit.state.offerExactAlarms, isTrue);

    await cubit.dismissExactAlarmOffer();
    expect(cubit.state.offerExactAlarms, isFalse);
    expect(repo.loadExactAlarmOffered(), isTrue);

    await cubit.reminderTurnedOn();
    expect(cubit.state.offerExactAlarms, isFalse);
  });

  test('no exact-alarm offer once it was shown before', () async {
    await setUpWith(
      [withReminder('a')],
      scheduler: FakeReminderScheduler(exactAlarms: false),
      prefs: {HabitRepository.kExactAlarmOffered: true},
    );
    await cubit.start();
    await cubit.reminderTurnedOn();
    expect(cubit.state.offerExactAlarms, isFalse);
    expect(cubit.state.inexact, isTrue);
  });

  test('allowExactAlarms switches to exact scheduling', () async {
    await setUpWith([
      withReminder('a'),
    ], scheduler: FakeReminderScheduler(exactAlarms: false));
    await cubit.start();
    await cubit.allowExactAlarms();
    expect(phone.calls, contains('requestExactAlarms'));
    expect(phone.lastExact, isTrue);
    expect(cubit.state.inexact, isFalse);
    expect(cubit.state.offerExactAlarms, isFalse);
    expect(repo.loadExactAlarmOffered(), isTrue);
  });

  test('refresh picks up a new day and new permissions', () async {
    await setUpWith([withReminder('a', at: 20 * 60)]);
    await cubit.start();
    habits.toggleTick('a', today);
    await settle();
    expect(phone.scheduled.single.first, DateTime(2026, 11, 29, 20));

    // Next morning: the app comes back, permissions were revoked.
    clockNow = DateTime(2026, 11, 29, 8);
    phone.exactAlarms = false;
    await cubit.refresh();
    expect(phone.calls.where((c) => c == 'init'), hasLength(2));
    expect(phone.scheduled.single.first, DateTime(2026, 11, 29, 20));
    expect(phone.lastExact, isFalse);
    expect(cubit.state.inexact, isTrue);
  });

  test('changes during a sync are folded into one more pass', () async {
    await setUpWith(const []);
    await cubit.start();
    final before = phone.syncs;
    habits.add(withReminder('a'));
    habits.add(withReminder('b'));
    habits.add(withReminder('c'));
    await settle();
    expect(phone.scheduled, hasLength(3));
    expect(phone.syncs - before, 1);
  });

  test('a failed sync is logged and the next one works', () async {
    await setUpWith([withReminder('a')]);
    phone.failSync = StateError('alarm service down');
    await cubit.start();
    expect(phone.scheduled, isEmpty);
    await cubit.sync();
    expect(phone.scheduled, hasLength(1));
  });

  test('a failing init still lets reminders sync', () async {
    final failing = _FailingInit();
    await setUpWith([withReminder('a')], scheduler: failing);
    await cubit.start();
    expect(failing.scheduled, hasLength(1));
    await cubit.refresh();
    expect(failing.syncs, 2);
  });

  test('the platform limit caps what is scheduled', () async {
    await setUpWith([
      for (var i = 0; i < 5; i++) withReminder('$i'),
    ], scheduler: FakeReminderScheduler(maxPending: 3));
    await cubit.start();
    expect(phone.scheduled, hasLength(3));
    expect(cubit.state.scheduled, 3);
  });

  test('unsupported platforms do nothing', () async {
    repo = await makeRepo();
    habits = HabitsCubit(repo);
    settings = SettingsCubit(repo);
    final c = RemindersCubit(
      scheduler: const UnsupportedReminderScheduler(),
      repository: repo,
      habits: habits,
      settings: settings,
      clock: fixedClock,
    );
    expect(c.state.supported, isFalse);
    await c.start();
    await c.reminderTurnedOn();
    await c.refresh();
    await c.sync();
    expect(c.state.blocked, isFalse);
    expect(c.state.inexact, isFalse);
    await c.close();
    await habits.close();
    await settings.close();
  });

  test('closing stops listening', () async {
    await setUpWith(const []);
    await cubit.start();
    await cubit.close();
    final before = phone.syncs;
    habits.add(withReminder('a'));
    await settle();
    expect(phone.syncs, before);
    await cubit.sync();
    await cubit.refresh();
    await cubit.reminderTurnedOn();
  });

  group('UnsupportedReminderScheduler', () {
    test('reports nothing allowed and accepts calls', () async {
      const s = UnsupportedReminderScheduler();
      expect(s.maxPending, 0);
      await s.init(en);
      await s.openSettings();
      await s.sync(const [], exact: true);
      for (final p in [
        await s.check(),
        await s.requestNotifications(),
        await s.requestExactAlarms(),
      ]) {
        expect(p.canNotify, isFalse);
        expect(p.canRingExactly, isFalse);
      }
    });
  });

  test('unknown permissions read as not allowed', () {
    expect(ReminderPermissions.unknown.canNotify, isFalse);
    expect(ReminderPermissions.unknown.canRingExactly, isFalse);
    const state = RemindersState();
    expect(state.blocked, isFalse);
    expect(state.inexact, isFalse);
  });
}

class _FailingInit extends FakeReminderScheduler {
  @override
  Future<void> init(AppLocalizations l10n) async =>
      throw StateError('no time zone');
}

class _FailingRequest extends FakeReminderScheduler {
  _FailingRequest() : super(notifications: false);

  @override
  Future<ReminderPermissions> requestNotifications() async =>
      throw StateError('no activity');
}
