import 'package:equatable/equatable.dart';

/// The backup file as stored in the cloud.
class RemoteBackup extends Equatable {
  const RemoteBackup({required this.modifiedAt, this.sizeBytes});

  final DateTime modifiedAt;
  final int? sizeBytes;

  @override
  List<Object?> get props => [modifiedAt, sizeBytes];
}

/// Failures with their own wording in every language.
enum BackupProblem {
  accessDenied,
  signInCancelled,
  signInFailed,
  signInAgain,
  offline,
  storageFull,
  refused,
  serverProblem,
  iCloudOff,
  iCloudProblem,
  noBackup,
  notOurs,
  newerVersion,
  damaged,
}

/// A failure the user should hear about, in words they can act on.
class BackupException implements Exception {
  const BackupException(this.message, [this.problem]);

  /// In English, with any details from the server.
  final String message;

  /// What to say in other languages. Null for app setup mistakes, which
  /// only a developer can fix: those show [message].
  final BackupProblem? problem;

  @override
  String toString() => 'BackupException: $message';
}

/// Thrown when the user closes the sign-in sheet. Not an error worth showing.
class BackupCancelled implements Exception {
  const BackupCancelled();
}

/// Stores one backup file in the user's own cloud account.
abstract class CloudBackupService {
  /// "Google Drive" or "iCloud", shown in Settings.
  String get providerName;

  /// False on platforms with no cloud to back up to.
  bool get isSupported => true;

  /// Reconnects silently if the user connected before. Returns the account
  /// label (an email address, or the provider name), or null if not connected.
  Future<String?> restoreSession();

  /// Asks the user to connect, showing a sign-in sheet if needed. Returns the
  /// account label. Throws [BackupCancelled] or [BackupException].
  Future<String> connect();

  /// Forgets the account on this device. The backup file stays in the cloud.
  Future<void> disconnect();

  /// Replaces the backup file with [contents]. When [interactive] is false
  /// (automatic backups) no sign-in sheet is shown; a lapsed sign-in fails
  /// with a [BackupException] instead.
  Future<RemoteBackup> upload(String contents, {bool interactive = true});

  /// The backup file's details, or null if there is no backup yet.
  Future<RemoteBackup?> latest();

  /// The backup file's contents. Throws [BackupException] if there is none.
  Future<String> download();
}

/// Used on web and desktop, where there is no cloud backup.
class UnsupportedBackupService extends CloudBackupService {
  @override
  String get providerName => 'Cloud backup';

  @override
  bool get isSupported => false;

  static const _error = BackupException(
    'Cloud backup is available on Android and iPhone.',
  );

  @override
  Future<String?> restoreSession() async => null;

  @override
  Future<String> connect() => Future.error(_error);

  @override
  Future<void> disconnect() async {}

  @override
  Future<RemoteBackup> upload(String contents, {bool interactive = true}) =>
      Future.error(_error);

  @override
  Future<RemoteBackup?> latest() async => null;

  @override
  Future<String> download() => Future.error(_error);
}
