/// How often the app backs up on its own. Off unless the user picks one.
enum BackupFrequency {
  off,
  daily,
  weekly;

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
