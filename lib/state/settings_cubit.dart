import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/habit_repository.dart';
import '../domain/app_settings.dart';

/// Settings screen state. Every change is saved.
class SettingsCubit extends Cubit<AppSettings> {
  SettingsCubit(this._repo) : super(_repo.loadSettings());

  final HabitRepository _repo;

  void setAccent(int index) => _set(state.copyWith(accentIndex: index));

  void setWeekStartsMonday(bool value) =>
      _set(state.copyWith(weekStartsMonday: value));

  void setReminders(bool value) => _set(state.copyWith(reminders: value));

  void setCelebrations(bool value) => _set(state.copyWith(celebrations: value));

  /// Swaps in restored settings.
  void replace(AppSettings settings) => _set(settings);

  void _set(AppSettings next) {
    if (next == state) return;
    emit(next);
    _repo.saveSettings(next);
  }
}
