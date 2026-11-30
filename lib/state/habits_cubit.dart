import 'dart:math' as math;

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/habit_repository.dart';
import '../data/sample_habits.dart';
import '../logic/stats.dart';
import '../models/habit.dart';

/// Every habit, in the order they were added.
class HabitsState extends Equatable {
  HabitsState(List<Habit> habits) : habits = List.unmodifiable(habits);

  final List<Habit> habits;

  List<Habit> get active => [
    for (final h in habits)
      if (!h.archived) h,
  ];

  List<Habit> get archived => [
    for (final h in habits)
      if (h.archived) h,
  ];

  Habit? byId(String id) {
    for (final h in habits) {
      if (h.id == id) return h;
    }
    return null;
  }

  /// Categories in use by active habits, in first-seen order.
  List<String> get categories {
    final seen = <String>{};
    for (final h in active) {
      if (h.category.isNotEmpty) seen.add(h.category);
    }
    return seen.toList();
  }

  /// Active habits tracked day by day: everything except monthly goals.
  /// These make up the daily tracker (Today's progress, the week strip and
  /// the week score).
  List<Habit> get daily => [
    for (final h in habits)
      if (!h.archived && !h.isMonthly) h,
  ];

  /// Active monthly goals ("N days a month"). They're logged on the day but
  /// count toward the month, so they stay out of the daily tracker.
  List<Habit> get monthly => [
    for (final h in habits)
      if (!h.archived && h.isMonthly) h,
  ];

  /// Daily-tracker habits done on [day]. Monthly goals don't count.
  int doneCount(DateTime day) => daily.where((h) => h.isDoneOn(day)).length;

  /// The longest current streak among active daily habits.
  ({Habit? habit, int days}) longestActiveStreak(
    DateTime today, {
    bool weekStartsMonday = true,
  }) {
    Habit? best;
    var n = 0;
    for (final h in active) {
      if (h.isPeriodic) continue;
      final s = HabitStats(
        h,
        today,
        weekStartsMonday: weekStartsMonday,
      ).currentStreak;
      if (s > n) {
        n = s;
        best = h;
      }
    }
    return (habit: best, days: n);
  }

  @override
  List<Object?> get props => [habits];
}

/// Owns the habit list: create, edit, log, archive, delete. Every change is
/// saved through the [HabitRepository].
class HabitsCubit extends Cubit<HabitsState> {
  HabitsCubit(this._repo) : super(HabitsState(_repo.loadHabits()));

  final HabitRepository _repo;

  void add(Habit h) => _emit([...state.habits, h]);

  /// Replaces the habit with the same id.
  void save(Habit h) => _replace(h.id, (_) => h);

  void archive(String id, {bool archived = true}) =>
      _replace(id, (h) => h.copyWith(archived: archived));

  void delete(String id) => _emit([
    for (final h in state.habits)
      if (h.id != id) h,
  ]);

  void setValue(String id, DateTime day, double value, {String? note}) =>
      _replace(id, (h) => h.withValue(day, value, note: note));

  void toggleTick(String id, DateTime day) =>
      _replace(id, (h) => h.withValue(day, h.isDoneOn(day) ? 0 : 1));

  /// Marks [day] done, or clears it if it already is. Measurable habits are
  /// filled to their target (or one step when there is no target), so a
  /// single tap on the timeline works for every habit type. Notes stay.
  void toggleDone(String id, DateTime day) => _replace(id, (h) {
    if (h.isDoneOn(day)) return h.withValue(day, 0);
    if (!h.isMeasurable) return h.withValue(day, 1);
    final t = h.target;
    final fill = t == null || t <= 0 ? h.step : t;
    return h.withValue(day, math.max(fill, h.valueOn(day)));
  });

  /// The "+" button: adds one step, stopping at the target.
  void increment(String id, DateTime day) => _replace(id, (h) {
    final v = h.valueOn(day);
    final t = h.target;
    var next = ((v + h.step) * 100).round() / 100;
    if (t != null && t > 0) next = math.min(next, math.max(t, v));
    return h.withValue(day, next);
  });

  /// Adds the sample habits that aren't already there.
  void loadSamples(DateTime today) {
    final have = {for (final h in state.habits) h.id};
    _emit([
      ...state.habits,
      for (final h in sampleHabits(today))
        if (!have.contains(h.id)) h,
    ]);
  }

  void clearAll() => _emit(const []);

  /// Swaps in a restored backup.
  void replaceAll(List<Habit> habits) => _emit(habits);

  void _replace(String id, Habit Function(Habit) change) =>
      _emit([for (final h in state.habits) h.id == id ? change(h) : h]);

  void _emit(List<Habit> habits) {
    final next = HabitsState(habits);
    if (next == state) return;
    emit(next);
    _repo.saveHabits(next.habits);
  }
}
