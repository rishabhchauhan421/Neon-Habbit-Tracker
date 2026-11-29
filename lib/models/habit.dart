import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

import '../logic/dates.dart';
import '../theme.dart';

enum HabitType { tick, measurable }

enum HabitDirection { build, quit }

enum GoalKind { daily, weekly, monthly }

class HabitIcon {
  const HabitIcon(this.label, this.icon);
  final String label;
  final IconData icon;
}

/// The icon set from the "Make it yours" step.
const habitIcons = <HabitIcon>[
  HabitIcon('Run', Icons.directions_run_rounded),
  HabitIcon('Gym', Icons.fitness_center_rounded),
  HabitIcon('Read', Icons.menu_book_rounded),
  HabitIcon('Water', Icons.water_drop_outlined),
  HabitIcon('Music', Icons.music_note_rounded),
  HabitIcon('Sleep', Icons.bedtime_outlined),
  HabitIcon('Heart', Icons.favorite_border_rounded),
  HabitIcon('Energy', Icons.bolt_rounded),
  HabitIcon('Focus', Icons.auto_awesome_outlined),
  HabitIcon('Fire', Icons.local_fire_department_outlined),
  HabitIcon('Quit', Icons.block_rounded),
  HabitIcon('Money', Icons.attach_money_rounded),
];

/// Units offered for measurable habits, with the default "+" step for each.
const unitSteps = <String, double>{
  'hr': 0.5,
  'min': 5,
  'km': 0.5,
  'mi': 0.5,
  'pages': 5,
  'glasses': 1,
  'reps': 5,
  'kcal': 50,
  'words': 100,
  'steps': 500,
};

/// Upper bounds for "N days a week / month" goals. Seven a week is just a
/// daily habit, and every month has at least 28 days.
const maxWeeklyDays = 6;
const maxMonthlyDays = 28;

const defaultCategories = <String>[
  'Fitness',
  'Health',
  'Nutrition',
  'Study',
  'Work',
  'Music',
  'Art',
  'Finances',
  'Social',
  'Morning',
  'Evening',
];

const _unset = Object();

/// One habit and its history. Immutable: changes go through [copyWith],
/// [withValue] and friends, so Bloc state updates are always new objects.
@immutable
class Habit extends Equatable {
  Habit({
    required this.id,
    required this.name,
    required this.createdAt,
    this.iconIndex = 0,
    this.colorIndex = 0,
    this.type = HabitType.tick,
    this.direction = HabitDirection.build,
    this.unit = '',
    this.target,
    this.step = 1,
    this.goal = GoalKind.daily,
    this.weeklyDays = 3,
    this.monthlyDays = 10,
    this.category = '',
    this.reminder = false,
    this.reminderMinutes = 7 * 60,
    List<bool>? reminderDays,
    this.archived = false,
    Map<String, double>? log,
    Map<String, String>? notes,
  }) : reminderDays = List.unmodifiable(
         reminderDays ?? List<bool>.filled(7, true),
       ),
       log = Map.unmodifiable(log ?? const <String, double>{}),
       notes = Map.unmodifiable(notes ?? const <String, String>{});

  final String id;
  final String name;
  final int iconIndex;
  final int colorIndex;
  final HabitType type;
  final HabitDirection direction;

  /// Unit for measurable habits ("km", "pages").
  final String unit;

  /// Daily target for measurable habits. Null: any logged value counts.
  final double? target;

  /// How much the "+" button adds.
  final double step;
  final GoalKind goal;

  /// For weekly goals: days per week that must hit the target.
  final int weeklyDays;

  /// For monthly goals: days per month that must hit the target.
  final int monthlyDays;
  final String category;
  final bool reminder;

  /// Minutes after midnight.
  final int reminderMinutes;

  /// Monday first.
  final List<bool> reminderDays;
  final DateTime createdAt;
  final bool archived;

  /// Day key -> value. Tick habits store 1 for done.
  final Map<String, double> log;
  final Map<String, String> notes;

  bool get isMeasurable => type == HabitType.measurable;
  bool get isQuit => direction == HabitDirection.quit;
  bool get isWeekly => goal == GoalKind.weekly;
  bool get isMonthly => goal == GoalKind.monthly;

  /// Weekly or monthly goal: success is counted per period, not per day.
  bool get isPeriodic => goal != GoalKind.daily;

  /// Days per period that must be hit (weekly or monthly goals).
  int get goalDays => isMonthly ? monthlyDays : weeklyDays;

  Color get color => Neon.palette[colorIndex % Neon.palette.length];
  IconData get icon => habitIcons[iconIndex % habitIcons.length].icon;

  double valueOn(DateTime d) => log[dayKey(d)] ?? 0;

  bool isDoneOn(DateTime d) {
    final v = valueOn(d);
    if (!isMeasurable) return v >= 1;
    final t = target;
    return t == null || t <= 0 ? v > 0 : v >= t;
  }

  /// 0..1 progress for a day.
  double progressOn(DateTime d) {
    final v = valueOn(d);
    if (!isMeasurable) return v >= 1 ? 1 : 0;
    final t = target;
    if (t == null || t <= 0) return v > 0 ? 1 : 0;
    return (v / t).clamp(0, 1).toDouble();
  }

  /// A copy with [value] logged on [day]. A value of 0 or less clears the
  /// day. A non-null [note] replaces the day's note; a blank one clears it.
  Habit withValue(DateTime day, double value, {String? note}) {
    final k = dayKey(day);
    final nextLog = Map<String, double>.of(log);
    if (value <= 0) {
      nextLog.remove(k);
    } else {
      nextLog[k] = value;
    }
    Map<String, String>? nextNotes;
    if (note != null) {
      nextNotes = Map<String, String>.of(notes);
      if (note.trim().isEmpty) {
        nextNotes.remove(k);
      } else {
        nextNotes[k] = note.trim();
      }
    }
    return copyWith(log: nextLog, notes: nextNotes);
  }

  /// Pass `target: null` to clear the target.
  Habit copyWith({
    String? name,
    int? iconIndex,
    int? colorIndex,
    HabitType? type,
    HabitDirection? direction,
    String? unit,
    Object? target = _unset,
    double? step,
    GoalKind? goal,
    int? weeklyDays,
    int? monthlyDays,
    String? category,
    bool? reminder,
    int? reminderMinutes,
    List<bool>? reminderDays,
    DateTime? createdAt,
    bool? archived,
    Map<String, double>? log,
    Map<String, String>? notes,
  }) => Habit(
    id: id,
    name: name ?? this.name,
    iconIndex: iconIndex ?? this.iconIndex,
    colorIndex: colorIndex ?? this.colorIndex,
    type: type ?? this.type,
    direction: direction ?? this.direction,
    unit: unit ?? this.unit,
    target: identical(target, _unset) ? this.target : target as double?,
    step: step ?? this.step,
    goal: goal ?? this.goal,
    weeklyDays: weeklyDays ?? this.weeklyDays,
    monthlyDays: monthlyDays ?? this.monthlyDays,
    category: category ?? this.category,
    reminder: reminder ?? this.reminder,
    reminderMinutes: reminderMinutes ?? this.reminderMinutes,
    reminderDays: reminderDays ?? this.reminderDays,
    createdAt: createdAt ?? this.createdAt,
    archived: archived ?? this.archived,
    log: log ?? this.log,
    notes: notes ?? this.notes,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    iconIndex,
    colorIndex,
    type,
    direction,
    unit,
    target,
    step,
    goal,
    weeklyDays,
    monthlyDays,
    category,
    reminder,
    reminderMinutes,
    reminderDays,
    createdAt,
    archived,
    log,
    notes,
  ];

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'icon': iconIndex,
    'color': colorIndex,
    'type': type.name,
    'direction': direction.name,
    'unit': unit,
    'target': target,
    'step': step,
    'goal': goal.name,
    'weeklyDays': weeklyDays,
    'monthlyDays': monthlyDays,
    'category': category,
    'reminder': reminder,
    'reminderMinutes': reminderMinutes,
    'reminderDays': reminderDays,
    'createdAt': dayKey(createdAt),
    'archived': archived,
    'log': log,
    'notes': notes,
  };

  factory Habit.fromJson(Map<String, dynamic> j) => Habit(
    id: j['id'] as String,
    name: j['name'] as String,
    createdAt: parseDayKey(j['createdAt'] as String),
    iconIndex: (j['icon'] as num?)?.toInt() ?? 0,
    colorIndex: (j['color'] as num?)?.toInt() ?? 0,
    type: HabitType.values.byName(j['type'] as String? ?? 'tick'),
    direction: HabitDirection.values.byName(
      j['direction'] as String? ?? 'build',
    ),
    unit: j['unit'] as String? ?? '',
    target: (j['target'] as num?)?.toDouble(),
    step: (j['step'] as num?)?.toDouble() ?? 1,
    goal: GoalKind.values.byName(j['goal'] as String? ?? 'daily'),
    weeklyDays: (j['weeklyDays'] as num?)?.toInt() ?? 3,
    monthlyDays: (j['monthlyDays'] as num?)?.toInt() ?? 10,
    category: j['category'] as String? ?? '',
    reminder: j['reminder'] as bool? ?? false,
    reminderMinutes: (j['reminderMinutes'] as num?)?.toInt() ?? 7 * 60,
    reminderDays: (j['reminderDays'] as List?)?.cast<bool>().toList(),
    archived: j['archived'] as bool? ?? false,
    log: ((j['log'] as Map?) ?? const {}).map(
      (k, v) => MapEntry(k as String, (v as num).toDouble()),
    ),
    notes: ((j['notes'] as Map?) ?? const {}).map(
      (k, v) => MapEntry(k as String, v as String),
    ),
  );
}
