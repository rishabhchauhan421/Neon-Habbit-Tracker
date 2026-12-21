import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/habit_repository.dart';
import '../l10n/l10n.dart';
import '../reminders/reminder_plan.dart';
import '../reminders/reminder_scheduler.dart';
import 'app_clock.dart';
import 'habits_cubit.dart';
import 'settings_cubit.dart';

class RemindersState extends Equatable {
  const RemindersState({
    this.supported = true,
    this.permissions = ReminderPermissions.unknown,
    this.scheduled = 0,
    this.offerExactAlarms = false,
  });

  /// False on platforms without on-device reminders (web, desktop).
  final bool supported;
  final ReminderPermissions permissions;

  /// Reminders pending on the device.
  final int scheduled;

  /// Ask, once, whether reminders may ring at the exact minute.
  final bool offerExactAlarms;

  /// Notifications are known to be blocked.
  bool get blocked => supported && permissions.notifications == false;

  /// Notifications work but Android may deliver them up to an hour late.
  bool get inexact =>
      supported &&
      permissions.notifications == true &&
      permissions.exactAlarms == false;

  RemindersState copyWith({
    ReminderPermissions? permissions,
    int? scheduled,
    bool? offerExactAlarms,
  }) => RemindersState(
    supported: supported,
    permissions: permissions ?? this.permissions,
    scheduled: scheduled ?? this.scheduled,
    offerExactAlarms: offerExactAlarms ?? this.offerExactAlarms,
  );

  @override
  List<Object?> get props => [
    supported,
    permissions,
    scheduled,
    offerExactAlarms,
  ];
}

/// Keeps the device's scheduled reminders in step with the habits: every
/// habit with "Remind me" on rings at its time on its days, from the phone
/// itself. Reschedules whenever a habit or the Reminders setting changes,
/// and when the app resumes (new day, new time zone, permission changes).
class RemindersCubit extends Cubit<RemindersState> {
  RemindersCubit({
    required ReminderScheduler scheduler,
    required HabitRepository repository,
    required this._habits,
    required this._settings,
    required this._clock,
  }) : _scheduler = scheduler,
       _repo = repository,
       super(RemindersState(supported: scheduler.maxPending > 0));

  final ReminderScheduler _scheduler;
  final HabitRepository _repo;
  final HabitsCubit _habits;
  final SettingsCubit _settings;
  final AppClock _clock;

  final _subs = <StreamSubscription<Object?>>[];
  bool _started = false;
  bool? _remindersOn;
  String? _language;

  /// The running sync, and whether another one is wanted after it.
  Future<void>? _syncing;
  bool _again = false;

  Future<void> start() async {
    if (!state.supported || _started) return;
    _started = true;
    _remindersOn = _settings.state.reminders;
    _language = _settings.state.language;
    try {
      await _scheduler.init(resolveL10n(_settings.state.language));
      await _updatePermissions(await _scheduler.check());
    } on Object catch (e) {
      debugPrint('Reminders unavailable: $e');
    }
    _subs
      ..add(_habits.stream.listen((_) => sync()))
      ..add(
        _settings.stream.listen((s) {
          if (s.language != _language) {
            // Pending reminders and the channel name carry the old text.
            _language = s.language;
            _remindersOn = s.reminders;
            refresh();
          } else if (s.reminders != _remindersOn) {
            _remindersOn = s.reminders;
            sync();
          }
        }),
      );
    await sync();
  }

  /// The app came back, or the language changed: the day, time zone,
  /// permissions or text may be different.
  Future<void> refresh() async {
    if (!state.supported || isClosed) return;
    try {
      await _scheduler.init(resolveL10n(_settings.state.language));
      await _updatePermissions(await _scheduler.check());
    } on Object catch (e) {
      debugPrint('Reminder refresh failed: $e');
    }
    await sync();
  }

  /// The user just switched a reminder on (a habit's "Remind me", or the
  /// Settings switch): the moment to ask for notification permission, and
  /// then, once, whether Android may ring at the exact minute. Nothing is
  /// asked at launch.
  Future<void> reminderTurnedOn() async {
    if (!state.supported || isClosed) return;
    try {
      var p = state.permissions;
      if (!p.canNotify) {
        p = await _scheduler.requestNotifications();
        await _updatePermissions(p);
      }
      if (isClosed) return;
      if (p.canNotify &&
          p.exactAlarms == false &&
          !_repo.loadExactAlarmOffered()) {
        emit(state.copyWith(offerExactAlarms: true));
      }
    } on Object catch (e) {
      debugPrint('Could not ask for reminder permission: $e');
    }
    await sync();
  }

  /// The "Notifications are blocked" row: shows the system prompt, or the
  /// app's notification settings when the prompt was already declined.
  Future<void> allowNotifications() async {
    var p = await _scheduler.requestNotifications();
    if (!p.canNotify) {
      await _scheduler.openSettings();
      p = await _scheduler.check();
    }
    await _updatePermissions(p);
    await sync();
  }

  /// Opens Android's "Alarms & reminders" page.
  Future<void> allowExactAlarms() async {
    await _closeExactOffer();
    await _updatePermissions(await _scheduler.requestExactAlarms());
    await sync();
  }

  Future<void> dismissExactAlarmOffer() => _closeExactOffer();

  /// Reschedules from the current habits and settings. A burst of changes
  /// (a restore, several quick taps) is folded into one pass, plus one more
  /// for anything that arrives while it runs.
  Future<void> sync() {
    if (!state.supported || isClosed) return Future.value();
    if (_syncing != null) {
      _again = true;
      return _syncing!;
    }
    return _syncing = Future<void>.delayed(
      Duration.zero,
      _run,
    ).whenComplete(() => _syncing = null);
  }

  Future<void> _run() async {
    if (isClosed) return;
    do {
      _again = false;
      await _syncOnce();
    } while (_again && !isClosed);
  }

  Future<void> _syncOnce() async {
    final plan = planReminders(
      _habits.state.habits,
      now: _clock.now,
      l10n: resolveL10n(_settings.state.language),
      enabled: _settings.state.reminders,
      limit: _scheduler.maxPending,
    );
    try {
      await _scheduler.sync(plan, exact: state.permissions.canRingExactly);
      if (isClosed) return;
      emit(state.copyWith(scheduled: plan.length));
    } on Object catch (e) {
      debugPrint('Could not schedule reminders: $e');
    }
  }

  Future<void> _updatePermissions(ReminderPermissions p) async {
    if (isClosed) return;
    emit(state.copyWith(permissions: p));
  }

  Future<void> _closeExactOffer() async {
    await _repo.saveExactAlarmOffered();
    if (!isClosed) emit(state.copyWith(offerExactAlarms: false));
  }

  @override
  Future<void> close() async {
    for (final s in _subs) {
      await s.cancel();
    }
    return super.close();
  }
}
