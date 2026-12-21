import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../backup/backup_schedule.dart';
import '../backup/backup_snapshot.dart';
import '../backup/cloud_backup_service.dart';
import '../data/habit_repository.dart';
import '../l10n/l10n.dart';
import 'app_clock.dart';
import 'habits_cubit.dart';
import 'settings_cubit.dart';

enum BackupActivity { idle, connecting, backingUp, checking, restoring }

/// A one-time message for a snackbar. [id] changes each time, so the same
/// text shown twice still counts as a new message.
class BackupNotice extends Equatable {
  const BackupNotice(this.id, this.text, {this.isError = false});

  final int id;
  final String text;
  final bool isError;

  @override
  List<Object?> get props => [id, text, isError];
}

class BackupState extends Equatable {
  const BackupState({
    required this.providerName,
    this.supported = true,
    this.account,
    this.frequency = BackupFrequency.off,
    this.lastBackupAt,
    this.activity = BackupActivity.idle,
    this.lastError,
    this.notice,
  });

  final String providerName;
  final bool supported;

  /// The connected account (an email for Google, "iCloud" on iPhone).
  final String? account;
  final BackupFrequency frequency;
  final DateTime? lastBackupAt;
  final BackupActivity activity;

  /// Why the last automatic backup failed, shown under "Back up now" until
  /// a backup succeeds.
  final String? lastError;
  final BackupNotice? notice;

  bool get connected => account != null;
  bool get busy => activity != BackupActivity.idle;

  BackupState copyWith({
    String? Function()? account,
    BackupFrequency? frequency,
    DateTime? Function()? lastBackupAt,
    BackupActivity? activity,
    String? Function()? lastError,
    BackupNotice? Function()? notice,
  }) => BackupState(
    providerName: providerName,
    supported: supported,
    account: account == null ? this.account : account(),
    frequency: frequency ?? this.frequency,
    lastBackupAt: lastBackupAt == null ? this.lastBackupAt : lastBackupAt(),
    activity: activity ?? this.activity,
    lastError: lastError == null ? this.lastError : lastError(),
    notice: notice == null ? this.notice : notice(),
  );

  @override
  List<Object?> get props => [
    providerName,
    supported,
    account,
    frequency,
    lastBackupAt,
    activity,
    lastError,
    notice,
  ];
}

/// Optional cloud backup. Nothing leaves the device until the user taps
/// "Back up now" or picks a daily or weekly schedule.
///
/// Scheduled backups run when the app starts or comes back to the
/// foreground and the last backup is older than the schedule allows.
class BackupCubit extends Cubit<BackupState> {
  BackupCubit({
    required CloudBackupService service,
    required HabitRepository repository,
    required this._habits,
    required this._settings,
    required this._clock,
  }) : _service = service,
       _repo = repository,
       super(
         BackupState(
           providerName: service.providerName,
           supported: service.isSupported,
           account: service.isSupported ? repository.loadBackupAccount() : null,
           frequency: service.isSupported
               ? repository.loadBackupFrequency()
               : BackupFrequency.off,
           lastBackupAt: repository.loadLastBackup(),
         ),
       );

  final CloudBackupService _service;
  final HabitRepository _repo;
  final HabitsCubit _habits;
  final SettingsCubit _settings;
  final AppClock _clock;
  var _noticeId = 0;

  /// Called once at launch: reconnects quietly if the user connected before,
  /// then backs up if a scheduled backup is due.
  Future<void> start() async {
    if (!state.supported || !state.connected) return;
    String? account;
    try {
      account = await _service.restoreSession();
    } on Object {
      account = null;
    }
    if (isClosed) return;
    if (account != null && account != state.account) {
      emit(state.copyWith(account: () => account));
      await _repo.saveBackupAccount(account);
    }
    // A lapsed Google sign-in keeps the saved account: the next backup asks
    // the user to sign in again rather than silently turning backup off.
    await runIfDue();
  }

  /// Backs up if the schedule says one is due. Safe to call often.
  Future<void> runIfDue() async {
    if (!state.connected || state.busy) return;
    if (!state.frequency.isDue(
      lastBackup: state.lastBackupAt,
      now: _clock.now,
    )) {
      return;
    }
    await backUpNow(automatic: true);
  }

  /// Connects the account. Returns whether it is connected afterwards.
  Future<bool> connect() async {
    if (state.busy) return state.connected;
    emit(state.copyWith(activity: BackupActivity.connecting));
    try {
      final account = await _service.connect();
      await _repo.saveBackupAccount(account);
      emit(
        state.copyWith(
          account: () => account,
          activity: BackupActivity.idle,
          notice: () =>
              _notice(_l10n.connectedTo(provider: state.providerName)),
        ),
      );
      return true;
    } on BackupCancelled {
      emit(state.copyWith(activity: BackupActivity.idle));
      return false;
    } on Object catch (e) {
      emit(
        state.copyWith(
          activity: BackupActivity.idle,
          notice: () => _notice(_describe(e), isError: true),
        ),
      );
      return false;
    }
  }

  /// Forgets the account and turns scheduled backups off. The backup file
  /// stays in the cloud so it can be restored later.
  Future<void> disconnect() async {
    if (state.busy) return;
    try {
      await _service.disconnect();
    } on Object {
      // Forget the account locally even if the plugin complains.
    }
    await _repo.saveBackupAccount(null);
    await _repo.saveBackupFrequency(BackupFrequency.off);
    emit(
      state.copyWith(
        account: () => null,
        frequency: BackupFrequency.off,
        lastError: () => null,
        notice: () => _notice(_l10n.disconnectedNotice),
      ),
    );
  }

  /// Picks the schedule. Turning it on connects first if needed, and backs
  /// up straight away when no backup exists yet.
  Future<void> setFrequency(BackupFrequency f) async {
    if (f == state.frequency || state.busy) return;
    if (f != BackupFrequency.off && !state.connected) {
      if (!await connect()) return;
    }
    await _repo.saveBackupFrequency(f);
    emit(state.copyWith(frequency: f));
    await runIfDue();
  }

  /// Uploads the current habits and settings. [automatic] backups never
  /// show a sign-in sheet and report failures quietly in [BackupState.lastError].
  Future<void> backUpNow({bool automatic = false}) async {
    if (state.busy) return;
    if (!state.connected) {
      if (automatic || !await connect()) return;
    }
    emit(state.copyWith(activity: BackupActivity.backingUp));
    final snapshot = BackupSnapshot(
      createdAt: _clock.now,
      habits: _habits.state.habits,
      settings: _settings.state,
    );
    try {
      await _service.upload(snapshot.encode(), interactive: !automatic);
      final at = _clock.now;
      await _repo.saveLastBackup(at);
      emit(
        state.copyWith(
          activity: BackupActivity.idle,
          lastBackupAt: () => at,
          lastError: () => null,
          notice: automatic
              ? null
              : () => _notice(_l10n.backedUpTo(provider: state.providerName)),
        ),
      );
    } on BackupCancelled {
      emit(state.copyWith(activity: BackupActivity.idle));
    } on Object catch (e) {
      final text = _describe(e);
      emit(
        state.copyWith(
          activity: BackupActivity.idle,
          lastError: () => text,
          notice: automatic ? null : () => _notice(text, isError: true),
        ),
      );
    }
  }

  /// Looks up the backup in the cloud, to show its date before restoring.
  /// Returns null (and shows why) when there is nothing to restore.
  Future<RemoteBackup?> findBackup() async {
    if (state.busy) return null;
    if (!state.connected && !await connect()) return null;
    emit(state.copyWith(activity: BackupActivity.checking));
    try {
      final remote = await _service.latest();
      emit(
        state.copyWith(
          activity: BackupActivity.idle,
          notice: remote == null
              ? () => _notice(_l10n.noBackupIn(provider: state.providerName))
              : null,
        ),
      );
      return remote;
    } on Object catch (e) {
      emit(
        state.copyWith(
          activity: BackupActivity.idle,
          notice: () => _notice(_describe(e), isError: true),
        ),
      );
      return null;
    }
  }

  /// Replaces this device's habits and settings with the backup's.
  Future<bool> restore() async {
    if (state.busy) return false;
    emit(state.copyWith(activity: BackupActivity.restoring));
    try {
      final snapshot = BackupSnapshot.decode(await _service.download());
      _habits.replaceAll(snapshot.habits);
      _settings.replace(snapshot.settings);
      final n = snapshot.habits.length;
      emit(
        state.copyWith(
          activity: BackupActivity.idle,
          notice: () => _notice(_l10n.restoredHabits(count: n)),
        ),
      );
      return true;
    } on Object catch (e) {
      emit(
        state.copyWith(
          activity: BackupActivity.idle,
          notice: () => _notice(_describe(e), isError: true),
        ),
      );
      return false;
    }
  }

  BackupNotice _notice(String text, {bool isError = false}) =>
      BackupNotice(++_noticeId, text, isError: isError);

  AppLocalizations get _l10n => resolveL10n(_settings.state.language);

  String _describe(Object e) {
    final l10n = _l10n;
    final (String? message, BackupProblem? problem) = switch (e) {
      BackupException(:final message, :final problem) => (message, problem),
      BackupFileException(:final message, :final problem) => (message, problem),
      _ => (null, null),
    };
    // The English message may carry extra details, so prefer it in English.
    if (message != null && (problem == null || l10n.localeName == 'en')) {
      return message;
    }
    return switch (problem) {
      null => l10n.backupFailed,
      BackupProblem.accessDenied => l10n.backupAccessDenied,
      BackupProblem.signInCancelled => l10n.backupSignInCancelled,
      BackupProblem.signInFailed => l10n.backupSignInFailed,
      BackupProblem.signInAgain => l10n.backupSignInAgain,
      BackupProblem.offline => l10n.backupOffline,
      BackupProblem.storageFull => l10n.backupStorageFull,
      BackupProblem.refused => l10n.backupRefused,
      BackupProblem.serverProblem => l10n.backupServerProblem,
      BackupProblem.iCloudOff => l10n.backupICloudOff,
      BackupProblem.iCloudProblem => l10n.backupICloudProblem,
      BackupProblem.noBackup => l10n.noBackupIn(provider: state.providerName),
      BackupProblem.notOurs => l10n.backupNotOurs,
      BackupProblem.newerVersion => l10n.backupNewerVersion,
      BackupProblem.damaged => l10n.backupDamaged,
    };
  }
}
