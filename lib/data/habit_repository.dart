import 'dart:convert';

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/app_settings.dart';
import '../models/habit.dart';
import '../theme.dart';

/// Reads and writes habits and settings on the device.
class HabitRepository {
  HabitRepository(this._prefs);

  static const kHabits = 'habits.v1';
  static const kAccent = 'settings.accent';
  static const kWeekMonday = 'settings.weekStartsMonday';
  static const kReminders = 'settings.reminders';
  static const kCelebrations = 'settings.celebrations';

  final SharedPreferences _prefs;

  static Future<HabitRepository> open() async =>
      HabitRepository(await SharedPreferences.getInstance());

  /// Saved habits. Unreadable data loads as an empty list.
  List<Habit> loadHabits() {
    final raw = _prefs.getString(kHabits);
    if (raw == null) return const [];
    try {
      final list = jsonDecode(raw) as List;
      return [for (final e in list) Habit.fromJson(e as Map<String, dynamic>)];
    } on Object catch (e) {
      debugPrint('Could not read saved habits: $e');
      return const [];
    }
  }

  Future<void> saveHabits(List<Habit> habits) => _prefs.setString(
    kHabits,
    jsonEncode([for (final h in habits) h.toJson()]),
  );

  AppSettings loadSettings() => AppSettings(
    accentIndex: (_prefs.getInt(kAccent) ?? 0).clamp(0, Neon.accentCount - 1),
    weekStartsMonday: _prefs.getBool(kWeekMonday) ?? true,
    reminders: _prefs.getBool(kReminders) ?? true,
    celebrations: _prefs.getBool(kCelebrations) ?? true,
  );

  Future<void> saveSettings(AppSettings s) async {
    await _prefs.setInt(kAccent, s.accentIndex);
    await _prefs.setBool(kWeekMonday, s.weekStartsMonday);
    await _prefs.setBool(kReminders, s.reminders);
    await _prefs.setBool(kCelebrations, s.celebrations);
  }
}
