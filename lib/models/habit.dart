import 'package:material_ui/material_ui.dart';

import '../logic/dates.dart';
import '../theme.dart';

enum HabitType { tick, measurable }

enum HabitDirection { build, quit }

enum GoalKind { daily, weekly }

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

class Habit {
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
    this.category = '',
    this.reminder = false,
    this.reminderMinutes = 7 * 60,
    List<bool>? reminderDays,
    this.archived = false,
    Map<String, double>? log,
    Map<String, String>? notes,
  }) : reminderDays = reminderDays ?? List<bool>.filled(7, true),
       log = log ?? <String, double>{},
       notes = notes ?? <String, String>{};

  final String id;
  String name;
  int iconIndex;
  int colorIndex;
  HabitType type;
  HabitDirection direction;

  /// Unit for measurable habits ("km", "pages").
  String unit;

  /// Daily target for measurable habits. Null: any logged value counts.
  double? target;

  /// How much the "+" button adds.
  double step;
  GoalKind goal;

  /// For weekly goals: days per week that must hit the target.
  int weeklyDays;
  String category;
  bool reminder;

  /// Minutes after midnight.
  int reminderMinutes;

  /// Monday first.
  List<bool> reminderDays;
  DateTime createdAt;
  bool archived;

  /// Day key -> value. Tick habits store 1 for done.
  final Map<String, double> log;
  final Map<String, String> notes;

  bool get isMeasurable => type == HabitType.measurable;
  bool get isQuit => direction == HabitDirection.quit;
  bool get isWeekly => goal == GoalKind.weekly;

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
