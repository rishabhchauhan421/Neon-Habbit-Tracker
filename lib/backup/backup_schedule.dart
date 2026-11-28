import '../logic/dates.dart';

/// How often the app backs up on its own. Off unless the user picks one.
enum BackupFrequency {
  off('Off'),
  daily('Daily'),
  weekly('Weekly');

  const BackupFrequency(this.label);

  final String label;

  Duration? get interval => switch (this) {
    off => null,
    daily => const Duration(days: 1),
    weekly => const Duration(days: 7),
  };

  static BackupFrequency fromName(String? name) => BackupFrequency.values
      .firstWhere((f) => f.name == name, orElse: () => BackupFrequency.off);

  /// Whether an automatic backup should run at [now], given the time of the
  /// last successful one. A small grace period lets a daily backup run at
  /// roughly the same time each day instead of drifting later.
  bool isDue({required DateTime? lastBackup, required DateTime now}) {
    final i = interval;
    if (i == null) return false;
    if (lastBackup == null) return true;
    return now.difference(lastBackup) >= i - const Duration(hours: 1);
  }
}

/// "Today, 9:05 AM", "Yesterday, 6:30 PM" or "21 Nov, 8:00 AM".
String backupTimeLabel(DateTime at, DateTime now) {
  final h = at.hour % 12 == 0 ? 12 : at.hour % 12;
  final time =
      '$h:${at.minute.toString().padLeft(2, '0')} '
      '${at.hour < 12 ? 'AM' : 'PM'}';
  final day = DateTime(at.year, at.month, at.day);
  final today = DateTime(now.year, now.month, now.day);
  final diff = today.difference(day).inDays;
  final date = switch (diff) {
    0 => 'Today',
    1 => 'Yesterday',
    _ =>
      '${at.day} ${shortMonth(at.month)}'
          '${at.year == now.year ? '' : ' ${at.year}'}',
  };
  return '$date, $time';
}
