import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

import '../logic/dates.dart';
import '../theme.dart';

enum HabitType { tick, measurable }

enum HabitDirection { build, quit }

enum GoalKind { daily, weekly, monthly }

class HabitIcon {
  const HabitIcon(this.label, this.icon, this.group);
  final String label;
  final IconData icon;

  /// The tab it sits under in the "Make it yours" picker.
  final String group;
}

/// The picker tabs, in order.
const habitIconGroups = <String>[
  'Fitness',
  'Health',
  'Mind',
  'Learn',
  'Work',
  'Money',
  'Food',
  'Home',
  'Social',
  'Travel',
  'Hobbies',
  'Quit',
];

/// The icon set from the "Make it yours" step.
///
/// Habits save the position in this list, so only ever append to it. The
/// picker shows icons by [HabitIcon.group], not by position.
const habitIcons = <HabitIcon>[
  // The original twelve. Keep these first and in this order.
  HabitIcon('Run', Icons.directions_run_rounded, 'Fitness'),
  HabitIcon('Gym', Icons.fitness_center_rounded, 'Fitness'),
  HabitIcon('Read', Icons.menu_book_rounded, 'Learn'),
  HabitIcon('Water', Icons.water_drop_outlined, 'Health'),
  HabitIcon('Music', Icons.music_note_rounded, 'Hobbies'),
  HabitIcon('Sleep', Icons.bedtime_outlined, 'Health'),
  HabitIcon('Heart', Icons.favorite_border_rounded, 'Health'),
  HabitIcon('Energy', Icons.bolt_rounded, 'Mind'),
  HabitIcon('Focus', Icons.auto_awesome_outlined, 'Mind'),
  HabitIcon('Fire', Icons.local_fire_department_outlined, 'Mind'),
  HabitIcon('Quit', Icons.block_rounded, 'Quit'),
  HabitIcon('Money', Icons.attach_money_rounded, 'Money'),
  // Fitness
  HabitIcon('Walk', Icons.directions_walk_rounded, 'Fitness'),
  HabitIcon('Cycle', Icons.directions_bike_rounded, 'Fitness'),
  HabitIcon('Swim', Icons.pool_rounded, 'Fitness'),
  HabitIcon('Yoga', Icons.self_improvement_rounded, 'Fitness'),
  HabitIcon('Hike', Icons.hiking_rounded, 'Fitness'),
  HabitIcon('Sports', Icons.sports_soccer_rounded, 'Fitness'),
  HabitIcon('Tennis', Icons.sports_tennis_rounded, 'Fitness'),
  HabitIcon('Basketball', Icons.sports_basketball_rounded, 'Fitness'),
  HabitIcon('Martial arts', Icons.sports_martial_arts_rounded, 'Fitness'),
  HabitIcon('Stretch', Icons.accessibility_new_rounded, 'Fitness'),
  // Health
  HabitIcon('Meds', Icons.medication_outlined, 'Health'),
  HabitIcon('Vitamins', Icons.local_pharmacy_outlined, 'Health'),
  HabitIcon('Weigh in', Icons.monitor_weight_outlined, 'Health'),
  HabitIcon('Hygiene', Icons.clean_hands_outlined, 'Health'),
  HabitIcon('Sunlight', Icons.wb_sunny_outlined, 'Health'),
  HabitIcon('Check-up', Icons.health_and_safety_outlined, 'Health'),
  HabitIcon('Skincare', Icons.face_retouching_natural_rounded, 'Health'),
  HabitIcon('Rest', Icons.airline_seat_flat_outlined, 'Health'),
  // Mind
  HabitIcon('Meditate', Icons.spa_outlined, 'Mind'),
  HabitIcon('Journal', Icons.edit_note_rounded, 'Mind'),
  HabitIcon('Gratitude', Icons.volunteer_activism_outlined, 'Mind'),
  HabitIcon('Mood', Icons.mood_rounded, 'Mind'),
  HabitIcon('Breathe', Icons.air_rounded, 'Mind'),
  HabitIcon('Pray', Icons.wb_twilight_rounded, 'Mind'),
  // Learn
  HabitIcon('Study', Icons.school_outlined, 'Learn'),
  HabitIcon('Language', Icons.translate_rounded, 'Learn'),
  HabitIcon('Code', Icons.code_rounded, 'Learn'),
  HabitIcon('Podcast', Icons.headphones_rounded, 'Learn'),
  HabitIcon('Idea', Icons.lightbulb_outline_rounded, 'Learn'),
  HabitIcon('Science', Icons.science_outlined, 'Learn'),
  HabitIcon('Write', Icons.draw_outlined, 'Learn'),
  // Work
  HabitIcon('Work', Icons.work_outline_rounded, 'Work'),
  HabitIcon('Tasks', Icons.task_alt_rounded, 'Work'),
  HabitIcon('Inbox', Icons.mail_outline_rounded, 'Work'),
  HabitIcon('Plan', Icons.event_note_outlined, 'Work'),
  HabitIcon('Timer', Icons.timer_outlined, 'Work'),
  HabitIcon('Desk', Icons.computer_rounded, 'Work'),
  HabitIcon('Goal', Icons.flag_outlined, 'Work'),
  // Money
  HabitIcon('Save', Icons.savings_outlined, 'Money'),
  HabitIcon('Budget', Icons.account_balance_wallet_outlined, 'Money'),
  HabitIcon('Invest', Icons.show_chart_rounded, 'Money'),
  HabitIcon('No spend', Icons.money_off_rounded, 'Money'),
  HabitIcon('Bills', Icons.receipt_long_outlined, 'Money'),
  // Food
  HabitIcon('Eat well', Icons.restaurant_rounded, 'Food'),
  HabitIcon('Cook', Icons.soup_kitchen_outlined, 'Food'),
  HabitIcon('Veggies', Icons.eco_outlined, 'Food'),
  HabitIcon('Fruit', Icons.apple_rounded, 'Food'),
  HabitIcon('Breakfast', Icons.egg_alt_outlined, 'Food'),
  HabitIcon('Coffee', Icons.coffee_rounded, 'Food'),
  HabitIcon('Tea', Icons.emoji_food_beverage_outlined, 'Food'),
  HabitIcon('Meal prep', Icons.kitchen_outlined, 'Food'),
  // Home
  HabitIcon('Clean', Icons.cleaning_services_outlined, 'Home'),
  HabitIcon('Laundry', Icons.local_laundry_service_outlined, 'Home'),
  HabitIcon('Dishes', Icons.wash_outlined, 'Home'),
  HabitIcon('Make bed', Icons.bed_outlined, 'Home'),
  HabitIcon('Plants', Icons.yard_outlined, 'Home'),
  HabitIcon('Pet', Icons.pets_rounded, 'Home'),
  HabitIcon('Chores', Icons.home_outlined, 'Home'),
  HabitIcon('Recycle', Icons.recycling_rounded, 'Home'),
  // Social
  HabitIcon('Family', Icons.family_restroom_rounded, 'Social'),
  HabitIcon('Friends', Icons.groups_outlined, 'Social'),
  HabitIcon('Call', Icons.call_outlined, 'Social'),
  HabitIcon('Message', Icons.chat_bubble_outline_rounded, 'Social'),
  HabitIcon('Kids', Icons.child_care_outlined, 'Social'),
  HabitIcon('Date night', Icons.wine_bar_outlined, 'Social'),
  HabitIcon('Gift', Icons.card_giftcard_rounded, 'Social'),
  HabitIcon('Volunteer', Icons.handshake_outlined, 'Social'),
  // Travel
  HabitIcon('Travel', Icons.flight_takeoff_rounded, 'Travel'),
  HabitIcon('Drive', Icons.directions_car_rounded, 'Travel'),
  HabitIcon('Train', Icons.train_outlined, 'Travel'),
  HabitIcon('Commute', Icons.directions_bus_rounded, 'Travel'),
  HabitIcon('Explore', Icons.explore_outlined, 'Travel'),
  HabitIcon('Luggage', Icons.luggage_outlined, 'Travel'),
  HabitIcon('Map', Icons.map_outlined, 'Travel'),
  HabitIcon('Beach', Icons.beach_access_outlined, 'Travel'),
  HabitIcon('Outdoors', Icons.landscape_outlined, 'Travel'),
  HabitIcon('Camp', Icons.forest_outlined, 'Travel'),
  HabitIcon('City', Icons.location_city_rounded, 'Travel'),
  HabitIcon('Sail', Icons.sailing_outlined, 'Travel'),
  // Hobbies
  HabitIcon('Art', Icons.palette_outlined, 'Hobbies'),
  HabitIcon('Photo', Icons.photo_camera_outlined, 'Hobbies'),
  HabitIcon('Games', Icons.sports_esports_outlined, 'Hobbies'),
  HabitIcon('Piano', Icons.piano_outlined, 'Hobbies'),
  HabitIcon('Garden', Icons.local_florist_outlined, 'Hobbies'),
  HabitIcon('Movies', Icons.movie_outlined, 'Hobbies'),
  HabitIcon('Craft', Icons.construction_rounded, 'Hobbies'),
  HabitIcon('Dance', Icons.nightlife_rounded, 'Hobbies'),
  HabitIcon('Sing', Icons.mic_none_rounded, 'Hobbies'),
  HabitIcon('Puzzle', Icons.extension_outlined, 'Hobbies'),
  // Quit
  HabitIcon('No smoking', Icons.smoke_free_rounded, 'Quit'),
  HabitIcon('No alcohol', Icons.no_drinks_outlined, 'Quit'),
  HabitIcon('Less phone', Icons.phonelink_erase_rounded, 'Quit'),
  HabitIcon('No junk food', Icons.no_food_outlined, 'Quit'),
  HabitIcon('No sugar', Icons.icecream_outlined, 'Quit'),
  HabitIcon('Less TV', Icons.tv_off_outlined, 'Quit'),
  HabitIcon('No snooze', Icons.alarm_off_rounded, 'Quit'),
];

/// Positions in [habitIcons] of the icons under [group], in list order.
List<int> habitIconsIn(String group) => [
  for (var i = 0; i < habitIcons.length; i++)
    if (habitIcons[i].group == group) i,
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

  /// Days in [d]'s month that were logged as done, in order.
  List<DateTime> doneDaysInMonth(DateTime d) {
    final first = startOfMonth(d);
    return [
      for (var i = 0; i < daysInMonth(first); i++)
        if (isDoneOn(addDays(first, i))) addDays(first, i),
    ];
  }

  /// A monthly goal whose month (the one holding [d]) has hit its goal. A
  /// monthly habit happens N days a month, so once those are logged the
  /// whole month counts as done, not only the days it was logged.
  bool isMonthDoneOn(DateTime d) =>
      isMonthly && doneDaysInMonth(d).length >= monthlyDays;

  /// Covered by the month's goal without being logged on [d] itself.
  bool isCoveredByMonthOn(DateTime d) => !isDoneOn(d) && isMonthDoneOn(d);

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
