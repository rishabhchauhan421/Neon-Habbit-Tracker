import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/backup/backup_schedule.dart';

void main() {
  final now = DateTime(2026, 11, 28, 9);

  group('isDue', () {
    test('off is never due', () {
      expect(BackupFrequency.off.isDue(lastBackup: null, now: now), isFalse);
      expect(
        BackupFrequency.off.isDue(lastBackup: DateTime(2000), now: now),
        isFalse,
      );
    });

    test('daily and weekly are due when there is no backup yet', () {
      expect(BackupFrequency.daily.isDue(lastBackup: null, now: now), isTrue);
      expect(BackupFrequency.weekly.isDue(lastBackup: null, now: now), isTrue);
    });

    test('daily: due after about a day, with an hour of grace', () {
      bool due(Duration ago) =>
          BackupFrequency.daily.isDue(lastBackup: now.subtract(ago), now: now);
      expect(due(const Duration(hours: 12)), isFalse);
      expect(due(const Duration(hours: 22, minutes: 59)), isFalse);
      expect(due(const Duration(hours: 23)), isTrue);
      expect(due(const Duration(days: 3)), isTrue);
    });

    test('weekly: due after about a week', () {
      bool due(Duration ago) =>
          BackupFrequency.weekly.isDue(lastBackup: now.subtract(ago), now: now);
      expect(due(const Duration(days: 1)), isFalse);
      expect(due(const Duration(days: 6)), isFalse);
      expect(due(const Duration(days: 7)), isTrue);
    });

    test('a backup time in the future is not due', () {
      expect(
        BackupFrequency.daily.isDue(
          lastBackup: now.add(const Duration(hours: 2)),
          now: now,
        ),
        isFalse,
      );
    });
  });

  test('fromName reads saved names and defaults to off', () {
    expect(BackupFrequency.fromName('daily'), BackupFrequency.daily);
    expect(BackupFrequency.fromName('weekly'), BackupFrequency.weekly);
    expect(BackupFrequency.fromName('off'), BackupFrequency.off);
    expect(BackupFrequency.fromName(null), BackupFrequency.off);
    expect(BackupFrequency.fromName('hourly'), BackupFrequency.off);
  });

  test('intervals', () {
    expect(BackupFrequency.off.interval, isNull);
    expect(BackupFrequency.daily.interval, const Duration(days: 1));
    expect(BackupFrequency.weekly.interval, const Duration(days: 7));
  });
}
