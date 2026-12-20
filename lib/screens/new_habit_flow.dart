import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../logic/dates.dart';
import '../models/habit.dart';
import '../state/app_clock.dart';
import '../state/habits_cubit.dart';
import '../state/reminders_cubit.dart';
import '../theme.dart';
import '../widgets/neon.dart';

/// The four-step "New habit" flow. Pass [editing] to edit a habit instead.
class NewHabitFlow extends StatefulWidget {
  const NewHabitFlow({super.key, this.editing});

  final Habit? editing;

  @override
  State<NewHabitFlow> createState() => _NewHabitFlowState();
}

class _NewHabitFlowState extends State<NewHabitFlow> {
  static const _steps = 4;
  int _step = 1;

  HabitType _type = HabitType.measurable;
  HabitDirection _dir = HabitDirection.build;
  final _name = TextEditingController();
  int _icon = 0;
  String _iconGroup = habitIcons.first.group;
  int _color = 0;
  String _unit = 'km';
  final List<String> _customUnits = [];
  final _target = TextEditingController();
  GoalKind _goal = GoalKind.daily;
  int _weeklyDays = 3;
  int _monthlyDays = 10;
  String _category = 'Fitness';
  final List<String> _customCategories = [];
  bool _reminder = true;
  TimeOfDay _time = const TimeOfDay(hour: 7, minute: 0);

  /// Every day, so a new reminder rings the next time its hour comes round.
  List<bool> _days = List.filled(7, true);

  @override
  void initState() {
    super.initState();
    final h = widget.editing;
    if (h != null) {
      _type = h.type;
      _dir = h.direction;
      _name.text = h.name;
      _icon = h.iconIndex % habitIcons.length;
      _iconGroup = habitIcons[_icon].group;
      _color = h.colorIndex;
      if (h.unit.isNotEmpty) _unit = h.unit;
      if (!unitSteps.containsKey(_unit)) _customUnits.add(_unit);
      _target.text = h.target == null ? '' : fmtNum(h.target!);
      _goal = h.goal;
      _weeklyDays = h.weeklyDays;
      _monthlyDays = h.monthlyDays;
      _category = h.category;
      if (_category.isNotEmpty && !defaultCategories.contains(_category)) {
        _customCategories.add(_category);
      }
      _reminder = h.reminder;
      _time = TimeOfDay(
        hour: h.reminderMinutes ~/ 60,
        minute: h.reminderMinutes % 60,
      );
      _days = [...h.reminderDays];
    }
    _name.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _name.dispose();
    _target.dispose();
    super.dispose();
  }

  void _back() {
    if (_step == 1) {
      Navigator.pop(context);
    } else {
      setState(() => _step--);
    }
  }

  void _next() {
    FocusScope.of(context).unfocus();
    if (_step < _steps) {
      setState(() => _step++);
    } else {
      _save();
    }
  }

  /// Asks for notification permission once per visit to the flow, when a
  /// reminder is switched on.
  bool _askedForReminders = false;

  void _reminderTurnedOn() {
    if (_askedForReminders) return;
    _askedForReminders = true;
    context.read<RemindersCubit>().reminderTurnedOn();
  }

  void _save() {
    final cubit = context.read<HabitsCubit>();
    final reminders = context.read<RemindersCubit>();
    final measurable = _type == HabitType.measurable;
    final target = double.tryParse(_target.text.trim().replaceAll(',', '.'));
    final base =
        widget.editing ??
        Habit(
          id: '${DateTime.now().microsecondsSinceEpoch}-${math.Random().nextInt(1 << 20)}',
          name: '',
          createdAt: context.read<AppClock>().today,
        );
    final h = base.copyWith(
      name: _name.text.trim(),
      type: _type,
      direction: _dir,
      iconIndex: _icon,
      colorIndex: _color,
      unit: measurable ? _unit : '',
      target: measurable && target != null && target > 0 ? target : null,
      step: measurable ? (unitSteps[_unit] ?? 1) : 1,
      goal: _goal,
      weeklyDays: _weeklyDays,
      monthlyDays: _monthlyDays,
      category: _category,
      reminder: _reminder,
      reminderMinutes: _time.hour * 60 + _time.minute,
      reminderDays: _days,
    );
    if (widget.editing == null) {
      cubit.add(h);
    } else {
      cubit.save(h);
    }
    // A new habit's reminder starts on, so saving it is switching it on.
    final switchedOn = _reminder && !(widget.editing?.reminder ?? false);
    Navigator.pop(context);
    if (switchedOn && !_askedForReminders) reminders.reminderTurnedOn();
  }

  void _setGoalDays(int n) => setState(() {
    if (_goal == GoalKind.monthly) {
      _monthlyDays = n.clamp(1, maxMonthlyDays);
    } else {
      _weeklyDays = n.clamp(1, maxWeeklyDays);
    }
  });

  bool get _canContinue => _step != 2 || _name.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final editing = widget.editing != null;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              StepHeader(
                step: _step,
                total: _steps,
                close: _step == 1,
                onBack: _back,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: KeyedSubtree(
                    key: ValueKey(_step),
                    child: ListView(
                      children: switch (_step) {
                        1 => _stepType(),
                        2 => _stepLook(),
                        3 => _stepTrack(),
                        _ => _stepSchedule(),
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                label: _step < _steps
                    ? 'Continue'
                    : (editing ? 'Save changes' : 'Create habit'),
                onPressed: _canContinue ? _next : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _title(String t, [String? sub]) => Padding(
    padding: const EdgeInsets.only(bottom: 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t,
          style: AppFonts.display(size: 30, height: 1.1, letterSpacing: -0.6),
        ),
        if (sub != null) ...[
          const SizedBox(height: 8),
          Text(
            sub,
            style: AppFonts.body(size: 14, color: Neon.muted, height: 1.45),
          ),
        ],
      ],
    ),
  );

  // ---- Step 1: type ----------------------------------------------------

  List<Widget> _stepType() {
    final tick = _type == HabitType.tick;
    final build = _dir == HabitDirection.build;
    return [
      _title(
        'What are you tracking?',
        'Pick how a day counts as done. You can change this later.',
      ),
      _typeCard(
        selected: tick,
        color: Neon.lime,
        icon: Icons.check_rounded,
        title: 'Tick',
        sub: 'Done or not done, once a day',
        onTap: () => setState(() => _type = HabitType.tick),
      ),
      const SizedBox(height: 12),
      _typeCard(
        selected: !tick,
        color: Neon.cyan,
        icon: Icons.bar_chart_rounded,
        title: 'Measurable',
        sub: 'Log a number: time, distance, pages, reps',
        onTap: () => setState(() => _type = HabitType.measurable),
      ),
      const SizedBox(height: 24),
      Labeled(
        label: 'DIRECTION',
        child: NeonSegmented(
          labels: const ['Build it', 'Quit it'],
          icons: const [Icons.trending_up_rounded, Icons.block_rounded],
          selected: build ? 0 : 1,
          selectedColors: [Theme.of(context).colorScheme.primary, Neon.orange],
          onChanged: (i) => setState(
            () => _dir = i == 0 ? HabitDirection.build : HabitDirection.quit,
          ),
        ),
      ),
      const SizedBox(height: 10),
      Text(
        build
            ? 'A positive routine. Every completed day adds to your streak.'
            : 'A pattern you want to stop. Each day you resist adds to your '
                  'streak; a relapse resets it.',
        style: AppFonts.body(size: 13, color: Neon.muted, height: 1.45),
      ),
    ];
  }

  Widget _typeCard({
    required bool selected,
    required Color color,
    required IconData icon,
    required String title,
    required String sub,
    required VoidCallback onTap,
  }) => NeonBox(
    height: 96,
    radius: 22,
    borderWidth: 1.5,
    color: selected ? color.withValues(alpha: 0.08) : Neon.surface,
    borderColor: selected ? color : Neon.line,
    glow: selected ? neonGlow(color, blur: 22, alpha: 0.25) : null,
    onTap: onTap,
    selected: selected,
    semanticLabel: '$title. $sub',
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      children: [
        HabitIconTile(
          icon: icon,
          color: color,
          size: 52,
          radius: 16,
          iconSize: 26,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppFonts.display(size: 19)),
              const SizedBox(height: 4),
              Text(sub, style: AppFonts.body(size: 13, color: Neon.muted)),
            ],
          ),
        ),
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: selected ? color : Colors.transparent,
            border: Border.all(color: selected ? color : Neon.line3, width: 2),
          ),
        ),
      ],
    ),
  );

  // ---- Step 2: name and look ------------------------------------------

  List<Widget> _stepLook() {
    final c = Neon.palette[_color];
    return [
      Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: c.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: c, width: 1.5),
              boxShadow: neonGlow(c, blur: 22, alpha: 0.4),
            ),
            child: Icon(habitIcons[_icon].icon, color: c, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Make it yours',
                  style: AppFonts.display(size: 30, height: 1.1),
                ),
                const SizedBox(height: 6),
                Text(
                  'A name, an icon and a glow you will spot at a glance.',
                  style: AppFonts.body(
                    size: 14,
                    color: Neon.muted,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 24),
      Text('NAME', style: AppFonts.label()),
      const SizedBox(height: 8),
      _textField(
        controller: _name,
        hint: 'e.g. Morning run',
        autofocus: widget.editing == null,
      ),
      const SizedBox(height: 24),
      Labeled(
        label: 'ICON',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 36,
              child: ListView.separated(
                key: const ValueKey('icon-groups'),
                scrollDirection: Axis.horizontal,
                itemCount: habitIconGroups.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, i) => NeonChip(
                  height: 36,
                  color: c,
                  label: habitIconGroups[i],
                  selected: habitIconGroups[i] == _iconGroup,
                  onTap: () => setState(() => _iconGroup = habitIconGroups[i]),
                ),
              ),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 6,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [
                for (final i in habitIconsIn(_iconGroup))
                  NeonBox(
                    radius: 14,
                    borderWidth: 1.5,
                    color: i == _icon
                        ? c.withValues(alpha: 0.14)
                        : Neon.surface,
                    borderColor: i == _icon ? c : Neon.line,
                    onTap: () => setState(() => _icon = i),
                    selected: i == _icon,
                    semanticLabel: '${habitIcons[i].label} icon',
                    child: Center(
                      child: Icon(
                        habitIcons[i].icon,
                        color: i == _icon ? c : Neon.muted,
                        size: 22,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      Labeled(
        label: 'GLOW',
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < Neon.palette.length; i++)
              Semantics(
                button: true,
                selected: i == _color,
                label: Neon.paletteNames[i],
                excludeSemantics: true,
                child: InkResponse(
                  onTap: () => setState(() => _color = i),
                  radius: 26,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Neon.palette[i],
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: i == _color ? Neon.text : Neon.bg,
                        width: 3,
                      ),
                      boxShadow: i == _color
                          ? neonGlow(Neon.palette[i], alpha: 0.7)
                          : null,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ];
  }

  // ---- Step 3: tracking -----------------------------------------------

  List<Widget> _stepTrack() {
    final accent = Theme.of(context).colorScheme.primary;
    final measurable = _type == HabitType.measurable;
    final periodic = _goal != GoalKind.daily;
    final monthly = _goal == GoalKind.monthly;
    final period = monthly ? 'month' : 'week';
    final goalDays = monthly ? _monthlyDays : _weeklyDays;
    final maxDays = monthly ? maxMonthlyDays : maxWeeklyDays;
    final units = [...unitSteps.keys, ..._customUnits];
    return [
      _title(measurable ? 'How do you measure it?' : 'How often?'),
      if (measurable) ...[
        Labeled(
          label: 'UNIT',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final u in units)
                NeonChip(
                  label: u,
                  selected: u == _unit,
                  onTap: () => setState(() => _unit = u),
                ),
              NeonBox(
                height: 44,
                radius: 22,
                dashed: true,
                borderColor: Neon.line3,
                color: Colors.transparent,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                semanticLabel: 'Custom unit',
                onTap: () async {
                  final u = await promptText(
                    context,
                    title: 'Custom unit',
                    hint: 'e.g. laps',
                  );
                  final v = u?.trim() ?? '';
                  if (v.isNotEmpty) {
                    setState(() {
                      if (!units.contains(v)) _customUnits.add(v);
                      _unit = v;
                    });
                  }
                },
                child: Center(
                  widthFactor: 1,
                  child: Text(
                    'Custom',
                    style: AppFonts.body(
                      weight: FontWeight.w600,
                      color: accent,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text('DAILY TARGET (OPTIONAL)', style: AppFonts.label()),
        const SizedBox(height: 8),
        NeonBox(
          height: 64,
          radius: 18,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _target,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],
                  style: AppFonts.display(size: 30),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: '5',
                    hintStyle: AppFonts.display(size: 30, color: Neon.line3),
                  ),
                ),
              ),
              Text(
                _unit,
                style: AppFonts.display(
                  size: 18,
                  weight: FontWeight.w600,
                  color: accent,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Leave empty and any logged value counts as done.',
          style: AppFonts.body(size: 13, color: Neon.muted),
        ),
        const SizedBox(height: 24),
      ],
      Labeled(
        label: 'GOAL',
        child: NeonSegmented(
          labels: const ['Every day', 'Weekly', 'Monthly'],
          selected: _goal.index,
          onChanged: (i) => setState(() => _goal = GoalKind.values[i]),
        ),
      ),
      if (periodic) ...[
        const SizedBox(height: 10),
        NeonBox(
          height: 72,
          radius: 18,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              CircleIconButton(
                icon: Icons.remove_rounded,
                label: 'Fewer days per $period',
                size: 48,
                color: Neon.surface2,
                borderColor: Neon.line2,
                onTap: goalDays <= 1 ? null : () => _setGoalDays(goalDays - 1),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '$goalDays',
                      style: AppFonts.display(
                        size: 38,
                        height: 1,
                        color: accent,
                        shadows: [
                          Shadow(
                            color: accent.withValues(alpha: 0.5),
                            blurRadius: 18,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        goalDays == 1 ? 'day per $period' : 'days per $period',
                        style: AppFonts.body(size: 15, weight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
              CircleIconButton(
                icon: Icons.add_rounded,
                label: 'More days per $period',
                size: 48,
                color: accent.withValues(alpha: 0.14),
                borderColor: accent,
                iconColor: accent,
                onTap: goalDays >= maxDays
                    ? null
                    : () => _setGoalDays(goalDays + 1),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '${measurable ? 'Hit your target' : 'Tick it off'} on $goalDays '
          '${goalDays == 1 ? 'day' : 'days'} a $period. Days off never break '
          'the streak.',
          style: AppFonts.body(size: 13, color: Neon.muted, height: 1.45),
        ),
      ],
    ];
  }

  // ---- Step 4: category and reminder ----------------------------------

  List<Widget> _stepSchedule() {
    final accent = Theme.of(context).colorScheme.primary;
    final cats = [...defaultCategories, ..._customCategories];
    const letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return [
      _title('Where does it fit?'),
      Labeled(
        label: 'CATEGORY',
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in cats)
              NeonChip(
                label: c,
                selected: c == _category,
                onTap: () =>
                    setState(() => _category = c == _category ? '' : c),
              ),
            NeonBox(
              height: 44,
              radius: 22,
              dashed: true,
              borderColor: Neon.line3,
              color: Colors.transparent,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              semanticLabel: 'New category',
              onTap: () async {
                final v =
                    (await promptText(
                      context,
                      title: 'New category',
                      hint: 'e.g. Mindfulness',
                    ))?.trim() ??
                    '';
                if (v.isNotEmpty) {
                  setState(() {
                    if (!cats.contains(v)) _customCategories.add(v);
                    _category = v;
                  });
                }
              },
              child: Center(
                widthFactor: 1,
                child: Text(
                  'New category',
                  style: AppFonts.body(weight: FontWeight.w600, color: accent),
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      NeonCard(
        radius: 22,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Remind me', style: AppFonts.display(size: 17)),
                      const SizedBox(height: 2),
                      Text(
                        'A nudge at the time you choose',
                        style: AppFonts.body(size: 13, color: Neon.muted),
                      ),
                    ],
                  ),
                ),
                NeonSwitch(
                  label: 'Reminder',
                  value: _reminder,
                  onChanged: (v) {
                    setState(() => _reminder = v);
                    if (v) _reminderTurnedOn();
                  },
                ),
              ],
            ),
            if (_reminder) ...[
              const SizedBox(height: 16),
              NeonBox(
                height: 64,
                radius: 16,
                color: Neon.surface2,
                semanticLabel:
                    'Reminder time, ${_time.format(context)}. Change',
                onTap: () async {
                  final t = await showTimePicker(
                    context: context,
                    initialTime: _time,
                  );
                  if (t != null) setState(() => _time = t);
                },
                child: Center(
                  child: Text(
                    _time.format(context),
                    style: AppFonts.display(size: 30, color: accent),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  for (var i = 0; i < 7; i++) ...[
                    if (i > 0) const SizedBox(width: 6),
                    Expanded(
                      child: NeonBox(
                        height: 44,
                        radius: 22,
                        borderWidth: 1.5,
                        color: _days[i]
                            ? accent.withValues(alpha: 0.14)
                            : Neon.surface2,
                        borderColor: _days[i] ? accent : Neon.line,
                        selected: _days[i],
                        semanticLabel: weekdayNames[i],
                        onTap: () => setState(() => _days[i] = !_days[i]),
                        child: Center(
                          child: Text(
                            letters[i],
                            style: AppFonts.body(
                              weight: FontWeight.w600,
                              color: _days[i] ? accent : Neon.muted,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    ];
  }

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    bool autofocus = false,
  }) {
    final accent = Theme.of(context).colorScheme.primary;
    return TextField(
      controller: controller,
      autofocus: autofocus,
      textCapitalization: TextCapitalization.sentences,
      style: AppFonts.body(size: 17, weight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppFonts.body(size: 17, color: Neon.muted),
        filled: true,
        fillColor: Neon.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Neon.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: accent, width: 1.5),
        ),
      ),
    );
  }
}
