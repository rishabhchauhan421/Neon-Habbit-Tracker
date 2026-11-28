import 'dart:convert';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../logic/dates.dart';
import '../logic/stats.dart';
import '../models/habit.dart';
import '../theme.dart';

/// All app state, saved to the device with shared_preferences.
class HabitStore extends ChangeNotifier {
  HabitStore(this._prefs, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now {
    _read();
  }

  static const _kHabits = 'habits.v1';
  static const _kAccent = 'settings.accent';
  static const _kWeekMonday = 'settings.weekStartsMonday';
  static const _kReminders = 'settings.reminders';
  static const _kCelebrations = 'settings.celebrations';

  final SharedPreferences _prefs;
  final DateTime Function() _clock;

  final List<Habit> _habits = [];
  int _accentIndex = 0;
  bool _weekStartsMonday = true;
  bool _reminders = true;
  bool _celebrations = true;

  static Future<HabitStore> load() async =>
      HabitStore(await SharedPreferences.getInstance());

  DateTime get today => dateOnly(_clock());

  List<Habit> get habits => List.unmodifiable(_habits);
  List<Habit> get active => _habits.where((h) => !h.archived).toList();
  List<Habit> get archived => _habits.where((h) => h.archived).toList();

  Habit? byId(String id) {
    for (final h in _habits) {
      if (h.id == id) return h;
    }
    return null;
  }

  int get accentIndex => _accentIndex;
  Color get accent => Neon.palette[_accentIndex];
  bool get weekStartsMonday => _weekStartsMonday;
  bool get remindersEnabled => _reminders;
  bool get celebrations => _celebrations;

  HabitStats stats(Habit h) =>
      HabitStats(h, today, weekStartsMonday: _weekStartsMonday);

  DateTime weekStart(DateTime d) => startOfWeek(d, monday: _weekStartsMonday);

  /// Categories in use, in a stable order.
  List<String> get categories {
    final seen = <String>{};
    for (final h in active) {
      if (h.category.isNotEmpty) seen.add(h.category);
    }
    return seen.toList();
  }

  // ---- Habits ---------------------------------------------------------

  void addHabit(Habit h) {
    _habits.add(h);
    _changed();
  }

  void updateHabit(Habit h) => _changed();

  void archive(Habit h, {bool value = true}) {
    h.archived = value;
    _changed();
  }

  void delete(Habit h) {
    _habits.removeWhere((x) => x.id == h.id);
    _changed();
  }

  void setValue(Habit h, DateTime day, double value, {String? note}) {
    final k = dayKey(day);
    if (value <= 0) {
      h.log.remove(k);
    } else {
      h.log[k] = value;
    }
    if (note != null) {
      if (note.trim().isEmpty) {
        h.notes.remove(k);
      } else {
        h.notes[k] = note.trim();
      }
    }
    _changed();
  }

  void toggleTick(Habit h, DateTime day) =>
      setValue(h, day, h.isDoneOn(day) ? 0 : 1);

  /// The "+" button: adds one step, stopping at the target.
  void increment(Habit h, DateTime day) {
    final v = h.valueOn(day);
    final t = h.target;
    var next = ((v + h.step) * 100).round() / 100;
    if (t != null && t > 0) next = math.min(next, math.max(t, v));
    setValue(h, day, next);
  }

  /// Done count for a day across active habits.
  int doneCount(DateTime day) => active.where((h) => h.isDoneOn(day)).length;

  /// The longest active streak among daily habits.
  ({Habit? habit, int days}) get longestActiveStreak {
    Habit? best;
    var n = 0;
    for (final h in active) {
      if (h.isWeekly) continue;
      final s = stats(h).currentStreak;
      if (s > n) {
        n = s;
        best = h;
      }
    }
    return (habit: best, days: n);
  }

  // ---- Settings -------------------------------------------------------

  void setAccent(int i) {
    _accentIndex = i.clamp(0, Neon.accentCount - 1);
    _changed();
  }

  void setWeekStartsMonday(bool v) {
    _weekStartsMonday = v;
    _changed();
  }

  void setReminders(bool v) {
    _reminders = v;
    _changed();
  }

  void setCelebrations(bool v) {
    _celebrations = v;
    _changed();
  }

  void loadSamples() {
    final existing = _habits.map((h) => h.id).toSet();
    _habits.addAll(sampleHabits(today).where((h) => !existing.contains(h.id)));
    _changed();
  }

  void clearAll() {
    _habits.clear();
    _changed();
  }

  // ---- Persistence ----------------------------------------------------

  void _read() {
    final raw = _prefs.getString(_kHabits);
    if (raw != null) {
      try {
        final list = jsonDecode(raw) as List;
        _habits
          ..clear()
          ..addAll(list.map((e) => Habit.fromJson(e as Map<String, dynamic>)));
      } on Object catch (e) {
        debugPrint('Could not read saved habits: $e');
      }
    }
    _accentIndex = (_prefs.getInt(_kAccent) ?? 0).clamp(
      0,
      Neon.accentCount - 1,
    );
    _weekStartsMonday = _prefs.getBool(_kWeekMonday) ?? true;
    _reminders = _prefs.getBool(_kReminders) ?? true;
    _celebrations = _prefs.getBool(_kCelebrations) ?? true;
  }

  void _changed() {
    notifyListeners();
    _prefs.setString(
      _kHabits,
      jsonEncode(_habits.map((h) => h.toJson()).toList()),
    );
    _prefs.setInt(_kAccent, _accentIndex);
    _prefs.setBool(_kWeekMonday, _weekStartsMonday);
    _prefs.setBool(_kReminders, _reminders);
    _prefs.setBool(_kCelebrations, _celebrations);
  }
}

/// Makes the store available to the widget tree.
class StoreScope extends InheritedNotifier<HabitStore> {
  const StoreScope({super.key, required HabitStore store, required super.child})
    : super(notifier: store);

  static HabitStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<StoreScope>();
    assert(scope != null, 'No StoreScope above this widget');
    return scope!.notifier!;
  }
}

/// The five example habits from the design, with a few months of history.
List<Habit> sampleHabits(DateTime today) {
  final r = math.Random(7);
  DateTime ago(int n) => addDays(today, -n);

  final piano = Habit(
    id: 'sample-piano',
    name: 'Piano practice',
    iconIndex: 4,
    colorIndex: 2,
    category: 'Music',
    createdAt: ago(140),
  );
  for (var n = 140; n >= 1; n--) {
    final done = n <= 12 || (n != 13 && r.nextDouble() < 0.72);
    if (done) piano.log[dayKey(ago(n))] = 1;
  }

  final run = Habit(
    id: 'sample-run',
    name: 'Morning run',
    iconIndex: 0,
    colorIndex: 0,
    type: HabitType.measurable,
    unit: 'km',
    target: 5,
    step: 0.5,
    goal: GoalKind.weekly,
    weeklyDays: 3,
    category: 'Fitness',
    reminder: true,
    reminderDays: [true, false, true, false, true, false, false],
    createdAt: ago(100),
  );
  for (var n = 100; n >= 1; n--) {
    if (r.nextDouble() < 0.5) {
      run.log[dayKey(ago(n))] = 3 + (r.nextInt(9) / 2);
    }
  }
  run.log[dayKey(today)] = 3.5;

  final read = Habit(
    id: 'sample-read',
    name: 'Read',
    iconIndex: 2,
    colorIndex: 3,
    type: HabitType.measurable,
    unit: 'pages',
    target: 20,
    step: 5,
    category: 'Study',
    createdAt: ago(90),
  );
  for (var n = 90; n >= 1; n--) {
    read.log[dayKey(ago(n))] = r.nextDouble() < 0.75
        ? 20 + r.nextInt(4) * 5.0
        : r.nextInt(4) * 5.0;
  }
  read.log.removeWhere((_, v) => v == 0);

  final water = Habit(
    id: 'sample-water',
    name: 'Drink water',
    iconIndex: 3,
    colorIndex: 1,
    type: HabitType.measurable,
    unit: 'glasses',
    target: 8,
    step: 1,
    category: 'Health',
    createdAt: ago(60),
  );
  for (var n = 60; n >= 1; n--) {
    water.log[dayKey(ago(n))] = r.nextDouble() < 0.6
        ? 8
        : 3 + r.nextInt(5).toDouble();
  }
  water.log[dayKey(today)] = 5;

  final smoke = Habit(
    id: 'sample-smoke',
    name: 'No smoking',
    iconIndex: 10,
    colorIndex: 4,
    direction: HabitDirection.quit,
    category: 'Health',
    createdAt: ago(30),
  );
  for (var n = 30; n >= 1; n--) {
    if (n <= 9 || (n != 10 && r.nextDouble() < 0.8)) {
      smoke.log[dayKey(ago(n))] = 1;
    }
  }

  return [piano, run, read, water, smoke];
}
