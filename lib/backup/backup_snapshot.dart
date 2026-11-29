import 'dart:convert';

import 'package:equatable/equatable.dart';

import '../domain/app_settings.dart';
import '../models/habit.dart';

/// Everything a backup holds: the habits with their history and the user's
/// preferences. Backup preferences themselves are not included, so restoring
/// never turns a schedule on or off.
class BackupSnapshot extends Equatable {
  BackupSnapshot({
    required this.createdAt,
    required List<Habit> habits,
    required this.settings,
  }) : habits = List.unmodifiable(habits);

  /// Bumped when the file layout changes in a way older apps can't read.
  static const formatVersion = 1;

  final DateTime createdAt;
  final List<Habit> habits;
  final AppSettings settings;

  Map<String, dynamic> toJson() => {
    'app': 'neon_habit_tracker',
    'version': formatVersion,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'habits': [for (final h in habits) h.toJson()],
    'settings': {
      'accentIndex': settings.accentIndex,
      'weekStartsMonday': settings.weekStartsMonday,
      'reminders': settings.reminders,
      'celebrations': settings.celebrations,
    },
  };

  String encode() => jsonEncode(toJson());

  /// Reads a backup file. Throws [FormatException] when the file isn't a
  /// Neon Habit Tracker backup or was written by a newer app version.
  static BackupSnapshot decode(String raw) {
    final Object? json;
    try {
      json = jsonDecode(raw);
    } on FormatException {
      throw const FormatException('The backup file is not valid JSON.');
    }
    if (json is! Map<String, dynamic> || json['app'] != 'neon_habit_tracker') {
      throw const FormatException('This is not a Neon Habit Tracker backup.');
    }
    final version = json['version'];
    if (version is! int || version > formatVersion) {
      throw const FormatException(
        'This backup was made by a newer version of the app. Update the app '
        'to restore it.',
      );
    }
    try {
      final s = (json['settings'] as Map<String, dynamic>?) ?? const {};
      return BackupSnapshot(
        createdAt: DateTime.parse(json['createdAt'] as String).toLocal(),
        habits: [
          for (final e in json['habits'] as List)
            Habit.fromJson(e as Map<String, dynamic>),
        ],
        settings: const AppSettings().copyWith(
          accentIndex: s['accentIndex'] as int?,
          weekStartsMonday: s['weekStartsMonday'] as bool?,
          reminders: s['reminders'] as bool?,
          celebrations: s['celebrations'] as bool?,
        ),
      );
    } on Object {
      throw const FormatException('The backup file is damaged.');
    }
  }

  @override
  List<Object?> get props => [createdAt, habits, settings];
}
