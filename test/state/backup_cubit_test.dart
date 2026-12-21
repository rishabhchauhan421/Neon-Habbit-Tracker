import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/backup/backup_schedule.dart';
import 'package:neon_habit_tracker/backup/backup_snapshot.dart';
import 'package:neon_habit_tracker/backup/cloud_backup_service.dart';
import 'package:neon_habit_tracker/data/habit_repository.dart';
import 'package:neon_habit_tracker/domain/app_settings.dart';
import 'package:neon_habit_tracker/state/app_clock.dart';
import 'package:neon_habit_tracker/state/backup_cubit.dart';
import 'package:neon_habit_tracker/state/habits_cubit.dart';
import 'package:neon_habit_tracker/state/settings_cubit.dart';

import '../helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HabitRepository repo;
  late FakeBackupService cloud;
  late HabitsCubit habits;
  late SettingsCubit settings;
  var now = DateTime(2026, 11, 28, 9);

  BackupCubit build({FakeBackupService? service}) => BackupCubit(
    service: service ?? cloud,
    repository: repo,
    habits: habits,
    settings: settings,
    clock: AppClock(() => now),
  );

  setUp(() async {
    now = DateTime(2026, 11, 28, 9);
    repo = await makeRepo();
    await repo.saveHabits([
      tickHabit(id: 'a', name: 'Run', daysAgo: [0]),
    ]);
    cloud = FakeBackupService();
    habits = HabitsCubit(repo);
    settings = SettingsCubit(repo);
  });

  group('starts off', () {
    test('not connected, schedule off, nothing uploaded', () async {
      final c = build();
      expect(c.state.connected, isFalse);
      expect(c.state.frequency, BackupFrequency.off);
      expect(c.state.lastBackupAt, isNull);
      expect(c.state.providerName, 'Google Drive');
      expect(c.state.supported, isTrue);
      await c.start();
      expect(cloud.calls, isEmpty);
    });

    test('unsupported platforms ignore saved prefs', () async {
      await repo.saveBackupAccount('me@example.com');
      await repo.saveBackupFrequency(BackupFrequency.daily);
      final c = build(service: FakeBackupService(isSupported: false));
      expect(c.state.supported, isFalse);
      expect(c.state.connected, isFalse);
      expect(c.state.frequency, BackupFrequency.off);
      await c.start();
    });
  });

  group('connect', () {
    test('saves the account and says so', () async {
      final c = build();
      expect(await c.connect(), isTrue);
      expect(c.state.account, 'me@example.com');
      expect(c.state.notice!.text, 'Connected to Google Drive.');
      expect(repo.loadBackupAccount(), 'me@example.com');
      expect(c.state.activity, BackupActivity.idle);
    });

    test('a cancelled sign-in is silent', () async {
      cloud.cancelConnect = true;
      final c = build();
      expect(await c.connect(), isFalse);
      expect(c.state.notice, isNull);
      expect(c.state.connected, isFalse);
    });

    test('errors show as a notice', () async {
      cloud.failConnect = const BackupException('No Google.');
      final c = build();
      expect(await c.connect(), isFalse);
      expect(c.state.notice!.text, 'No Google.');
      expect(c.state.notice!.isError, isTrue);
    });

    test('unknown errors get a generic message', () async {
      cloud.failConnect = StateError('boom');
      final c = build();
      await c.connect();
      expect(c.state.notice!.text, contains('Something went wrong'));
    });
  });

  group('back up now', () {
    test('uploads habits and settings and records the time', () async {
      settings.setAccent(2);
      final c = build();
      await c.connect();
      await c.backUpNow();
      final snap = BackupSnapshot.decode(cloud.stored!);
      expect(snap.habits.single.name, 'Run');
      expect(snap.settings.accentIndex, 2);
      expect(snap.createdAt, now);
      expect(c.state.lastBackupAt, now);
      expect(repo.loadLastBackup(), now);
      expect(c.state.notice!.text, 'Backed up to Google Drive.');
      expect(cloud.uploadsInteractive, [true]);
    });

    test('connects first when needed', () async {
      final c = build();
      await c.backUpNow();
      expect(cloud.calls, ['connect', 'upload']);
      expect(c.state.connected, isTrue);
    });

    test('does nothing if connecting is cancelled', () async {
      cloud.cancelConnect = true;
      final c = build();
      await c.backUpNow();
      expect(cloud.calls, ['connect']);
    });

    test('failure keeps the old time and shows the error', () async {
      final c = build();
      await c.connect();
      cloud.failUpload = const BackupException('Drive is down.');
      await c.backUpNow();
      expect(c.state.lastBackupAt, isNull);
      expect(c.state.lastError, 'Drive is down.');
      expect(c.state.notice!.text, 'Drive is down.');
      await c.backUpNow();
      expect(c.state.lastError, isNull);
    });

    test('a cancelled re-auth leaves things as they were', () async {
      final c = build();
      await c.connect();
      cloud.failUpload = const BackupCancelled();
      final before = c.state.notice;
      await c.backUpNow();
      expect(c.state.notice, before);
      expect(c.state.lastError, isNull);
    });

    test('ignores taps while busy', () async {
      final c = build();
      await c.connect();
      final first = c.backUpNow();
      await c.backUpNow();
      await first;
      expect(cloud.calls.where((x) => x == 'upload'), hasLength(1));
    });
  });

  group('schedule', () {
    test('turning it on connects, saves and backs up straight away', () async {
      final c = build();
      await c.setFrequency(BackupFrequency.daily);
      expect(c.state.frequency, BackupFrequency.daily);
      expect(repo.loadBackupFrequency(), BackupFrequency.daily);
      expect(cloud.calls, ['connect', 'upload']);
      expect(cloud.uploadsInteractive, [false]);
      expect(c.state.lastBackupAt, now);
    });

    test('stays off if the user cancels connecting', () async {
      cloud.cancelConnect = true;
      final c = build();
      await c.setFrequency(BackupFrequency.weekly);
      expect(c.state.frequency, BackupFrequency.off);
      expect(repo.loadBackupFrequency(), BackupFrequency.off);
    });

    test('picking the same value does nothing', () async {
      final c = build();
      await c.setFrequency(BackupFrequency.off);
      expect(cloud.calls, isEmpty);
    });

    test('turning it off stays connected', () async {
      final c = build();
      await c.setFrequency(BackupFrequency.daily);
      await c.setFrequency(BackupFrequency.off);
      expect(c.state.connected, isTrue);
      expect(repo.loadBackupFrequency(), BackupFrequency.off);
    });

    test('runIfDue backs up only when due', () async {
      final c = build();
      await c.setFrequency(BackupFrequency.daily);
      expect(cloud.calls.where((x) => x == 'upload'), hasLength(1));
      now = now.add(const Duration(hours: 5));
      await c.runIfDue();
      expect(cloud.calls.where((x) => x == 'upload'), hasLength(1));
      now = now.add(const Duration(hours: 20));
      await c.runIfDue();
      expect(cloud.calls.where((x) => x == 'upload'), hasLength(2));
      expect(c.state.lastBackupAt, now);
    });

    test('weekly waits a week', () async {
      final c = build();
      await c.setFrequency(BackupFrequency.weekly);
      now = now.add(const Duration(days: 3));
      await c.runIfDue();
      expect(cloud.calls.where((x) => x == 'upload'), hasLength(1));
      now = now.add(const Duration(days: 4));
      await c.runIfDue();
      expect(cloud.calls.where((x) => x == 'upload'), hasLength(2));
    });

    test('automatic failures are quiet but remembered', () async {
      final c = build();
      await c.connect();
      cloud.failUpload = const BackupException('Sign in again.');
      final before = c.state.notice;
      await c.setFrequency(BackupFrequency.daily);
      expect(c.state.notice, before);
      expect(c.state.lastError, 'Sign in again.');
    });

    test('automatic backups never show a success notice', () async {
      final c = build();
      await c.connect();
      final before = c.state.notice;
      await c.setFrequency(BackupFrequency.daily);
      expect(c.state.notice, before);
    });
  });

  group('start', () {
    test('reconnects silently and backs up when due', () async {
      await repo.saveBackupAccount('old@example.com');
      await repo.saveBackupFrequency(BackupFrequency.daily);
      await repo.saveLastBackup(now.subtract(const Duration(days: 2)));
      cloud.signedIn = true;
      final c = build();
      expect(c.state.frequency, BackupFrequency.daily);
      await c.start();
      expect(cloud.calls, ['restore', 'upload']);
      expect(c.state.account, 'me@example.com');
      expect(repo.loadBackupAccount(), 'me@example.com');
    });

    test('not due: just reconnects', () async {
      await repo.saveBackupAccount('me@example.com');
      await repo.saveBackupFrequency(BackupFrequency.weekly);
      await repo.saveLastBackup(now.subtract(const Duration(days: 2)));
      cloud.signedIn = true;
      final c = build();
      await c.start();
      expect(cloud.calls, ['restore']);
    });

    test('a lapsed sign-in keeps the account and still tries', () async {
      await repo.saveBackupAccount('me@example.com');
      await repo.saveBackupFrequency(BackupFrequency.daily);
      final c = build();
      await c.start();
      expect(c.state.account, 'me@example.com');
      expect(cloud.calls, ['restore', 'upload']);
    });

    test('a throwing restoreSession is survived', () async {
      await repo.saveBackupAccount('me@example.com');
      final c = build(service: _ThrowingRestore());
      await c.start();
      expect(c.state.account, 'me@example.com');
    });

    test('closing before reconnect finishes is safe', () async {
      await repo.saveBackupAccount('me@example.com');
      cloud.signedIn = true;
      final c = build();
      final f = c.start();
      await c.close();
      await f;
    });
  });

  test('disconnect forgets the account and turns the schedule off', () async {
    final c = build();
    await c.setFrequency(BackupFrequency.daily);
    await c.disconnect();
    expect(c.state.connected, isFalse);
    expect(c.state.frequency, BackupFrequency.off);
    expect(repo.loadBackupAccount(), isNull);
    expect(repo.loadBackupFrequency(), BackupFrequency.off);
    expect(c.state.notice!.text, contains('still there'));
    expect(cloud.stored, isNotNull, reason: 'the backup is kept');
  });

  test('disconnect survives a plugin error', () async {
    final c = build(service: _ThrowingDisconnect());
    await c.connect();
    await c.disconnect();
    expect(c.state.connected, isFalse);
  });

  group('restore', () {
    Future<void> seedCloud() async {
      cloud.stored = BackupSnapshot(
        createdAt: DateTime(2026, 11, 20),
        habits: [
          tickHabit(id: 'x', name: 'Swim'),
          tickHabit(id: 'y', name: 'Yoga'),
        ],
        settings: const AppSettings(accentIndex: 3, celebrations: false),
      ).encode();
      cloud.storedAt = DateTime(2026, 11, 20);
    }

    test('findBackup returns the cloud copy', () async {
      await seedCloud();
      final c = build();
      final r = await c.findBackup();
      expect(r!.modifiedAt, DateTime(2026, 11, 20));
      expect(cloud.calls, ['connect', 'latest']);
    });

    test('findBackup says when there is none', () async {
      final c = build();
      expect(await c.findBackup(), isNull);
      expect(c.state.notice!.text, 'There is no backup in Google Drive yet.');
    });

    test('findBackup errors show', () async {
      cloud.failLatest = const BackupException('offline');
      final c = build();
      expect(await c.findBackup(), isNull);
      expect(c.state.notice!.text, 'offline');
    });

    test('findBackup stops if connecting is cancelled', () async {
      cloud.cancelConnect = true;
      final c = build();
      expect(await c.findBackup(), isNull);
      expect(cloud.calls, ['connect']);
    });

    test('replaces habits and settings, and saves them', () async {
      await seedCloud();
      final c = build();
      await c.connect();
      expect(await c.restore(), isTrue);
      expect(habits.state.habits.map((h) => h.name), ['Swim', 'Yoga']);
      expect(settings.state.accentIndex, 3);
      expect(settings.state.celebrations, isFalse);
      expect((await reopenRepo()).loadHabits(), hasLength(2));
      expect(c.state.notice!.text, 'Restored 2 habits from your backup.');
    });

    test('does not change the backup schedule', () async {
      await seedCloud();
      final c = build();
      await c.setFrequency(BackupFrequency.weekly);
      cloud.stored = BackupSnapshot(
        createdAt: DateTime(2026, 11, 20),
        habits: [tickHabit(id: 'x')],
        settings: const AppSettings(),
      ).encode();
      await c.restore();
      expect(c.state.frequency, BackupFrequency.weekly);
      expect(c.state.notice!.text, 'Restored 1 habit from your backup.');
    });

    test('a damaged file changes nothing', () async {
      cloud.stored = '{"app":"other"}';
      final c = build();
      expect(await c.restore(), isFalse);
      expect(habits.state.habits.single.name, 'Run');
      expect(c.state.notice!.text, contains('not a Neon Habit Tracker'));
      expect(c.state.notice!.isError, isTrue);
    });

    test('download errors change nothing', () async {
      cloud.failDownload = const BackupException('offline');
      final c = build();
      expect(await c.restore(), isFalse);
      expect(habits.state.habits, hasLength(1));
    });
  });

  test('each notice gets a new id', () async {
    final c = build();
    await c.connect();
    final a = c.state.notice!;
    await c.backUpNow();
    await c.backUpNow();
    expect(c.state.notice!.id, isNot(a.id));
  });
}

class _ThrowingRestore extends FakeBackupService {
  @override
  Future<String?> restoreSession() => throw StateError('x');
}

class _ThrowingDisconnect extends FakeBackupService {
  @override
  Future<void> disconnect() => throw StateError('x');
}
