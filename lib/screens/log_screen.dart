import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../logic/dates.dart';
import '../logic/stats.dart';
import '../models/habit.dart';
import '../domain/app_settings.dart';
import '../state/app_clock.dart';
import '../state/habits_cubit.dart';
import '../state/settings_cubit.dart';
import '../theme.dart';
import '../widgets/neon.dart';

/// "Log a value" for measurable habits: stepper, quick add, live timer.
class LogScreen extends StatefulWidget {
  const LogScreen({super.key, required this.habitId, required this.day});

  final String habitId;
  final DateTime day;

  @override
  State<LogScreen> createState() => _LogScreenState();
}

class _LogScreenState extends State<LogScreen> {
  double? _value;
  int _tab = 0;
  final _note = TextEditingController();
  final _watch = Stopwatch();
  Timer? _ticker;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_value == null) {
      final h = context.read<HabitsCubit>().state.byId(widget.habitId);
      if (h != null) {
        _value = h.valueOn(widget.day);
        _note.text = h.notes[dayKey(widget.day)] ?? '';
      }
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _note.dispose();
    super.dispose();
  }

  bool _isTimeUnit(Habit h) => h.unit == 'min' || h.unit == 'hr';

  void _set(double v) =>
      setState(() => _value = math.max(0, (v * 100).round() / 100));

  void _toggleTimer() {
    setState(() {
      if (_watch.isRunning) {
        _watch.stop();
        _ticker?.cancel();
      } else {
        _watch.start();
        _ticker = Timer.periodic(
          const Duration(seconds: 1),
          (_) => setState(() {}),
        );
      }
    });
  }

  void _addTimer(Habit h) {
    final minutes = _watch.elapsed.inSeconds / 60;
    final add = h.unit == 'hr' ? minutes / 60 : minutes;
    _watch
      ..stop()
      ..reset();
    _ticker?.cancel();
    _set((_value ?? 0) + add);
    setState(() => _tab = 0);
  }

  String _clock(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return h > 0 ? '$h:$m:$s' : '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final habitsState = context.watch<HabitsCubit>().state;
    final settings = context.watch<SettingsCubit>().state;
    final today = context.read<AppClock>().today;
    final accent = Theme.of(context).colorScheme.primary;
    final h = habitsState.byId(widget.habitId);
    if (h == null) {
      return const Scaffold(body: Center(child: Text('Habit not found')));
    }
    final c = h.color;
    final v = _value ?? 0;
    final t = h.target;
    final isToday = sameDay(widget.day, today);
    final pct = t == null || t <= 0
        ? (v > 0 ? 100 : 0)
        : math.min(100, (100 * v / t).round());
    final left = t == null ? 0.0 : t - v;
    final stats = settings.stats(h, today);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  CircleIconButton(
                    icon: Icons.chevron_left_rounded,
                    label: 'Back',
                    onTap: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          h.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppFonts.display(size: 22),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${isToday ? 'Today' : shortDate(widget.day)}'
                          '${t == null ? '' : ' · target ${fmtNum(t)} ${h.unit}'}',
                          style: AppFonts.body(size: 13, color: Neon.muted),
                        ),
                      ],
                    ),
                  ),
                  HabitIconTile(
                    icon: h.icon,
                    color: c,
                    size: 44,
                    radius: 14,
                    iconSize: 22,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              NeonSegmented(
                labels: const ['Enter value', 'Live timer'],
                selected: _tab,
                height: 44,
                selectedColors: const [Neon.line, Neon.line],
                selectedFg: Neon.text,
                onChanged: (i) => setState(() => _tab = i),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: [
                    if (_tab == 0)
                      _valueCard(h, v, pct, left, c)
                    else
                      _timerCard(h, accent),
                    const SizedBox(height: 20),
                    Labeled(
                      label: 'QUICK ADD',
                      child: Row(
                        children: [
                          Expanded(
                            flex: 10,
                            child: _quick(
                              '+${fmtNum(h.step * 2)} ${h.unit}',
                              () => _set(v + h.step * 2),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 10,
                            child: _quick(
                              '+${fmtNum(h.step * 4)} ${h.unit}',
                              () => _set(v + h.step * 4),
                            ),
                          ),
                          if (t != null) ...[
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 14,
                              child: NeonBox(
                                height: 48,
                                radius: 14,
                                color: c.withValues(alpha: 0.1),
                                borderColor: c.withValues(alpha: 0.5),
                                onTap: () => _set(math.max(v, t)),
                                child: Center(
                                  child: Text(
                                    'Hit target',
                                    style: AppFonts.display(
                                      size: 15,
                                      weight: FontWeight.w600,
                                      color: c,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text('NOTE', style: AppFonts.label()),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _note,
                      style: AppFonts.body(size: 15),
                      decoration: InputDecoration(
                        hintText: 'How did it go? (optional)',
                        hintStyle: AppFonts.body(size: 15, color: Neon.muted),
                        filled: true,
                        fillColor: Neon.surface,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Neon.line),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: accent),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    NeonBox(
                      height: 52,
                      radius: 14,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.local_fire_department_outlined,
                            size: 18,
                            color: Neon.orange,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              h.isMonthly
                                  ? 'Monthly goal'
                                  : h.isWeekly
                                  ? 'Weekly goal'
                                  : 'Current streak',
                              style: AppFonts.body(color: Neon.muted),
                            ),
                          ),
                          Text(
                            h.isPeriodic
                                ? '${stats.periodProgress(widget.day).done} of ${h.goalDays} days'
                                : plural(stats.currentStreak, 'day'),
                            style: AppFonts.display(
                              size: 15,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                label: 'Save ${fmtNum(v)} ${h.unit}',
                onPressed: () {
                  context.read<HabitsCubit>().setValue(
                    h.id,
                    widget.day,
                    v,
                    note: _note.text,
                  );
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _quick(String label, VoidCallback onTap) => NeonBox(
    height: 48,
    radius: 14,
    onTap: onTap,
    child: Center(
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppFonts.display(size: 15, weight: FontWeight.w600),
      ),
    ),
  );

  Widget _valueCard(Habit h, double v, int pct, double left, Color c) =>
      NeonCard(
        radius: 28,
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 22),
        child: Column(
          children: [
            Row(
              children: [
                CircleIconButton(
                  icon: Icons.remove_rounded,
                  label: 'Subtract ${fmtNum(h.step)} ${h.unit}',
                  size: 52,
                  iconSize: 22,
                  color: Neon.surface2,
                  borderColor: Neon.line2,
                  onTap: v <= 0 ? null : () => _set(v - h.step),
                ),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          fmtNum(v),
                          style: AppFonts.display(
                            size: 88,
                            height: 1,
                            letterSpacing: -3.5,
                            color: c,
                            shadows: [
                              Shadow(
                                color: c.withValues(alpha: 0.55),
                                blurRadius: 28,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          h.unit,
                          style: AppFonts.display(
                            size: 22,
                            weight: FontWeight.w600,
                            color: Neon.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                CircleIconButton(
                  icon: Icons.add_rounded,
                  label: 'Add ${fmtNum(h.step)} ${h.unit}',
                  size: 52,
                  iconSize: 22,
                  color: c.withValues(alpha: 0.14),
                  borderColor: c,
                  iconColor: c,
                  onTap: () => _set(v + h.step),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: pct / 100,
                minHeight: 8,
                backgroundColor: Neon.line,
                color: c,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    h.target == null
                        ? 'No daily target'
                        : "$pct% of today's target",
                    style: AppFonts.body(size: 12, color: Neon.muted),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    h.target == null
                        ? ''
                        : left > 0
                        ? '${fmtNum(left)} ${h.unit} to go'
                        : 'Target reached',
                    textAlign: TextAlign.right,
                    style: AppFonts.body(size: 12, color: Neon.muted),
                  ),
                ),
              ],
            ),
          ],
        ),
      );

  Widget _timerCard(Habit h, Color accent) {
    final c = h.color;
    if (!_isTimeUnit(h)) {
      return NeonCard(
        radius: 28,
        child: Text(
          'The live timer is for habits measured in minutes or hours.',
          style: AppFonts.body(color: Neon.muted, height: 1.45),
        ),
      );
    }
    final running = _watch.isRunning;
    return NeonCard(
      radius: 28,
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 22),
      child: Column(
        children: [
          Text(
            _clock(_watch.elapsed),
            style: AppFonts.display(
              size: 72,
              height: 1,
              letterSpacing: -2,
              color: c,
              shadows: [
                Shadow(color: c.withValues(alpha: 0.55), blurRadius: 28),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: NeonBox(
                  height: 48,
                  radius: 14,
                  color: c.withValues(alpha: 0.14),
                  borderColor: c,
                  onTap: _toggleTimer,
                  child: Center(
                    child: Text(
                      running
                          ? 'Pause'
                          : (_watch.elapsed == Duration.zero
                                ? 'Start'
                                : 'Resume'),
                      style: AppFonts.display(
                        size: 15,
                        weight: FontWeight.w600,
                        color: c,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: NeonBox(
                  height: 48,
                  radius: 14,
                  onTap: _watch.elapsed.inSeconds == 0
                      ? null
                      : () => _addTimer(h),
                  child: Center(
                    child: Text(
                      'Add to log',
                      style: AppFonts.display(
                        size: 15,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
