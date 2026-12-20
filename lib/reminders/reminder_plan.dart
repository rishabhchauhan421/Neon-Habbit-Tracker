import 'package:equatable/equatable.dart';

import '../logic/dates.dart';
import '../logic/stats.dart';
import '../models/habit.dart';

/// How late Android may deliver a reminder that isn't allowed to ring at the
/// exact minute.
const inexactWindow = Duration(hours: 1);

/// One repeating on-device reminder: a habit at a time of day, either every
/// day ([weekday] null) or on one day of the week.
///
/// The phone fires it at [first] and then repeats it on its own, so
/// reminders keep coming after a reboot or when the app hasn't been opened
/// for weeks.
class ReminderSlot extends Equatable {
  const ReminderSlot({
    required this.id,
    required this.habitId,
    required this.title,
    required this.body,
    required this.hour,
    required this.minute,
    required this.weekday,
    required this.first,
    this.late = false,
  });

  /// Notification id. Stable for a habit and day, so a change replaces the
  /// old reminder instead of adding a second one.
  final int id;
  final String habitId;
  final String title;
  final String body;
  final int hour;
  final int minute;

  /// [DateTime.monday]..[DateTime.sunday], or null for every day.
  final int? weekday;

  /// The first time it fires, as a local wall-clock time.
  final DateTime first;

  /// Today's time passed less than [inexactWindow] ago and the habit isn't
  /// done: without exact alarms, today's reminder may still be on its way.
  final bool late;

  /// Whether [other] rings at the same time with the same text, whatever
  /// the date it starts from.
  bool sameReminder(ReminderSlot other) =>
      id == other.id &&
      habitId == other.habitId &&
      title == other.title &&
      body == other.body &&
      hour == other.hour &&
      minute == other.minute &&
      weekday == other.weekday;

  bool get daily => weekday == null;

  @override
  List<Object?> get props => [
    id,
    habitId,
    title,
    body,
    hour,
    minute,
    weekday,
    first,
    late,
  ];

  @override
  String toString() =>
      'ReminderSlot($habitId, ${weekday ?? 'daily'} '
      '${hour.toString().padLeft(2, '0')}:'
      '${minute.toString().padLeft(2, '0')}, first $first)';
}

/// The reminders to schedule for [habits] as of [now].
///
/// Only active habits with their reminder on get slots. A habit on every
/// day gets one daily slot; otherwise one weekly slot per chosen day. A habit
/// already done today skips today's nudge: its first fire moves to the next
/// chosen day. A monthly goal already met this month stays quiet until the
/// next month. Soonest first, cut to [limit] (iOS keeps at most 64).
List<ReminderSlot> planReminders(
  List<Habit> habits, {
  required DateTime now,
  bool enabled = true,
  int? limit,
}) {
  if (!enabled) return const [];
  final slots = <ReminderSlot>[];
  final today = dateOnly(now);
  final usedIds = <int>{};
  for (final h in habits) {
    if (h.archived || !h.reminder) continue;
    final days = h.reminderDays;
    if (days.length != 7 || !days.contains(true)) continue;
    final hour = (h.reminderMinutes ~/ 60).clamp(0, 23);
    final minute = h.reminderMinutes % 60;
    final doneToday = h.isDoneOn(today);
    final monthMet =
        h.isMonthly && HabitStats(h, today).periodMet(startOfMonth(today));
    final base = _baseId(h.id, usedIds);
    final body = reminderBody(h);

    final todayAt = DateTime(today.year, today.month, today.day, hour, minute);
    final lateToday =
        !doneToday &&
        !monthMet &&
        days[today.weekday - 1] &&
        !todayAt.isAfter(now) &&
        now.difference(todayAt) < inexactWindow;

    DateTime firstOn(bool Function(DateTime day) allowed) {
      // 45 days reaches past the end of any month.
      for (var i = 0; i <= 45; i++) {
        final day = addDays(today, i);
        if (!allowed(day)) continue;
        if (monthMet && day.month == today.month) continue;
        final at = DateTime(day.year, day.month, day.day, hour, minute);
        if (!at.isAfter(now)) continue;
        if (i == 0 && doneToday) continue;
        return at;
      }
      // Unreachable for a valid day list; keeps the analyzer happy.
      return DateTime(today.year, today.month, today.day + 7, hour, minute);
    }

    if (!days.contains(false)) {
      slots.add(
        ReminderSlot(
          id: base,
          habitId: h.id,
          title: h.name,
          body: body,
          hour: hour,
          minute: minute,
          weekday: null,
          first: firstOn((_) => true),
          late: lateToday,
        ),
      );
      continue;
    }
    for (var d = 0; d < 7; d++) {
      if (!days[d]) continue;
      final weekday = d + 1; // reminderDays is Monday first.
      slots.add(
        ReminderSlot(
          id: base + weekday,
          habitId: h.id,
          title: h.name,
          body: body,
          hour: hour,
          minute: minute,
          weekday: weekday,
          first: firstOn((day) => day.weekday == weekday),
          late: lateToday && today.weekday == weekday,
        ),
      );
    }
  }
  slots.sort((a, b) {
    final c = a.first.compareTo(b.first);
    return c != 0 ? c : a.id.compareTo(b.id);
  });
  if (limit != null && slots.length > limit) {
    return slots.sublist(0, limit);
  }
  return slots;
}

/// What the reminder says under the habit's name.
String reminderBody(Habit h) {
  if (h.isQuit) return 'Stay on track. Check in for today.';
  final t = h.target;
  if (h.isMeasurable && t != null && t > 0) {
    final amount = t == t.roundToDouble() ? t.toInt().toString() : t.toString();
    final unit = h.unit.isEmpty ? '' : ' ${h.unit}';
    return 'Time for $amount$unit. Tap to log it.';
  }
  return 'Time to check in. Keep your streak going.';
}

/// A positive 31-bit id for [habitId], with the low three bits left free for
/// the weekday. Collisions between habits move to the next free id.
int _baseId(String habitId, Set<int> used) {
  // FNV-1a: the same id on every run, unlike String.hashCode.
  var h = 0x811c9dc5;
  for (final c in habitId.codeUnits) {
    h ^= c;
    h = (h * 0x01000193) & 0xffffffff;
  }
  var base = (h & 0x0fffffff) << 3;
  while (!used.add(base)) {
    base = (base + 8) & 0x7ffffff8;
  }
  return base;
}
