import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/data/habit_repository.dart';
import 'package:neon_habit_tracker/domain/app_settings.dart';
import 'package:neon_habit_tracker/state/settings_cubit.dart';
import 'package:neon_habit_tracker/theme.dart';

import '../helpers.dart';

void main() {
  late HabitRepository repo;
  setUp(() async => repo = await makeRepo());

  test('defaults', () {
    final s = SettingsCubit(repo).state;
    expect(s, const AppSettings());
    expect(s.accent, Neon.lime);
    expect(s.weekStartsMonday, isTrue);
    expect(s.reminders, isTrue);
    expect(s.celebrations, isTrue);
  });

  blocTest<SettingsCubit, AppSettings>(
    'each setter emits and saves',
    build: () => SettingsCubit(repo),
    act: (c) => c
      ..setAccent(2)
      ..setWeekStartsMonday(false)
      ..setReminders(false)
      ..setCelebrations(false),
    expect: () => const [
      AppSettings(accentIndex: 2),
      AppSettings(accentIndex: 2, weekStartsMonday: false),
      AppSettings(accentIndex: 2, weekStartsMonday: false, reminders: false),
      AppSettings(
        accentIndex: 2,
        weekStartsMonday: false,
        reminders: false,
        celebrations: false,
      ),
    ],
    verify: (_) async {
      final back = SettingsCubit(await reopenRepo()).state;
      expect(back.accent, Neon.pink);
      expect(back.weekStartsMonday, isFalse);
      expect(back.reminders, isFalse);
      expect(back.celebrations, isFalse);
    },
  );

  blocTest<SettingsCubit, AppSettings>(
    'setting the same value emits nothing',
    build: () => SettingsCubit(repo),
    act: (c) => c
      ..setAccent(0)
      ..setCelebrations(true),
    expect: () => const <AppSettings>[],
  );

  blocTest<SettingsCubit, AppSettings>(
    'accent is clamped to the offered colours',
    build: () => SettingsCubit(repo),
    act: (c) => c
      ..setAccent(99)
      ..setAccent(-3),
    expect: () => const [
      AppSettings(accentIndex: Neon.accentCount - 1),
      AppSettings(accentIndex: 0),
    ],
  );

  test('a bad saved accent is clamped on load', () async {
    final r = await makeRepo(initial: {HabitRepository.kAccent: 42});
    expect(SettingsCubit(r).state.accentIndex, Neon.accentCount - 1);
  });

  test('week start drives the settings helpers', () {
    const monday = AppSettings();
    const sunday = AppSettings(weekStartsMonday: false);
    expect(monday.weekStart(today), DateTime(2026, 11, 23));
    expect(sunday.weekStart(today), DateTime(2026, 11, 22));
    expect(sunday.stats(tickHabit(), today).weekStartsMonday, isFalse);
  });
}
