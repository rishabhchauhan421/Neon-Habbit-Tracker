import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/reminders/reminder_plan.dart';
import 'package:neon_habit_tracker/reminders/reminder_scheduler.dart';
import 'package:timezone/timezone.dart' as tz;

import '../helpers.dart' show en;

const channel = MethodChannel('dexterous.com/flutter/local_notifications');

ReminderSlot slot(
  int id, {
  int? weekday,
  int hour = 20,
  String habit = 'h',
  DateTime? first,
  bool late = false,
}) => ReminderSlot(
  id: id,
  habitId: habit,
  title: 'Read',
  body: 'Time to check in.',
  hour: hour,
  minute: 30,
  weekday: weekday,
  first: first ?? DateTime(2030, 1, 7, hour, 30),
  late: late,
);

/// The plugin's native side, faked.
class FakeNative {
  bool enabled = true;
  bool exact = true;
  bool grant = true;
  bool refuseExact = false;
  List<int> pending = [];
  final calls = <MethodCall>[];

  Iterable<MethodCall> named(String m) => calls.where((c) => c.method == m);

  Future<Object?> handle(MethodCall call) async {
    calls.add(call);
    switch (call.method) {
      case 'initialize':
        return true;
      case 'areNotificationsEnabled':
        return enabled;
      case 'canScheduleExactNotifications':
        return exact;
      case 'requestNotificationsPermission':
        if (grant) enabled = true;
        return enabled;
      case 'requestExactAlarmsPermission':
        if (grant) exact = true;
        return exact;
      case 'requestPermissions':
        if (grant) enabled = true;
        return enabled;
      case 'checkPermissions':
        return {
          'isEnabled': enabled,
          'isSoundEnabled': enabled,
          'isAlertEnabled': enabled,
          'isBadgeEnabled': false,
          'isProvisionalEnabled': false,
          'isCriticalEnabled': false,
          'isProvidesAppNotificationSettingsEnabled': false,
        };
      case 'pendingNotificationRequests':
        return [
          for (final id in pending)
            {'id': id, 'title': 't', 'body': 'b', 'payload': ''},
        ];
      case 'zonedSchedule':
        final args = call.arguments as Map;
        final mode =
            (args['platformSpecifics'] as Map?)?['scheduleMode'] as String?;
        if (refuseExact && mode == 'exactAllowWhileIdle') {
          throw PlatformException(code: 'exact_alarms_not_permitted');
        }
        return null;
      default:
        return null;
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeNative native;

  void onPlatform(TargetPlatform p) {
    debugDefaultTargetPlatformOverride = p;
    if (p == TargetPlatform.android) {
      AndroidFlutterLocalNotificationsPlugin.registerWith();
    } else {
      IOSFlutterLocalNotificationsPlugin.registerWith();
    }
  }

  setUp(() {
    native = FakeNative();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, native.handle);
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  LocalReminderScheduler make({String zone = 'Asia/Kolkata'}) =>
      LocalReminderScheduler(
        FlutterLocalNotificationsPlugin(),
        timeZone: () async => zone,
      );

  group('Android', () {
    setUp(() => onPlatform(TargetPlatform.android));

    test(
      'init sets the zone, the icon and a high-importance channel',
      () async {
        final s = make();
        await s.init(en);
        expect(tz.local.name, 'Asia/Kolkata');
        final init = native.named('initialize').single.arguments as Map;
        expect(init['defaultIcon'], 'ic_stat_reminder');
        final ch =
            native.named('createNotificationChannel').single.arguments as Map;
        expect(ch['id'], LocalReminderScheduler.channelId);
        expect(ch['importance'], Importance.high.value);
        // A second init only re-reads the zone.
        await s.init(en);
        expect(native.named('initialize'), hasLength(1));
        expect(s.maxPending, 400);
      },
    );

    test('an unknown zone falls back to one with the same offset', () async {
      final s = make(zone: 'Mars/Olympus');
      await s.init(en);
      final now = DateTime.now();
      expect(
        tz.TZDateTime.from(now, tz.local).timeZoneOffset,
        now.timeZoneOffset,
      );
    });

    test('a zone lookup that throws falls back too', () async {
      final s = LocalReminderScheduler(
        FlutterLocalNotificationsPlugin(),
        timeZone: () async => throw PlatformException(code: 'x'),
      );
      await s.init(en);
      expect(tz.local, isNotNull);
    });

    test('check reads both permissions', () async {
      native
        ..enabled = false
        ..exact = false;
      final p = await make().check();
      expect(p.notifications, isFalse);
      expect(p.exactAlarms, isFalse);
    });

    test('requests go to the system prompts', () async {
      native
        ..enabled = false
        ..exact = false;
      final s = make();
      expect((await s.requestNotifications()).canNotify, isTrue);
      expect((await s.requestExactAlarms()).canRingExactly, isTrue);
      await s.openSettings();
      expect(native.named('requestNotificationsPermission'), hasLength(1));
      expect(native.named('requestExactAlarmsPermission'), hasLength(1));
      expect(native.named('openAppNotificationSettings'), hasLength(1));
    });

    test('sync schedules repeating reminders in the local zone', () async {
      final s = make();
      await s.init(en);
      await s.sync([slot(8), slot(17, weekday: 1, hour: 7)], exact: true);
      final calls = native.named('zonedSchedule').toList();
      expect(calls, hasLength(2));
      final daily = calls[0].arguments as Map;
      expect(daily['id'], 8);
      expect(daily['title'], 'Read');
      expect(daily['payload'], 'h');
      expect(daily['timeZoneName'], 'Asia/Kolkata');
      expect(daily['scheduledDateTime'], startsWith('2030-01-07T20:30'));
      expect(daily['matchDateTimeComponents'], DateTimeComponents.time.index);
      final spec = daily['platformSpecifics'] as Map;
      expect(spec['scheduleMode'], 'exactAllowWhileIdle');
      expect(spec['channelId'], LocalReminderScheduler.channelId);
      expect(spec['icon'], 'ic_stat_reminder');
      final weekly = calls[1].arguments as Map;
      expect(
        weekly['matchDateTimeComponents'],
        DateTimeComponents.dayOfWeekAndTime.index,
      );
    });

    test('inexact when exact alarms are not allowed', () async {
      final s = make();
      await s.init(en);
      await s.sync([slot(8)], exact: false);
      final spec =
          (native.named('zonedSchedule').single.arguments
                  as Map)['platformSpecifics']
              as Map;
      expect(spec['scheduleMode'], 'inexactAllowWhileIdle');
    });

    test('falls back to inexact when exact is refused mid-sync', () async {
      native.refuseExact = true;
      final s = make();
      await s.init(en);
      await s.sync([slot(8)], exact: true);
      final modes = [
        for (final c in native.named('zonedSchedule'))
          ((c.arguments as Map)['platformSpecifics'] as Map)['scheduleMode'],
      ];
      expect(modes, ['exactAllowWhileIdle', 'inexactAllowWhileIdle']);
    });

    test(
      'first sync clears leftovers, later syncs touch only changes',
      () async {
        native.pending = [8, 999];
        final s = make();
        await s.init(en);
        await s.sync([slot(8), slot(16)], exact: true);
        expect(native.named('cancel').map((c) => (c.arguments as Map)['id']), [
          999,
        ]);
        expect(native.named('zonedSchedule'), hasLength(2));

        native.calls.clear();
        await s.sync([slot(8), slot(16)], exact: true);
        expect(native.calls, isEmpty);

        await s.sync([slot(8, hour: 6)], exact: true);
        expect(native.named('cancel').map((c) => (c.arguments as Map)['id']), [
          16,
        ]);
        expect(
          native.named('zonedSchedule').map((c) => (c.arguments as Map)['id']),
          [8],
        );

        native.calls.clear();
        await s.sync([slot(8, hour: 6)], exact: false);
        expect(native.named('zonedSchedule'), hasLength(1));
        expect(native.named('pendingNotificationRequests'), isEmpty);
      },
    );

    group('an inexact reminder that is due but not delivered', () {
      final tomorrow = DateTime(2030, 1, 8, 20, 30);

      Future<LocalReminderScheduler> scheduled({bool exact = false}) async {
        final s = make();
        await s.init(en);
        await s.sync([slot(8)], exact: exact);
        native.calls.clear();
        return s;
      }

      test('is left alone while it may still arrive', () async {
        final s = await scheduled();
        await s.sync([slot(8, first: tomorrow, late: true)], exact: false);
        expect(native.calls, isEmpty);
        // Once the hour is over the next one is scheduled as usual.
        await s.sync([slot(8, first: tomorrow)], exact: false);
        expect(native.named('zonedSchedule'), hasLength(1));
      });

      test('is replaced when the habit is done, edited or exact', () async {
        var s = await scheduled();
        await s.sync([slot(8, first: tomorrow)], exact: false);
        expect(native.named('zonedSchedule'), hasLength(1));

        s = await scheduled();
        await s.sync([
          slot(8, hour: 19, first: tomorrow, late: true),
        ], exact: false);
        expect(native.named('zonedSchedule'), hasLength(1));

        s = await scheduled(exact: true);
        await s.sync([slot(8, first: tomorrow, late: true)], exact: true);
        expect(native.named('zonedSchedule'), hasLength(1));
      });
    });

    test('a new time zone reschedules everything', () async {
      var zone = 'Asia/Kolkata';
      final s = LocalReminderScheduler(
        FlutterLocalNotificationsPlugin(),
        timeZone: () async => zone,
      );
      await s.init(en);
      await s.sync([slot(8)], exact: true);
      native.calls.clear();

      zone = 'Europe/London';
      await s.init(en);
      expect(tz.local.name, 'Europe/London');
      await s.sync([slot(8)], exact: true);
      final args = native.named('zonedSchedule').single.arguments as Map;
      expect(args['timeZoneName'], 'Europe/London');
      expect(args['scheduledDateTime'], startsWith('2030-01-07T20:30'));
    });
  });

  group('iOS', () {
    setUp(() => onPlatform(TargetPlatform.iOS));

    test('asks only when asked, and keeps at most 64', () async {
      final s = make();
      await s.init(en);
      final init = native.named('initialize').single.arguments as Map;
      expect(init['requestAlertPermission'], isFalse);
      expect(init['requestSoundPermission'], isFalse);
      expect(native.named('createNotificationChannel'), isEmpty);
      expect(s.maxPending, 64);
    });

    test('permissions come from the notification center', () async {
      native.enabled = false;
      final s = make();
      final before = await s.check();
      expect(before.canNotify, isFalse);
      expect(before.canRingExactly, isTrue);
      final after = await s.requestNotifications();
      expect(after.canNotify, isTrue);
      final req = native.named('requestPermissions').single.arguments as Map;
      expect(req['alert'], isTrue);
      expect(req['sound'], isTrue);
      expect((await s.requestExactAlarms()).canRingExactly, isTrue);
    });

    test('schedules with sound and banner', () async {
      final s = make();
      await s.init(en);
      await s.sync([slot(8)], exact: true);
      final spec =
          (native.named('zonedSchedule').single.arguments
                  as Map)['platformSpecifics']
              as Map;
      expect(spec['presentSound'], isTrue);
      expect(spec['presentBanner'], isTrue);
    });
  });

  test('platformReminderScheduler picks by platform', () {
    for (final (p, local) in [
      (TargetPlatform.android, true),
      (TargetPlatform.iOS, true),
      (TargetPlatform.macOS, false),
      (TargetPlatform.windows, false),
      (TargetPlatform.linux, false),
    ]) {
      debugDefaultTargetPlatformOverride = p;
      expect(
        platformReminderScheduler(),
        local
            ? isA<LocalReminderScheduler>()
            : isA<UnsupportedReminderScheduler>(),
        reason: '$p',
      );
    }
  });
}
