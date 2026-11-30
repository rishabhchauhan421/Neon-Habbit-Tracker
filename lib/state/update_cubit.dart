import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/habit_repository.dart';
import '../updates/app_updater.dart';
import 'app_clock.dart';

enum UpdateStatus {
  /// Not checked yet.
  idle,
  checking,
  upToDate,
  available,

  /// Downloading in the background; the app stays usable.
  downloading,

  /// Downloaded; a restart installs it.
  ready,
  failed,
}

/// Which popup to show now, if any.
enum UpdatePrompt { none, available, restart }

class UpdateState extends Equatable {
  const UpdateState({
    this.supported = false,
    this.currentVersion,
    this.status = UpdateStatus.idle,
    this.update,
    this.prompt = UpdatePrompt.none,
  });

  /// False in debug builds and where there's no store to update from.
  final bool supported;

  /// The installed version, such as "1.0.0 (2)".
  final String? currentVersion;
  final UpdateStatus status;
  final AvailableUpdate? update;
  final UpdatePrompt prompt;

  UpdateState copyWith({
    String? currentVersion,
    UpdateStatus? status,
    AvailableUpdate? Function()? update,
    UpdatePrompt? prompt,
  }) => UpdateState(
    supported: supported,
    currentVersion: currentVersion ?? this.currentVersion,
    status: status ?? this.status,
    update: update != null ? update() : this.update,
    prompt: prompt ?? this.prompt,
  );

  @override
  List<Object?> get props => [
    supported,
    currentVersion,
    status,
    update,
    prompt,
  ];
}

/// Looks for a newer release when the app opens and when it comes back to
/// the foreground, and asks the user to update.
///
/// Doesn't nag: after "Later", the same release isn't offered again for
/// [snoozeFor]. A newer release, a critical one, or a check the user asked
/// for in Settings asks right away. Background checks run at most once per
/// [checkEvery].
class UpdateCubit extends Cubit<UpdateState> {
  UpdateCubit({
    required AppUpdater updater,
    required HabitRepository repository,
    required this._clock,
  }) : _updater = updater,
       _repo = repository,
       super(UpdateState(supported: updater.supported));

  static const snoozeFor = Duration(days: 3);
  static const checkEvery = Duration(hours: 6);

  final AppUpdater _updater;
  final HabitRepository _repo;
  final AppClock _clock;
  DateTime? _lastCheck;

  /// Reads the installed version and looks for an update.
  Future<void> start() async {
    final version = await _updater.currentVersion();
    if (isClosed) return;
    if (version != null) emit(state.copyWith(currentVersion: version));
    await check();
  }

  /// The app came back to the foreground.
  Future<void> resumed() async {
    final last = _lastCheck;
    if (last != null && _clock.now.difference(last) < checkEvery) return;
    await check();
  }

  /// Looks for an update. [manual] when the user asked, which shows the
  /// popup even for a release they said "Later" to.
  Future<void> check({bool manual = false}) async {
    if (!state.supported || state.status == UpdateStatus.checking) return;
    if (state.status == UpdateStatus.downloading) return;
    _lastCheck = _clock.now;
    if (manual) emit(state.copyWith(status: UpdateStatus.checking));
    final found = await _updater.check();
    if (isClosed) return;
    if (found == null) {
      emit(
        state.copyWith(
          status: UpdateStatus.upToDate,
          update: () => null,
          prompt: UpdatePrompt.none,
        ),
      );
    } else if (found.downloaded) {
      emit(
        state.copyWith(
          status: UpdateStatus.ready,
          update: () => found,
          prompt: UpdatePrompt.restart,
        ),
      );
    } else {
      final ask = manual || found.critical || !_snoozed(found);
      emit(
        state.copyWith(
          status: UpdateStatus.available,
          update: () => found,
          prompt: ask ? UpdatePrompt.available : UpdatePrompt.none,
        ),
      );
    }
  }

  bool _snoozed(AvailableUpdate u) {
    final s = _repo.loadUpdateSnooze();
    return s != null && s.id == u.id && _clock.now.difference(s.at) < snoozeFor;
  }

  /// "Later" on either popup.
  Future<void> later() async {
    final u = state.update;
    emit(state.copyWith(prompt: UpdatePrompt.none));
    if (u != null && state.status == UpdateStatus.available) {
      await _repo.saveUpdateSnooze(u.id, _clock.now);
    }
  }

  /// "Update": starts the download, the full-screen update or the store.
  Future<void> update() async {
    final u = state.update;
    if (u == null) return;
    if (u.downloaded || state.status == UpdateStatus.ready) {
      return restart();
    }
    emit(
      state.copyWith(
        status: u.critical ? state.status : UpdateStatus.downloading,
        prompt: UpdatePrompt.none,
      ),
    );
    final outcome = await _updater.start(u);
    if (isClosed) return;
    switch (outcome) {
      case UpdateOutcome.downloaded:
        emit(
          state.copyWith(
            status: UpdateStatus.ready,
            update: () => AvailableUpdate(
              id: u.id,
              version: u.version,
              critical: u.critical,
              downloaded: true,
            ),
            prompt: UpdatePrompt.restart,
          ),
        );
      case UpdateOutcome.started:
        emit(state.copyWith(status: UpdateStatus.available));
      case UpdateOutcome.declined:
        emit(
          state.copyWith(
            status: UpdateStatus.available,
            // A critical release keeps asking.
            prompt: u.critical ? UpdatePrompt.available : UpdatePrompt.none,
          ),
        );
        if (!u.critical) await _repo.saveUpdateSnooze(u.id, _clock.now);
      case UpdateOutcome.failed:
        emit(state.copyWith(status: UpdateStatus.failed));
    }
  }

  /// "Restart": installs the downloaded update. The app closes and
  /// reopens on the new version.
  Future<void> restart() async {
    emit(state.copyWith(prompt: UpdatePrompt.none));
    await _updater.install();
  }
}
