import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/backup/backup_schedule.dart';
import 'package:neon_habit_tracker/data/habit_repository.dart';
import 'package:neon_habit_tracker/data/sample_habits.dart';
import 'package:neon_habit_tracker/domain/app_settings.dart';

import '../helpers.dart';

void main() {
  test('habits round trip through preferences', () async {
    final repo = await makeRepo();
    final habits = [
      tickHabit(id: 'a', daysAgo: [0, 1]),
      measurableHabit(id: 'b', values: {0: 3}).withValue(today, 3, note: 'ok'),
    ];
    await repo.saveHabits(habits);
    expect((await reopenRepo()).loadHabits(), habits);
  });

  test('nothing saved loads as empty', () async {
    expect((await makeRepo()).loadHabits(), isEmpty);
  });

  test('corrupt or wrong-shaped data loads as empty', () async {
    for (final bad in ['{not json', '{"a":1}', '[1,2]', '[{"name":"x"}]']) {
      final repo = await makeRepo(initial: {HabitRepository.kHabits: bad});
      expect(repo.loadHabits(), isEmpty, reason: bad);
    }
  });

  test('settings round trip', () async {
    final repo = await makeRepo();
    const s = AppSettings(
      accentIndex: 3,
      weekStartsMonday: false,
      reminders: false,
      celebrations: false,
    );
    await repo.saveSettings(s);
    expect((await reopenRepo()).loadSettings(), s);
  });

  test('settings default when nothing is saved', () async {
    expect((await makeRepo()).loadSettings(), const AppSettings());
  });

  group('sample habits', () {
    test('cover tick, measurable, quit, weekly and monthly', () {
      final list = sampleHabits(today);
      expect(list.map((h) => h.id).toSet(), hasLength(list.length));
      expect(list.any((h) => !h.isMeasurable), isTrue);
      expect(list.any((h) => h.isMeasurable), isTrue);
      expect(list.any((h) => h.isQuit), isTrue);
      expect(list.any((h) => h.isWeekly), isTrue);
      expect(list.any((h) => h.isMonthly), isTrue);
    });

    test('are deterministic', () {
      expect(sampleHabits(today), sampleHabits(today));
    });

    test('match the streaks shown in the design', () {
      final byId = {for (final h in sampleHabits(today)) h.id: h};
      const s = AppSettings();
      expect(s.stats(byId['sample-piano']!, today).currentStreak, 12);
      expect(s.stats(byId['sample-smoke']!, today).currentStreak, 9);
      expect(byId['sample-run']!.valueOn(today), 3.5);
      expect(byId['sample-water']!.valueOn(today), 5);
    });

    test('have no logs after today', () {
      for (final h in sampleHabits(today)) {
        for (final k in h.log.keys) {
          expect(k.compareTo('2026-11-28') <= 0, isTrue, reason: '${h.id} $k');
        }
      }
    });
  });

  group('backup prefs', () {
    test('default to off, never backed up, not connected', () async {
      final repo = await makeRepo();
      expect(repo.loadBackupFrequency(), BackupFrequency.off);
      expect(repo.loadLastBackup(), isNull);
      expect(repo.loadBackupAccount(), isNull);
    });

    test('survive a restart, and can be cleared', () async {
      final repo = await makeRepo();
      final at = DateTime(2026, 11, 28, 9, 15);
      await repo.saveBackupFrequency(BackupFrequency.weekly);
      await repo.saveLastBackup(at);
      await repo.saveBackupAccount('me@example.com');
      final again = await reopenRepo();
      expect(again.loadBackupFrequency(), BackupFrequency.weekly);
      expect(again.loadLastBackup(), at);
      expect(again.loadBackupAccount(), 'me@example.com');
      await again.saveLastBackup(null);
      await again.saveBackupAccount(null);
      expect(again.loadLastBackup(), isNull);
      expect(again.loadBackupAccount(), isNull);
    });

    test('unreadable values fall back safely', () async {
      final repo = await makeRepo(
        initial: {
          HabitRepository.kBackupFrequency: 'hourly',
          HabitRepository.kBackupLast: 'not a date',
        },
      );
      expect(repo.loadBackupFrequency(), BackupFrequency.off);
      expect(repo.loadLastBackup(), isNull);
    });
  });
}
