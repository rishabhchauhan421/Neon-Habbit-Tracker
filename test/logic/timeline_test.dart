import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/l10n/l10n.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/logic/stats.dart';
import 'package:neon_habit_tracker/logic/timeline.dart';
import 'package:neon_habit_tracker/models/habit.dart';

import '../helpers.dart';

List<TimelineEvent> timelineOf(Habit h, {bool monday = true}) =>
    buildTimeline(HabitStats(h, today, weekStartsMonday: monday));

List<String> titles(Habit h) => [
  for (final e in timelineOf(h)) en.eventTitle(e),
];

void main() {
  group('started', () {
    test('a new habit has only its start', () {
      final events = timelineOf(tickHabit(createdAgo: 10));
      expect(events, [TimelineEvent.started(ago(10))]);
      expect(en.eventTitle(events.single), 'Habit started');
    });

    test('starts at the earliest log when it predates creation', () {
      final h = tickHabit(createdAgo: 3, daysAgo: [20]);
      expect(timelineOf(h).last, TimelineEvent.started(ago(20)));
    });
  });

  group('daily streak milestones', () {
    test('a 7-day streak is dated on its seventh day', () {
      final h = tickHabit(daysAgo: [1, 2, 3, 4, 5, 6, 7], createdAgo: 10);
      expect(timelineOf(h), [
        TimelineEvent.streak(ago(1), 7, GoalKind.daily),
        TimelineEvent.started(ago(10)),
      ]);
      expect(titles(h).first, '7-Day Streak!');
    });

    test('six days is not a milestone', () {
      final h = tickHabit(daysAgo: [1, 2, 3, 4, 5, 6]);
      expect(titles(h), ['Habit started']);
    });

    test('a long streak passes several milestones, newest first', () {
      final h = tickHabit(
        daysAgo: [for (var i = 0; i < 30; i++) i],
        createdAgo: 29,
      );
      expect(titles(h), [
        '30-Day Streak!',
        '21-Day Streak!',
        '14-Day Streak!',
        '7-Day Streak!',
        'Habit started',
      ]);
      expect(timelineOf(h).first.date, today);
    });

    test('a gap resets the count, and filling it brings the milestone', () {
      final gap = tickHabit(
        daysAgo: [1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12],
        createdAgo: 12,
      );
      expect(titles(gap), ['Habit started']);
      final filled = gap.withValue(ago(6), 1);
      expect(timelineOf(filled), [
        TimelineEvent.streak(ago(6), 7, GoalKind.daily),
        TimelineEvent.started(ago(12)),
      ]);
    });

    test('clearing a day removes the milestones that depended on it', () {
      final h = tickHabit(daysAgo: [for (var i = 1; i <= 14; i++) i]);
      expect(titles(h), contains('14-Day Streak!'));
      final broken = h.withValue(ago(1), 0);
      expect(titles(broken), ['7-Day Streak!', 'Habit started']);
    });

    test('measurable habits count only days that hit the target', () {
      final h = measurableHabit(
        target: 5,
        values: {for (var i = 1; i <= 7; i++) i: i == 4 ? 2 : 5},
      );
      expect(titles(h), ['Habit started']);
    });
  });

  group('periodic streak milestones', () {
    test('two weeks in a row, dated on the day the goal was met', () {
      final h = tickHabit(
        goal: GoalKind.weekly,
        weeklyDays: 1,
        daysAgo: [0, 7],
      );
      expect(
        timelineOf(h).first,
        TimelineEvent.streak(today, 2, GoalKind.weekly),
      );
      expect(titles(h).first, '2-Week Streak!');
    });

    test('a missed week resets the weekly count', () {
      final h = tickHabit(
        goal: GoalKind.weekly,
        weeklyDays: 1,
        daysAgo: [0, 14],
      );
      expect(titles(h), ['Habit started']);
    });

    test('the goal-th done day is the milestone date', () {
      // Needs 2 a week: last week hit on Fri 20 Nov, this week on Thu 26.
      final h = tickHabit(
        goal: GoalKind.weekly,
        weeklyDays: 2,
        daysAgo: [2, 4, 8, 11],
      );
      expect(
        timelineOf(h).first,
        TimelineEvent.streak(ago(2), 2, GoalKind.weekly),
      );
    });

    test('two months in a row', () {
      final h = tickHabit(
        goal: GoalKind.monthly,
        monthlyDays: 1,
        daysAgo: [0, 30],
      );
      expect(
        timelineOf(h).first,
        TimelineEvent.streak(today, 2, GoalKind.monthly),
      );
      expect(titles(h).first, '2-Month Streak!');
    });
  });

  group('notes', () {
    test('appear on their day, before streaks and the start', () {
      final h =
          tickHabit(daysAgo: [for (var i = 1; i <= 7; i++) i], createdAgo: 7)
              .withValue(ago(1), 1, note: 'Felt great')
              .withValue(ago(7), 1, note: 'First go');
      expect(timelineOf(h), [
        TimelineEvent.note(ago(1), 'Felt great'),
        TimelineEvent.streak(ago(1), 7, GoalKind.daily),
        TimelineEvent.note(ago(7), 'First go'),
        TimelineEvent.started(ago(7)),
      ]);
    });

    test('future notes are left out', () {
      final h = tickHabit().withValue(addDays(today, 2), 0, note: 'Later');
      expect(titles(h), ['Habit started']);
    });
  });

  group('milestone lengths', () {
    test('daily', () {
      for (final n in [7, 14, 21, 30, 50, 100, 365, 400, 730]) {
        expect(isDailyMilestone(n), isTrue, reason: '$n');
      }
      for (final n in [0, 1, 6, 8, 31, 366, 401]) {
        expect(isDailyMilestone(n), isFalse, reason: '$n');
      }
    });

    test('weekly', () {
      for (final n in [2, 4, 8, 12, 26, 52, 104]) {
        expect(isWeeklyMilestone(n), isTrue, reason: '$n');
      }
      for (final n in [0, 1, 3, 53]) {
        expect(isWeeklyMilestone(n), isFalse, reason: '$n');
      }
    });

    test('monthly', () {
      for (final n in [2, 3, 6, 9, 12, 24]) {
        expect(isMonthlyMilestone(n), isTrue, reason: '$n');
      }
      for (final n in [0, 1, 4, 13]) {
        expect(isMonthlyMilestone(n), isFalse, reason: '$n');
      }
    });
  });

  test('monthsBetween lists months newest first, across years', () {
    expect(monthsBetween(DateTime(2025, 11, 20), DateTime(2026, 2, 3)), [
      DateTime(2026, 2),
      DateTime(2026, 1),
      DateTime(2025, 12),
      DateTime(2025, 11),
    ]);
    expect(monthsBetween(today, today), [DateTime(2026, 11)]);
  });
}
