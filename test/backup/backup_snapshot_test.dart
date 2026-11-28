import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/backup/backup_snapshot.dart';
import 'package:neon_habit_tracker/domain/app_settings.dart';

import '../helpers.dart';

void main() {
  final snap = BackupSnapshot(
    createdAt: DateTime(2026, 11, 28, 9, 30),
    habits: [
      tickHabit(id: 'a', name: 'Run', daysAgo: [0, 1, 2]),
      tickHabit(id: 'b', name: 'Read').copyWith(archived: true),
    ],
    settings: const AppSettings(
      accentIndex: 2,
      weekStartsMonday: false,
      reminders: false,
    ),
  );

  test('round-trips habits, history and settings', () {
    final back = BackupSnapshot.decode(snap.encode());
    expect(back, snap);
    expect(back.habits.first.isDoneOn(today), isTrue);
    expect(back.habits.last.archived, isTrue);
    expect(back.settings.weekStartsMonday, isFalse);
  });

  test('stores the time in UTC and reads it back as local time', () {
    final json = jsonDecode(snap.encode()) as Map<String, dynamic>;
    expect(json['createdAt'], endsWith('Z'));
    expect(json['version'], BackupSnapshot.formatVersion);
    expect(json['app'], 'neon_habit_tracker');
    expect(BackupSnapshot.decode(snap.encode()).createdAt.isUtc, isFalse);
  });

  test('habit list is unmodifiable', () {
    expect(() => snap.habits.add(tickHabit()), throwsUnsupportedError);
  });

  test('an empty backup is fine', () {
    final empty = BackupSnapshot(
      createdAt: DateTime(2026),
      habits: const [],
      settings: const AppSettings(),
    );
    expect(BackupSnapshot.decode(empty.encode()), empty);
  });

  test('missing settings fall back to defaults; bad accent is clamped', () {
    final raw = jsonEncode({
      'app': 'neon_habit_tracker',
      'version': 1,
      'createdAt': '2026-11-28T09:00:00Z',
      'habits': <Object>[],
    });
    expect(BackupSnapshot.decode(raw).settings, const AppSettings());
    final clamped = jsonEncode({
      'app': 'neon_habit_tracker',
      'version': 1,
      'createdAt': '2026-11-28T09:00:00Z',
      'habits': <Object>[],
      'settings': {'accentIndex': 99},
    });
    expect(BackupSnapshot.decode(clamped).settings.accentIndex, lessThan(99));
  });

  group('rejects', () {
    void rejects(String raw, String message) => expect(
      () => BackupSnapshot.decode(raw),
      throwsA(
        isA<FormatException>().having(
          (e) => e.message,
          'message',
          contains(message),
        ),
      ),
    );

    test('text that is not JSON', () => rejects('nope', 'not valid JSON'));

    test('JSON from another app', () {
      rejects('[]', 'not a Neon Habit Tracker backup');
      rejects(jsonEncode({'app': 'other'}), 'not a Neon Habit Tracker backup');
    });

    test('a newer format', () {
      rejects(
        jsonEncode({'app': 'neon_habit_tracker', 'version': 99}),
        'newer version',
      );
      rejects(
        jsonEncode({'app': 'neon_habit_tracker', 'version': 'x'}),
        'newer version',
      );
    });

    test('a damaged file', () {
      rejects(
        jsonEncode({
          'app': 'neon_habit_tracker',
          'version': 1,
          'createdAt': 'yesterday',
          'habits': <Object>[],
        }),
        'damaged',
      );
      rejects(
        jsonEncode({
          'app': 'neon_habit_tracker',
          'version': 1,
          'createdAt': '2026-11-28T09:00:00Z',
          'habits': [1, 2],
        }),
        'damaged',
      );
    });
  });
}
