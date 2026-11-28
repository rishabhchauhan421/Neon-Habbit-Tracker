# Neon Habit Tracker

A dark, neon-glow habit tracker built with Flutter, following the "Neon Habit Tracker" design canvas.

## Screens

- **Today**: date header, longest active streak, week strip (tap a past day to edit it), progress ring, category filters, and one row per habit. The round button ticks a habit, or adds one step to a measurable habit. Tap a row to log a value or open its insights; long-press for options (edit, archive, delete).
- **Log a value**: big stepper with +/−, quick add, "Hit target", a note, and a live timer for habits measured in minutes or hours.
- **Week**: a 7-day grid per habit (done, partial, missed, upcoming), a week score, and earlier weeks.
- **Insights**: current and best streak, completion, this month, all time, a 20-week heatmap (tap a day to edit), a 7/30/90-day completion trend, best weekdays, and streak history.
- **Settings**: glow colour, week start day, reminders and celebrations switches, archived habits, sample habits, and erase all.
- **New habit** (4 steps): Tick or Measurable and Build or Quit; name, icon and glow; unit, optional daily target, every day or N days a week; category and reminder time and days.

Habits and settings are saved on the device with `shared_preferences`.

## Run it

```sh
flutter pub get
flutter run            # Android, iOS or web
flutter test
```

## Project layout

```
lib/
  main.dart                app + theme wiring
  theme.dart               colour tokens, fonts (Space Grotesk + Inter)
  models/habit.dart        Habit model, icon set, units, categories
  logic/dates.dart         date helpers
  logic/stats.dart         streaks, completion, trends
  state/habit_store.dart   app state + persistence + sample data
  widgets/neon.dart        shared neon UI pieces
  screens/                 one file per screen
```

## Not built yet

- Reminders are saved per habit but don't fire notifications yet; that needs `flutter_local_notifications` plus Android and iOS permission setup.
