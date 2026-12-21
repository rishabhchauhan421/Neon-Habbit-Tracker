import 'dart:ui' show Color;

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../l10n/l10n.dart';
import 'reminder_plan.dart';

/// What the phone lets reminders do.
class ReminderPermissions extends Equatable {
  const ReminderPermissions({
    required this.notifications,
    required this.exactAlarms,
  });

  /// Nothing checked yet.
  static const unknown = ReminderPermissions(
    notifications: null,
    exactAlarms: null,
  );

  /// Allowed to show notifications. Null: not known yet.
  final bool? notifications;

  /// Allowed to ring at the exact minute (Android 12+ "Alarms & reminders").
  /// Always true on iOS and older Android. Null: not known yet.
  final bool? exactAlarms;

  bool get canNotify => notifications ?? false;
  bool get canRingExactly => exactAlarms ?? false;

  @override
  List<Object?> get props => [notifications, exactAlarms];
}

/// Schedules habit reminders on the device itself. No server, no push: the
/// operating system's alarm service fires them, even with the app closed.
abstract class ReminderScheduler {
  /// Most reminders the platform keeps pending at once.
  int get maxPending;

  /// Loads the time zone database and the device's time zone. Safe to call
  /// again, for example when the app resumes after a time zone change.
  /// [l10n] names the notification channel in Android's settings.
  Future<void> init(AppLocalizations l10n);

  Future<ReminderPermissions> check();

  /// Shows the system "Allow notifications" prompt.
  Future<ReminderPermissions> requestNotifications();

  /// Opens the Android "Alarms & reminders" page for this app.
  Future<ReminderPermissions> requestExactAlarms();

  /// Opens this app's notification settings, for when the prompt was
  /// already declined and the system won't show it again.
  Future<void> openSettings();

  /// Makes the pending reminders exactly [slots]. With [exact], Android
  /// rings at the exact minute even in battery saving idle mode.
  Future<void> sync(List<ReminderSlot> slots, {required bool exact});
}

/// For platforms without reminders (web, desktop).
class UnsupportedReminderScheduler implements ReminderScheduler {
  const UnsupportedReminderScheduler();

  static const _none = ReminderPermissions(
    notifications: false,
    exactAlarms: false,
  );

  @override
  int get maxPending => 0;

  @override
  Future<void> init(AppLocalizations l10n) async {}

  @override
  Future<ReminderPermissions> check() async => _none;

  @override
  Future<ReminderPermissions> requestNotifications() async => _none;

  @override
  Future<ReminderPermissions> requestExactAlarms() async => _none;

  @override
  Future<void> openSettings() async {}

  @override
  Future<void> sync(List<ReminderSlot> slots, {required bool exact}) async {}
}

/// Android and iOS reminders through flutter_local_notifications.
ReminderScheduler platformReminderScheduler() {
  if (kIsWeb) return const UnsupportedReminderScheduler();
  return switch (defaultTargetPlatform) {
    TargetPlatform.android || TargetPlatform.iOS => LocalReminderScheduler(
      FlutterLocalNotificationsPlugin(),
    ),
    _ => const UnsupportedReminderScheduler(),
  };
}

class LocalReminderScheduler implements ReminderScheduler {
  LocalReminderScheduler(this._plugin, {Future<String> Function()? timeZone})
    : _timeZone = timeZone ?? _deviceTimeZone;

  final FlutterLocalNotificationsPlugin _plugin;
  final Future<String> Function() _timeZone;

  static Future<String> _deviceTimeZone() async =>
      (await FlutterTimezone.getLocalTimezone()).identifier;

  static const channelId = 'habit_reminders';

  bool _initialized = false;
  AppLocalizations? _channelText;
  bool _tzLoaded = false;
  String? _zone;

  /// What was last scheduled, by id, so a sync only touches what changed.
  Map<int, (ReminderSlot, bool)>? _scheduled;

  bool get _isAndroid => defaultTargetPlatform == TargetPlatform.android;

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  IOSFlutterLocalNotificationsPlugin? get _ios => _plugin
      .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin
      >();

  /// iOS drops anything past 64 pending notifications. Android allows 500
  /// alarms per app; stay well under it.
  @override
  int get maxPending => _isAndroid ? 400 : 64;

  @override
  Future<void> init(AppLocalizations l10n) async {
    if (!_tzLoaded) {
      tzdata.initializeTimeZones();
      _tzLoaded = true;
    }
    final zone = await _resolveZone();
    if (zone != _zone) {
      tz.setLocalLocation(tz.getLocation(zone));
      // Times are wall-clock, so a new zone means rescheduling everything.
      if (_zone != null) _scheduled = null;
      _zone = zone;
    }
    if (!_initialized) await _initialize();
    if (_channelText?.localeName == l10n.localeName) return;
    // Creating a channel that exists only renames it.
    await _android?.createNotificationChannel(
      AndroidNotificationChannel(
        channelId,
        l10n.channelName,
        description: l10n.channelDescription,
        importance: Importance.high,
      ),
    );
    _channelText = l10n;
  }

  Future<void> _initialize() async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_reminder'),
        // Ask when the first reminder is set, not at launch.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _initialized = true;
  }

  Future<String> _resolveZone() async {
    try {
      final name = await _timeZone();
      tz.getLocation(name);
      return name;
    } on Object catch (e) {
      debugPrint('Unknown device time zone, matching by offset: $e');
      final offset = DateTime.now().timeZoneOffset;
      final now = DateTime.now().millisecondsSinceEpoch;
      for (final l in tz.timeZoneDatabase.locations.values) {
        if (l.timeZone(now).offset == offset) return l.name;
      }
      return 'UTC';
    }
  }

  @override
  Future<ReminderPermissions> check() async {
    if (_isAndroid) {
      final a = _android;
      return ReminderPermissions(
        notifications: await a?.areNotificationsEnabled() ?? false,
        exactAlarms: await a?.canScheduleExactNotifications() ?? false,
      );
    }
    final p = await _ios?.checkPermissions();
    return ReminderPermissions(
      notifications: p?.isEnabled ?? false,
      exactAlarms: true,
    );
  }

  @override
  Future<ReminderPermissions> requestNotifications() async {
    if (_isAndroid) {
      await _android?.requestNotificationsPermission();
    } else {
      await _ios?.requestPermissions(alert: true, sound: true, badge: false);
    }
    return check();
  }

  @override
  Future<ReminderPermissions> requestExactAlarms() async {
    if (_isAndroid) await _android?.requestExactAlarmsPermission();
    return check();
  }

  @override
  Future<void> openSettings() async {
    await _plugin.openAppNotificationSettings();
  }

  @override
  Future<void> sync(List<ReminderSlot> slots, {required bool exact}) async {
    final want = {for (final s in slots) s.id: s};
    var have = _scheduled;
    if (have == null) {
      // First sync since launch: clear whatever an older version or a
      // previous run left behind that isn't in the plan.
      final pending = await _plugin.pendingNotificationRequests();
      for (final p in pending) {
        if (!want.containsKey(p.id)) await _plugin.cancel(id: p.id);
      }
      have = {};
    } else {
      for (final id in have.keys.toList()) {
        if (!want.containsKey(id)) {
          await _plugin.cancel(id: id);
          have.remove(id);
        }
      }
    }
    for (final s in slots) {
      final prev = have[s.id];
      if (prev != null && prev.$1 == s && prev.$2 == exact) continue;
      // An inexact reminder that's due but not delivered yet: rescheduling
      // would replace it with the next one, and today's would never arrive.
      if (prev != null &&
          !prev.$2 &&
          !exact &&
          s.late &&
          prev.$1.sameReminder(s)) {
        continue;
      }
      var asExact = exact;
      try {
        await _schedule(s, exact: asExact);
      } on PlatformException catch (e) {
        // Exact alarms were turned off between check() and now.
        if (!asExact) rethrow;
        debugPrint('Exact reminder refused, scheduling inexact: $e');
        asExact = false;
        await _schedule(s, exact: false);
      }
      have[s.id] = (s, asExact);
    }
    _scheduled = have;
  }

  Future<void> _schedule(ReminderSlot s, {required bool exact}) =>
      _plugin.zonedSchedule(
        id: s.id,
        title: s.title,
        body: s.body,
        payload: s.habitId,
        scheduledDate: tz.TZDateTime(
          tz.local,
          s.first.year,
          s.first.month,
          s.first.day,
          s.hour,
          s.minute,
        ),
        matchDateTimeComponents: s.daily
            ? DateTimeComponents.time
            : DateTimeComponents.dayOfWeekAndTime,
        androidScheduleMode: exact
            ? AndroidScheduleMode.exactAllowWhileIdle
            : AndroidScheduleMode.inexactAllowWhileIdle,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            _channelText?.channelName ?? channelId,
            channelDescription: _channelText?.channelDescription,
            importance: Importance.high,
            priority: Priority.high,
            category: AndroidNotificationCategory.reminder,
            color: const Color(0xFFC6FF3D),
            icon: 'ic_stat_reminder',
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBanner: true,
            presentList: true,
            presentSound: true,
            interruptionLevel: InterruptionLevel.active,
          ),
        ),
      );
}
