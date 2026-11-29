import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/backup/cloud_backup_service.dart';
import 'package:neon_habit_tracker/backup/icloud_backup_service.dart';

class FakeICloudFiles implements ICloudFiles {
  bool isAvailable = true;
  Object? error;
  final files = <String, String>{};
  final times = <String, DateTime>{};

  @override
  Future<bool> available() async => isAvailable;

  @override
  Future<void> write(String path, String contents) async {
    if (error != null) throw error!;
    files[path] = contents;
    times[path] = DateTime(2026, 11, 28, 9);
  }

  @override
  Future<String?> read(String path) async {
    if (error != null) throw error!;
    return files[path];
  }

  @override
  Future<DateTime?> modifiedAt(String path) async => times[path];
}

void main() {
  late FakeICloudFiles files;
  late ICloudBackupService s;

  setUp(() {
    files = FakeICloudFiles();
    s = ICloudBackupService(files);
  });

  test('is called iCloud and keeps the file out of the Files app', () {
    expect(s.providerName, 'iCloud');
    expect(ICloudBackupService.path, isNot(startsWith('Documents/')));
  });

  test('connects without sign-in when iCloud is on', () async {
    expect(await s.restoreSession(), 'iCloud');
    expect(await s.connect(), 'iCloud');
    await s.disconnect();
  });

  test('explains what to do when iCloud is off', () async {
    files.isAvailable = false;
    expect(await s.restoreSession(), isNull);
    for (final call in [s.connect, () => s.upload('x'), s.latest, s.download]) {
      await expectLater(
        call(),
        throwsA(
          isA<BackupException>().having(
            (e) => e.message,
            'message',
            contains('iCloud Drive'),
          ),
        ),
      );
    }
  });

  test('upload, latest and download', () async {
    expect(await s.latest(), isNull);
    await expectLater(s.download(), throwsA(isA<BackupException>()));
    final info = await s.upload('hello');
    expect(info.modifiedAt, DateTime(2026, 11, 28, 9));
    expect(info.sizeBytes, 5);
    expect(files.files[ICloudBackupService.path], 'hello');
    expect((await s.latest())!.modifiedAt, DateTime(2026, 11, 28, 9));
    expect(await s.download(), 'hello');
  });

  test('plugin errors become BackupExceptions', () async {
    files.error = StateError('disk full');
    await expectLater(
      s.upload('x'),
      throwsA(
        isA<BackupException>().having(
          (e) => e.message,
          'message',
          contains('disk full'),
        ),
      ),
    );
    await expectLater(s.download(), throwsA(isA<BackupException>()));
  });

  test('restoreSession treats a plugin error as not connected', () async {
    final broken = ICloudBackupService(_ThrowingFiles());
    expect(await broken.restoreSession(), isNull);
  });
}

class _ThrowingFiles extends FakeICloudFiles {
  @override
  Future<bool> available() => throw StateError('no entitlement');
}
