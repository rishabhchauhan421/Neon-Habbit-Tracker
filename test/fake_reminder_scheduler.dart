import 'package:neon_habit_tracker/l10n/l10n.dart';
import 'package:neon_habit_tracker/reminders/reminder_plan.dart';
import 'package:neon_habit_tracker/reminders/reminder_scheduler.dart';

/// Records what the app asks the phone to schedule.
class FakeReminderScheduler implements ReminderScheduler {
  FakeReminderScheduler({
    this.notifications = true,
    this.exactAlarms = true,
    this.grantOnRequest = true,
    this.maxPending = 64,
  });

  bool notifications;
  bool exactAlarms;

  /// Whether the system prompt (or settings page) grants what was asked.
  bool grantOnRequest;

  @override
  final int maxPending;

  final calls = <String>[];
  List<ReminderSlot> scheduled = const [];
  bool? lastExact;

  /// Language of the notification channel's name.
  String? language;
  int syncs = 0;

  /// When set, the next sync throws it.
  Object? failSync;

  ReminderPermissions get _now => ReminderPermissions(
    notifications: notifications,
    exactAlarms: exactAlarms,
  );

  @override
  Future<void> init(AppLocalizations l10n) async {
    calls.add('init');
    language = l10n.localeName;
  }

  @override
  Future<ReminderPermissions> check() async {
    calls.add('check');
    return _now;
  }

  @override
  Future<ReminderPermissions> requestNotifications() async {
    calls.add('requestNotifications');
    if (grantOnRequest) notifications = true;
    return _now;
  }

  @override
  Future<ReminderPermissions> requestExactAlarms() async {
    calls.add('requestExactAlarms');
    if (grantOnRequest) exactAlarms = true;
    return _now;
  }

  @override
  Future<void> openSettings() async => calls.add('openSettings');

  @override
  Future<void> sync(List<ReminderSlot> slots, {required bool exact}) async {
    final e = failSync;
    failSync = null;
    if (e != null) throw e;
    syncs++;
    scheduled = slots;
    lastExact = exact;
  }
}
