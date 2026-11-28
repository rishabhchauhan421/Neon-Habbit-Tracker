import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neon_habit_tracker/backup/backup_schedule.dart';
import 'package:neon_habit_tracker/backup/backup_snapshot.dart';
import 'package:neon_habit_tracker/backup/cloud_backup_service.dart';
import 'package:neon_habit_tracker/domain/app_settings.dart';
import 'package:neon_habit_tracker/state/app_clock.dart';

import '../helpers.dart';

void main() {
  Future<FakeBackupService> openSettings(
    WidgetTester tester, {
    FakeBackupService? cloud,
    Map<String, Object> prefs = const {},
  }) async {
    final c = cloud ?? FakeBackupService();
    await pumpApp(
      tester,
      repository: await makeRepo(initial: prefs),
      habits: [
        tickHabit(id: 'a', name: 'Run', daysAgo: [0]),
      ],
      backup: c,
    );
    await openTab(tester, 'Settings');
    await scrollTo(tester, find.text('Restore from backup'));
    return c;
  }

  testWidgets('off by default: nothing leaves the phone', (tester) async {
    final cloud = await openSettings(tester);
    expect(find.text('BACKUP'), findsOneWidget);
    expect(find.text('Google Drive'), findsOneWidget);
    expect(find.text('Off. Your habits stay on this phone.'), findsOneWidget);
    expect(find.text('Connect'), findsOneWidget);
    expect(find.text('Off'), findsOneWidget);
    expect(find.text('Only when you tap Back up now'), findsOneWidget);
    expect(find.text('No backup yet'), findsOneWidget);
    expect(cloud.calls, isEmpty);
  });

  testWidgets('connect shows the account', (tester) async {
    await openSettings(tester);
    await tapText(tester, 'Connect');
    expect(find.text('me@example.com'), findsOneWidget);
    expect(find.text('Disconnect'), findsOneWidget);
    expect(find.text('Connected to Google Drive.'), findsOneWidget);
  });

  testWidgets('iCloud shows "Connected" instead of an email', (tester) async {
    await openSettings(
      tester,
      cloud: FakeBackupService(providerName: 'iCloud', account: 'iCloud'),
    );
    await tapText(tester, 'Connect');
    expect(find.text('Connected'), findsOneWidget);
  });

  testWidgets('pick a daily schedule', (tester) async {
    final cloud = await openSettings(tester);
    await tapText(tester, 'Automatic backup');
    expect(find.text('Weekly'), findsOneWidget);
    await tapText(tester, 'Daily');
    expect(backupOf(tester).state.frequency, BackupFrequency.daily);
    expect(find.text('Daily'), findsOneWidget);
    expect(find.textContaining('older than a day'), findsOneWidget);
    expect(cloud.calls, ['connect', 'upload']);
    expect(find.text('Last backup: Today, 9:00 AM'), findsOneWidget);
  });

  testWidgets('weekly, and dismissing the picker changes nothing', (
    tester,
  ) async {
    await openSettings(tester);
    await tapText(tester, 'Automatic backup');
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(backupOf(tester).state.frequency, BackupFrequency.off);
    await tapText(tester, 'Automatic backup');
    await tapText(tester, 'Weekly');
    expect(find.textContaining('older than a week'), findsOneWidget);
  });

  testWidgets('back up now', (tester) async {
    final cloud = await openSettings(tester);
    await tapText(tester, 'Back up now');
    expect(cloud.calls, ['connect', 'upload']);
    expect(BackupSnapshot.decode(cloud.stored!).habits.single.name, 'Run');
    expect(find.text('Last backup: Today, 9:00 AM'), findsOneWidget);
    expect(find.text('Backed up to Google Drive.'), findsOneWidget);
  });

  testWidgets('a failed backup shows why', (tester) async {
    final cloud = await openSettings(tester);
    await tapText(tester, 'Connect');
    cloud.failUpload = const BackupException('Your Google storage is full.');
    await tapText(tester, 'Back up now');
    expect(find.text('Your Google storage is full.'), findsNWidgets(2));
  });

  testWidgets('restore asks first, then replaces habits and settings', (
    tester,
  ) async {
    final cloud = FakeBackupService(
      stored: BackupSnapshot(
        createdAt: DateTime(2026, 11, 27, 18, 30),
        habits: [tickHabit(id: 'x', name: 'Swim')],
        settings: const AppSettings(accentIndex: 1),
      ).encode(),
      storedAt: DateTime(2026, 11, 27, 18, 30),
    );
    await openSettings(tester, cloud: cloud);
    await tapText(tester, 'Restore from backup');
    expect(find.text('Restore backup?'), findsOneWidget);
    expect(find.textContaining('Yesterday, 6:30 PM'), findsOneWidget);
    await tapText(tester, 'Cancel');
    expect(habitsOf(tester).state.habits.single.name, 'Run');

    await tapText(tester, 'Restore from backup');
    await tapText(tester, 'Restore');
    expect(habitsOf(tester).state.habits.single.name, 'Swim');
    expect(settingsOf(tester).state.accentIndex, 1);
    expect(find.text('Restored 1 habit from your backup.'), findsOneWidget);
  });

  testWidgets('restore with nothing in the cloud says so', (tester) async {
    await openSettings(tester);
    await tapText(tester, 'Restore from backup');
    expect(find.text('Restore backup?'), findsNothing);
    expect(
      find.text('There is no backup in Google Drive yet.'),
      findsOneWidget,
    );
  });

  testWidgets('disconnect asks first and turns the schedule off', (
    tester,
  ) async {
    final cloud = await openSettings(tester);
    await tapText(tester, 'Automatic backup');
    await tapText(tester, 'Daily');
    await tapText(tester, 'Disconnect');
    expect(find.text('Disconnect Google Drive?'), findsOneWidget);
    await tapText(tester, 'Cancel');
    expect(backupOf(tester).state.connected, isTrue);
    await tapText(tester, 'Disconnect');
    await tester.tap(find.widgetWithText(TextButton, 'Disconnect'));
    await tester.pumpAndSettle();
    expect(backupOf(tester).state.connected, isFalse);
    expect(backupOf(tester).state.frequency, BackupFrequency.off);
    expect(cloud.calls.last, 'disconnect');
    expect(find.text('Connect'), findsOneWidget);
  });

  testWidgets('a scheduled backup runs when the app comes back', (
    tester,
  ) async {
    var now = DateTime(2026, 11, 28, 9);
    final cloud = FakeBackupService(signedIn: true);
    await pumpApp(
      tester,
      repository: await makeRepo(
        initial: {
          'backup.account': 'me@example.com',
          'backup.frequency': 'daily',
          'backup.lastAt': DateTime(2026, 11, 28, 8).toUtc().toIso8601String(),
        },
      ),
      backup: cloud,
      clock: AppClock(() => now),
    );
    expect(cloud.calls, ['restore']);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(cloud.calls, ['restore'], reason: 'backed up an hour ago');

    now = DateTime(2026, 11, 29, 10);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(cloud.calls, ['restore', 'upload']);
    expect(cloud.uploadsInteractive, [false]);
  });

  testWidgets('a due backup runs at launch', (tester) async {
    final cloud = FakeBackupService(signedIn: true);
    await openSettings(
      tester,
      cloud: cloud,
      prefs: {
        'backup.account': 'me@example.com',
        'backup.frequency': 'weekly',
        'backup.lastAt': '2026-11-01T08:00:00.000Z',
      },
    );
    expect(cloud.calls, ['restore', 'upload']);
    expect(find.text('Last backup: Today, 9:00 AM'), findsOneWidget);
    expect(find.text('Backed up to Google Drive.'), findsNothing);
  });

  testWidgets('web and desktop explain backup is phone-only', (tester) async {
    await pumpApp(tester, backup: FakeBackupService(isSupported: false));
    await openTab(tester, 'Settings');
    await scrollTo(tester, find.text('Cloud backup'));
    expect(
      find.text('Available in the Android and iPhone apps'),
      findsOneWidget,
    );
    expect(find.text('Back up now'), findsNothing);
  });
}
