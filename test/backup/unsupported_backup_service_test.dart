import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/backup/backup_services.dart';
import 'package:neon_habit_tracker/backup/cloud_backup_service.dart';
import 'package:neon_habit_tracker/backup/google_drive_backup_service.dart';
import 'package:neon_habit_tracker/backup/icloud_backup_service.dart';
import 'package:flutter/foundation.dart';

void main() {
  test('unsupported service is off and explains itself', () async {
    final s = UnsupportedBackupService();
    expect(s.isSupported, isFalse);
    expect(await s.restoreSession(), isNull);
    expect(await s.latest(), isNull);
    await s.disconnect();
    for (final call in [s.connect, () => s.upload('x'), s.download]) {
      await expectLater(call(), throwsA(isA<BackupException>()));
    }
  });

  test('picks Google Drive on Android, iCloud on iOS, nothing elsewhere', () {
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(platformBackupService(), isA<GoogleDriveBackupService>());
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(platformBackupService(), isA<ICloudBackupService>());
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    expect(platformBackupService(), isA<UnsupportedBackupService>());
  });

  test('BackupException describes itself', () {
    expect('${const BackupException('x')}', 'BackupException: x');
  });
}
