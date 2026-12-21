import 'package:icloud_storage_plus/icloud_storage.dart';

import 'cloud_backup_service.dart';

/// The parts of the iCloud plugin the backup needs, so tests can fake them.
abstract class ICloudFiles {
  Future<bool> available();
  Future<void> write(String path, String contents);
  Future<String?> read(String path);
  Future<DateTime?> modifiedAt(String path);
}

/// [ICloudFiles] backed by the icloud_storage_plus plugin.
class PluginICloudFiles implements ICloudFiles {
  const PluginICloudFiles(this.containerId);

  /// Must match the iCloud container in Runner.entitlements and the Apple
  /// Developer portal.
  final String containerId;

  @override
  Future<bool> available() => ICloudStorage.icloudAvailable();

  @override
  Future<void> write(String path, String contents) =>
      ICloudStorage.writeInPlace(
        containerId: containerId,
        relativePath: path,
        contents: contents,
      );

  @override
  Future<String?> read(String path) async {
    try {
      return await ICloudStorage.readInPlace(
        containerId: containerId,
        relativePath: path,
      );
    } on ICloudItemNotFoundException {
      return null;
    }
  }

  @override
  Future<DateTime?> modifiedAt(String path) async {
    final m = await ICloudStorage.getItemMetadata(
      containerId: containerId,
      relativePath: path,
    );
    if (m == null) return null;
    return m.contentChangeDate ?? m.creationDate ?? DateTime.now();
  }
}

/// Backs up to the app's private iCloud container. There is no sign-in:
/// it uses the Apple ID the iPhone is signed in with.
class ICloudBackupService extends CloudBackupService {
  ICloudBackupService(this._files);

  /// Outside `Documents/`, so it stays hidden from the Files app.
  static const path = 'backup/neon-habit-backup.json';

  final ICloudFiles _files;

  @override
  String get providerName => 'iCloud';

  static const _unavailable = BackupException(
    'iCloud is off. Sign in to iCloud and turn on iCloud Drive in the '
    'iPhone Settings app.',
    BackupProblem.iCloudOff,
  );

  Future<void> _ensure() async {
    if (!await _guard(_files.available)) throw _unavailable;
  }

  @override
  Future<String?> restoreSession() async =>
      await _safeAvailable() ? providerName : null;

  @override
  Future<String> connect() async {
    await _ensure();
    return providerName;
  }

  @override
  Future<void> disconnect() async {}

  @override
  Future<RemoteBackup> upload(
    String contents, {
    bool interactive = true,
  }) async {
    await _ensure();
    await _guard(() => _files.write(path, contents));
    return RemoteBackup(
      modifiedAt: await _guard(() => _files.modifiedAt(path)) ?? DateTime.now(),
      sizeBytes: contents.length,
    );
  }

  @override
  Future<RemoteBackup?> latest() async {
    await _ensure();
    final at = await _guard(() => _files.modifiedAt(path));
    return at == null ? null : RemoteBackup(modifiedAt: at);
  }

  @override
  Future<String> download() async {
    await _ensure();
    final s = await _guard(() => _files.read(path));
    if (s == null) {
      throw const BackupException(
        'There is no backup in iCloud yet.',
        BackupProblem.noBackup,
      );
    }
    return s;
  }

  Future<bool> _safeAvailable() async {
    try {
      return await _files.available();
    } on Object {
      return false;
    }
  }

  static Future<T> _guard<T>(Future<T> Function() op) async {
    try {
      return await op();
    } on BackupException {
      rethrow;
    } on Object catch (e) {
      throw BackupException(
        'iCloud had a problem: $e',
        BackupProblem.iCloudProblem,
      );
    }
  }
}
