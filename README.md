# Neon Habit Tracker

A dark, neon-glow habit tracker built with Flutter, following the "Neon Habit Tracker" design canvas.

<a href="https://play.google.com/store/apps/details?id=com.rishabhchauhan.neon"><img alt="Get it on Google Play" src="https://play.google.com/intl/en_us/badges/static/images/badges/en_badge_web_generic.png" height="80"></a>

**Neon** is available on [Google Play](https://play.google.com/store/apps/details?id=com.rishabhchauhan.neon).

## Screens

- **Today**: date header, longest active streak, week strip (tap a past day to edit it), progress ring, category filters, and one row per habit. The round button ticks a habit, or adds one step to a measurable habit. Tap a row to log a value or open its insights; long-press for options (edit, archive, delete).
- **Log a value**: big stepper with +/−, quick add, "Hit target", a note, and a live timer for habits measured in minutes or hours.
- **Week**: a 7-day grid per habit (done, partial, missed, upcoming), a week score, and earlier weeks.
- **Insights**: current and best streak, completion, this month, all time, a 20-week heatmap (tap a day to edit), a 7/30/90-day completion trend, best weekdays, and streak history.
- **Settings**: glow colour, week start day, reminders and celebrations switches, optional cloud backup (Google Drive on Android, iCloud on iPhone; off unless you turn it on, then daily or weekly), archived habits, sample habits, and erase all. See [docs/cloud-backup.md](docs/cloud-backup.md) for how it works and the one-time Google Cloud and Apple setup.
- **New habit** (4 steps): Tick or Measurable and Build or Quit; name, icon and glow; unit, optional daily target, and a goal of every day, N days a week (1 to 6) or N days a month (1 to 28); category and reminder time and days.

### Goals and streaks

- **Every day**: the streak counts consecutive done days. Today not being done yet never breaks it.
- **Weekly** (N days a week) and **Monthly** (N days a month): the streak counts consecutive weeks or months that hit N done days. The current week or month only adds to the streak once it is met, and never breaks it.

## Architecture

State management uses [flutter_bloc](https://pub.dev/packages/flutter_bloc):

- `HabitRepository` (data layer) reads and writes habits and settings with `shared_preferences`.
- `HabitsCubit` owns the habit list (add, edit, log, archive, delete, samples) and saves every change.
- `SettingsCubit` owns the Settings screen preferences.
- `BackupCubit` owns optional cloud backup: connect, Off/Daily/Weekly schedule, back up now and restore, over a `CloudBackupService` (Google Drive or iCloud).
- `AppClock` provides "today", so tests can freeze time.
- `Habit` and `AppSettings` are immutable (`equatable`), and every update emits a new state.
- `HabitStats` holds the pure streak, completion and trend logic.

## Run it

```sh
flutter pub get
flutter run            # Android, iOS or web
flutter test           # 269 tests
flutter test --coverage
```

## Tests

- `test/logic`: dates and stats, covering daily, weekly and monthly streaks, month and year boundaries, week-start setting, completion, trends.
- `test/models`: `Habit` done/progress rules, immutable updates, JSON round trip and loading older saves.
- `test/state`: `HabitsCubit` and `SettingsCubit` with `bloc_test`, including persistence.
- `test/backup`: backup file format, schedule rules, Drive REST calls (with `MockClient`), Google sign-in and iCloud services with fakes.
- `test/data`: repository round trips, corrupt data, sample data.
- `test/screens`: widget tests for every screen and flow: Today (rows, filters, past days, celebrations, options), the New habit flow (every step, weekly and monthly bounds, custom unit and category, editing), Log (stepper, quick add, notes, timer), Week, Insights and Settings (including backup: connect, schedule, back up, restore, disconnect, resume), plus navigation and restart.

Line coverage is about 97%. The thin wrappers around the Google Sign-In and iCloud plugins are the untested part; they need a device.

## Project layout

```
lib/
  main.dart                    app, providers, theme
  theme.dart                   colour tokens, fonts (Space Grotesk + Inter)
  data/habit_repository.dart   persistence
  data/sample_habits.dart      sample data
  domain/app_settings.dart     settings model
  models/habit.dart            Habit model, icon set, units, categories
  logic/dates.dart             date helpers
  logic/stats.dart             streaks, completion, trends
  state/habits_cubit.dart      habit list state
  state/settings_cubit.dart    settings state
  state/backup_cubit.dart      cloud backup state
  state/reminders_cubit.dart   keeps on-device reminders in step with habits
  reminders/                   reminder plan and the local notification scheduler
  backup/                      backup file, schedule, Drive and iCloud services
  state/app_clock.dart         "today"
  widgets/neon.dart            shared neon UI pieces
  screens/                     one file per screen
```

## Reminders

Reminders are on-device scheduled notifications, like alarms: no server, no
push, no account. Each habit with "Remind me" on gets a repeating reminder at
its time on its days (one daily reminder when every day is picked), scheduled
with `flutter_local_notifications` in the phone's own time zone. The phone's
alarm service fires them with the app closed, and puts them back after a
restart or app update.

- A habit already done today skips today's reminder and rings again next time.
- The Settings "Reminders" switch turns every reminder off or on.
- Permission is asked only when you switch a reminder on: the "Remind me"
  switch, saving a new habit with its reminder on, or the Settings switch.
  Never at launch. Android 13+ shows its notification prompt; for reminders
  at the exact minute, Android 12+ also needs "Alarms & reminders", which the
  app asks about once right after, and Settings offers again if declined.
  Without it they still arrive, possibly a few minutes late.
- iOS asks for notification permission the same way, and keeps at most 64 pending reminders (the soonest are kept).
- Reminders are rescheduled whenever a habit changes and when the app comes
  back to the foreground (new day, new time zone, changed permissions).

See `docs/reminders-testing.md` for checking them on a real phone.
