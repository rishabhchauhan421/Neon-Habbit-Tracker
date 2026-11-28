import 'package:neon_habit_tracker/backup/cloud_backup_service.dart';

/// An in-memory cloud. Set the `fail…` fields to make the next call throw.
class FakeBackupService extends CloudBackupService {
  FakeBackupService({
    this.providerName = 'Google Drive',
    this.account = 'me@example.com',
    this.stored,
    this.storedAt,
    this.signedIn = false,
    this.isSupported = true,
  });

  @override
  final String providerName;

  @override
  final bool isSupported;

  final String account;
  bool signedIn;
  String? stored;
  DateTime? storedAt;

  /// When set, the next connect / upload / latest / download throws it.
  Object? failConnect, failUpload, failLatest, failDownload;
  bool cancelConnect = false;

  final calls = <String>[];
  final uploadsInteractive = <bool>[];

  DateTime Function() now = () => DateTime(2026, 11, 28, 9);

  Object? _take(Object? Function() get, void Function() clear) {
    final e = get();
    clear();
    return e;
  }

  @override
  Future<String?> restoreSession() async {
    calls.add('restore');
    return signedIn ? account : null;
  }

  @override
  Future<String> connect() async {
    calls.add('connect');
    if (cancelConnect) throw const BackupCancelled();
    final e = _take(() => failConnect, () => failConnect = null);
    if (e != null) throw e;
    signedIn = true;
    return account;
  }

  @override
  Future<void> disconnect() async {
    calls.add('disconnect');
    signedIn = false;
  }

  @override
  Future<RemoteBackup> upload(
    String contents, {
    bool interactive = true,
  }) async {
    calls.add('upload');
    uploadsInteractive.add(interactive);
    final e = _take(() => failUpload, () => failUpload = null);
    if (e != null) throw e;
    stored = contents;
    storedAt = now();
    return RemoteBackup(modifiedAt: storedAt!, sizeBytes: contents.length);
  }

  @override
  Future<RemoteBackup?> latest() async {
    calls.add('latest');
    final e = _take(() => failLatest, () => failLatest = null);
    if (e != null) throw e;
    return stored == null ? null : RemoteBackup(modifiedAt: storedAt ?? now());
  }

  @override
  Future<String> download() async {
    calls.add('download');
    final e = _take(() => failDownload, () => failDownload = null);
    if (e != null) throw e;
    if (stored == null) throw const BackupException('No backup.');
    return stored!;
  }
}
