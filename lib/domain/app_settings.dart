import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

import '../logic/dates.dart';
import '../logic/stats.dart';
import '../models/habit.dart';
import '../theme.dart';

/// User preferences from the Settings screen.
@immutable
class AppSettings extends Equatable {
  const AppSettings({
    this.accentIndex = 0,
    this.weekStartsMonday = true,
    this.reminders = true,
    this.celebrations = true,
    this.language,
  });

  /// Index into [Neon.palette]; one of the first [Neon.accentCount].
  final int accentIndex;
  final bool weekStartsMonday;
  final bool reminders;
  final bool celebrations;

  /// Language code of the app's text. Null: the phone's language.
  final String? language;

  Color get accent => Neon.palette[accentIndex];

  AppSettings copyWith({
    int? accentIndex,
    bool? weekStartsMonday,
    bool? reminders,
    bool? celebrations,
    String? Function()? language,
  }) => AppSettings(
    accentIndex: (accentIndex ?? this.accentIndex).clamp(
      0,
      Neon.accentCount - 1,
    ),
    weekStartsMonday: weekStartsMonday ?? this.weekStartsMonday,
    reminders: reminders ?? this.reminders,
    celebrations: celebrations ?? this.celebrations,
    language: language == null ? this.language : language(),
  );

  @override
  List<Object?> get props => [
    accentIndex,
    weekStartsMonday,
    reminders,
    celebrations,
    language,
  ];
}

/// Helpers that depend on the week-start setting.
extension SettingsHelpers on AppSettings {
  HabitStats stats(Habit h, DateTime today) =>
      HabitStats(h, today, weekStartsMonday: weekStartsMonday);

  DateTime weekStart(DateTime d) => startOfWeek(d, monday: weekStartsMonday);
}
