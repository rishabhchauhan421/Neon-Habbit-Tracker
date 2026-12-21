import 'dart:convert';

import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:shared_preferences/shared_preferences.dart';

import '../backup/backup_schedule.dart';
import '../domain/app_settings.dart';
import '../l10n/l10n.dart' show languageNames;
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
  static const kLanguage = 'settings.language';
  static const kBackupFrequency = 'backup.frequency';
  static const kBackupLast = 'backup.lastAt';
  static const kBackupAccount = 'backup.account';
  static const kExactAlarmOffered = 'reminders.exactAlarmOffered';
  static const kUpdateSnoozedId = 'update.snoozedId';
  static const kUpdateSnoozedAt = 'update.snoozedAt';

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
    language: switch (_prefs.getString(kLanguage)) {
      final code? when languageNames.containsKey(code) => code,
      _ => null,
    },
  );

  Future<void> saveSettings(AppSettings s) async {
    await _prefs.setInt(kAccent, s.accentIndex);
    await _prefs.setBool(kWeekMonday, s.weekStartsMonday);
    await _prefs.setBool(kReminders, s.reminders);
    await _prefs.setBool(kCelebrations, s.celebrations);
    final language = s.language;
    if (language == null) {
      await _prefs.remove(kLanguage);
    } else {
      await _prefs.setString(kLanguage, language);
    }
  }

  /// Automatic backup schedule. Off unless the user turned it on.
  BackupFrequency loadBackupFrequency() =>
      BackupFrequency.fromName(_prefs.getString(kBackupFrequency));

  Future<void> saveBackupFrequency(BackupFrequency f) =>
      _prefs.setString(kBackupFrequency, f.name);

  /// When the last successful backup finished, on any trigger.
  DateTime? loadLastBackup() {
    final raw = _prefs.getString(kBackupLast);
    return raw == null ? null : DateTime.tryParse(raw)?.toLocal();
  }

  Future<void> saveLastBackup(DateTime? at) => at == null
      ? _prefs.remove(kBackupLast)
      : _prefs.setString(kBackupLast, at.toUtc().toIso8601String());

  /// The connected account's label, or null when not connected.
  String? loadBackupAccount() => _prefs.getString(kBackupAccount);

  Future<void> saveBackupAccount(String? account) => account == null
      ? _prefs.remove(kBackupAccount)
      : _prefs.setString(kBackupAccount, account);

  /// Whether the "ring on time?" prompt for exact alarms has been shown.
  bool loadExactAlarmOffered() => _prefs.getBool(kExactAlarmOffered) ?? false;

  Future<void> saveExactAlarmOffered() =>
      _prefs.setBool(kExactAlarmOffered, true);

  /// The release the user last said "Later" to, and when.
  ({String id, DateTime at})? loadUpdateSnooze() {
    final id = _prefs.getString(kUpdateSnoozedId);
    final at = DateTime.tryParse(_prefs.getString(kUpdateSnoozedAt) ?? '');
    return id == null || at == null ? null : (id: id, at: at.toLocal());
  }

  Future<void> saveUpdateSnooze(String id, DateTime at) async {
    await _prefs.setString(kUpdateSnoozedId, id);
    await _prefs.setString(kUpdateSnoozedAt, at.toUtc().toIso8601String());
  }
}
