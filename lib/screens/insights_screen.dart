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
import 'habit_actions.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key, this.habitId, required this.onSelect});

  final String? habitId;
  final ValueChanged<String> onSelect;

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  int _range = 30;

  @override
  Widget build(BuildContext context) {
    final habitsState = context.watch<HabitsCubit>().state;
    final settings = context.watch<SettingsCubit>().state;
    final today = context.read<AppClock>().today;
    final habits = habitsState.active;
    if (habits.isEmpty) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('INSIGHTS', style: AppFonts.label()),
              const SizedBox(height: 4),
              Text('Nothing to show yet', style: AppFonts.display(size: 30)),
              const SizedBox(height: 8),
              Text(
                'Streaks, trends and your best days appear once you track a habit.',
                style: AppFonts.body(color: Neon.muted, height: 1.45),
              ),
            ],
          ),
        ),
      );
    }
    final h = habits.firstWhere(
      (x) => x.id == widget.habitId,
      orElse: () => habits.first,
    );
    final c = h.color;
    final stats = settings.stats(h, today);
    final streak = stats.currentStreak;
    final since = stats.currentStreakStart;
    final unit = stats.streakUnit;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('INSIGHTS', style: AppFonts.label()),
                    const SizedBox(height: 4),
                    Text(
                      h.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppFonts.display(
                        size: 30,
                        height: 1.05,
                        letterSpacing: -0.6,
                      ),
                    ),
                  ],
                ),
              ),
              CircleIconButton(
                icon: Icons.timeline_rounded,
                label: 'Open timeline',
                onTap: () => openTimeline(context, h),
              ),
              const SizedBox(width: 8),
              CircleIconButton(
                icon: Icons.more_horiz_rounded,
                label: 'Habit options',
                onTap: () => showHabitOptions(context, h, day: today),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: habits.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, i) => NeonChip(
                height: 36,
                label: habits[i].name,
                color: habits[i].color,
                selected: habits[i].id == h.id,
                onTap: () => widget.onSelect(habits[i].id),
              ),
            ),
          ),
          const SizedBox(height: 16),
          NeonCard(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Text(
                  '$streak',
                  style: AppFonts.display(
                    size: 64,
                    height: 1,
                    letterSpacing: -2.5,
                    color: c,
                    shadows: [
                      Shadow(color: c.withValues(alpha: 0.55), blurRadius: 24),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '$unit\nstreak',
                  style: AppFonts.display(
                    size: 15,
                    weight: FontWeight.w600,
                    color: Neon.muted,
                    height: 1.15,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _kv('Best streak', plural(stats.bestStreak, unit)),
                      const SizedBox(height: 12),
                      _kv(
                        'Running since',
                        since == null ? '–' : shortDate(since),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _tile(
                  '${(stats.completionRate * 100).round()}%',
                  'Completion',
                  c,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _tile('${stats.doneThisMonth}', 'This month', null),
              ),
              const SizedBox(width: 10),
              Expanded(child: _tile('${stats.totalDone}', 'All time', null)),
            ],
          ),
          const SizedBox(height: 16),
          _Heatmap(habit: h, stats: stats),
          const SizedBox(height: 16),
          NeonCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Completion trend',
                        style: AppFonts.display(size: 17),
                      ),
                    ),
                    for (final r in const [7, 30, 90]) ...[
                      const SizedBox(width: 4),
                      NeonChip(
                        height: 32,
                        label: '${r}d',
                        color: c,
                        selected: _range == r,
                        onTap: () => setState(() => _range = r),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                Semantics(
                  label: 'Completion trend over the last $_range days',
                  child: SizedBox(
                    height: 130,
                    child: CustomPaint(
                      painter: _TrendPainter(stats.trend(_range), c),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      shortDate(addDays(today, -(_range - 1))),
                      style: AppFonts.body(size: 11, color: Neon.muted),
                    ),
                    Text(
                      shortDate(addDays(today, -((_range - 1) ~/ 2))),
                      style: AppFonts.body(size: 11, color: Neon.muted),
                    ),
                    Text(
                      'Today',
                      style: AppFonts.body(size: 11, color: Neon.muted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _BestDays(stats: stats, color: c, monday: settings.weekStartsMonday),
          const SizedBox(height: 16),
          _StreakHistory(stats: stats, color: c),
        ],
      ),
    );
  }

  Widget _kv(String k, String v) => Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Text(
        k,
        textAlign: TextAlign.right,
        style: AppFonts.body(size: 12, color: Neon.muted),
      ),
      const SizedBox(height: 2),
      Text(
        v,
        textAlign: TextAlign.right,
        style: AppFonts.display(size: 17, weight: FontWeight.w600),
      ),
    ],
  );

  Widget _tile(String value, String label, Color? c) => NeonBox(
    radius: 18,
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: AppFonts.display(size: 24, color: c)),
        const SizedBox(height: 4),
        Text(label, style: AppFonts.body(size: 12, color: Neon.muted)),
      ],
    ),
  );
}

class _Heatmap extends StatelessWidget {
  const _Heatmap({required this.habit, required this.stats});

  final Habit habit;
  final HabitStats stats;

  static const _weeks = 20;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;
    final today = stats.today;
    final first = stats.firstDay;
    final start = addDays(settings.weekStart(today), -7 * (_weeks - 1));
    final c = habit.color;
    return NeonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Last 20 weeks', style: AppFonts.display(size: 17)),
              ),
              Text(
                'Tap a day to edit',
                style: AppFonts.body(size: 12, color: Neon.muted),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (var w = 0; w < _weeks; w++)
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final d = addDays(start, 7 * w);
                      final prev = addDays(d, -7);
                      final show = w == 0 || prev.month != d.month;
                      return Text(
                        show && w < _weeks - 1 ? shortMonth(d.month) : '',
                        softWrap: false,
                        overflow: TextOverflow.visible,
                        style: AppFonts.body(size: 11, color: Neon.muted),
                      );
                    },
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Semantics(
            label: 'Completion heatmap for the last 20 weeks',
            child: Row(
              children: [
                for (var w = 0; w < _weeks; w++) ...[
                  if (w > 0) const SizedBox(width: 3),
                  Expanded(
                    child: Column(
                      children: [
                        for (var i = 0; i < 7; i++) ...[
                          if (i > 0) const SizedBox(height: 3),
                          Builder(
                            builder: (context) {
                              final d = addDays(start, 7 * w + i);
                              final future = d.isAfter(today);
                              final before = d.isBefore(first);
                              final p = habit.progressOn(d);
                              final bg = future
                                  ? Colors.transparent
                                  : p >= 1
                                  ? c
                                  : p > 0
                                  ? c.withValues(alpha: 0.35)
                                  : (before ? Neon.surface2 : Neon.line);
                              return GestureDetector(
                                onTap: future
                                    ? null
                                    : () => habit.isMeasurable
                                          ? openLog(context, habit, d)
                                          : context
                                                .read<HabitsCubit>()
                                                .toggleTick(habit.id, d),
                                child: AspectRatio(
                                  aspectRatio: 1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: bg,
                                      borderRadius: BorderRadius.circular(3),
                                      border: sameDay(d, today)
                                          ? Border.all(color: Neon.text)
                                          : null,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendPainter extends CustomPainter {
  _TrendPainter(this.values, this.color);

  final List<double> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = Neon.line
      ..strokeWidth = 1;
    for (var i = 0; i <= 2; i++) {
      final y = 8 + (size.height - 16) * i / 2;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    if (values.isEmpty) return;
    final n = values.length;
    Offset at(int i) => Offset(
      n == 1 ? size.width : size.width * i / (n - 1),
      8 + (size.height - 16) * (1 - values[i]),
    );
    final line = Path()..moveTo(at(0).dx, at(0).dy);
    for (var i = 1; i < n; i++) {
      line.lineTo(at(i).dx, at(i).dy);
    }
    final area = Path.from(line)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(area, Paint()..color = color.withValues(alpha: 0.12));
    canvas.drawPath(
      line,
      Paint()
        ..color = color.withValues(alpha: 0.6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
    final last = at(n - 1);
    canvas.drawCircle(last, 6, Paint()..color = Neon.surface);
    canvas.drawCircle(last, 4.5, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_TrendPainter old) =>
      old.color != color || !_listEq(old.values, values);

  static bool _listEq(List<double> a, List<double> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

class _BestDays extends StatelessWidget {
  const _BestDays({
    required this.stats,
    required this.color,
    required this.monday,
  });

  final HabitStats stats;
  final Color color;
  final bool monday;

  @override
  Widget build(BuildContext context) {
    final rates = stats.weekdayRates;
    final names = monday
        ? weekdayNames
        : [weekdayNames[6], ...weekdayNames.sublist(0, 6)];
    var top = 0;
    for (var i = 1; i < 7; i++) {
      if (rates[i] > rates[top]) top = i;
    }
    return NeonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Best days', style: AppFonts.display(size: 17)),
              ),
              Text(
                '${names[top]} wins',
                style: AppFonts.body(size: 12, color: color),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 150,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < 7; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: Semantics(
                      label: '${names[i]}, ${(rates[i] * 100).round()} percent',
                      excludeSemantics: true,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${(rates[i] * 100).round()}%',
                            style: AppFonts.body(
                              size: 11,
                              weight: FontWeight.w600,
                              color: i == top ? color : Neon.muted,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            height: math.max(4, rates[i] * 100),
                            decoration: BoxDecoration(
                              color: i == top
                                  ? color
                                  : color.withValues(alpha: 0.26),
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: i == top ? neonGlow(color) : null,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            names[i][0],
                            style: AppFonts.body(
                              size: 12,
                              weight: FontWeight.w600,
                              color: Neon.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StreakHistory extends StatelessWidget {
  const _StreakHistory({required this.stats, required this.color});

  final HabitStats stats;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final runs = stats.runs;
    final current = stats.currentStreak > 0 && runs.isNotEmpty
        ? runs.last
        : null;
    final top = [...runs]..sort((a, b) => b.length.compareTo(a.length));
    final shown = top.take(5).toList();
    final best = shown.isEmpty ? 1 : shown.first.length;
    final unit = switch (stats.streakUnit) {
      'week' => 'w',
      'month' => 'mo',
      _ => 'd',
    };
    return NeonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Streak history', style: AppFonts.display(size: 17)),
          const SizedBox(height: 14),
          if (shown.isEmpty)
            Text(
              'No streaks yet. One day is all it takes to start.',
              style: AppFonts.body(size: 13, color: Neon.muted),
            ),
          for (final r in shown) ...[
            Row(
              children: [
                SizedBox(
                  width: 120,
                  child: Text(
                    identical(r, current)
                        ? '${shortDate(r.start)} – today'
                        : '${shortDate(r.start)} – ${shortDate(r.end)}',
                    style: AppFonts.body(size: 12, color: Neon.muted),
                  ),
                ),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: r.length / best,
                      minHeight: 8,
                      backgroundColor: Neon.line,
                      color: identical(r, current)
                          ? color
                          : color.withValues(alpha: 0.3),
                    ),
                  ),
                ),
                SizedBox(
                  width: 44,
                  child: Text(
                    '${r.length}$unit',
                    textAlign: TextAlign.right,
                    style: AppFonts.display(
                      size: 14,
                      weight: FontWeight.w600,
                      color: identical(r, current) ? color : Neon.text,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
