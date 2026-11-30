import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../logic/dates.dart';
import '../models/habit.dart';
import '../domain/app_settings.dart';
import '../state/app_clock.dart';
import '../state/habits_cubit.dart';
import '../state/settings_cubit.dart';
import '../theme.dart';
import '../widgets/neon.dart';

class WeekScreen extends StatefulWidget {
  const WeekScreen({super.key, required this.onOpenInsights});

  final ValueChanged<String> onOpenInsights;

  @override
  State<WeekScreen> createState() => _WeekScreenState();
}

class _WeekScreenState extends State<WeekScreen> {
  int _offset = 0;

  String _title() => switch (_offset) {
    0 => 'THIS WEEK',
    -1 => 'LAST WEEK',
    _ => '${-_offset} WEEKS AGO',
  };

  @override
  Widget build(BuildContext context) {
    final habitsState = context.watch<HabitsCubit>().state;
    final settings = context.watch<SettingsCubit>().state;
    final today = context.read<AppClock>().today;
    final accent = Theme.of(context).colorScheme.primary;
    final start = addDays(settings.weekStart(today), 7 * _offset);
    final end = addDays(start, 6);
    final habits = habitsState.active;
    final elapsed = List.generate(
      7,
      (i) => addDays(start, i),
    ).where((d) => !d.isAfter(today)).toList();
    final daysLeft = 7 - elapsed.length;
    // The week score is daily check-ins, so monthly goals stay out of it.
    final scored = habitsState.daily;
    var hits = 0;
    for (final h in scored) {
      for (final d in elapsed) {
        if (h.isDoneOn(d)) hits++;
      }
    }
    final checks = scored.length * elapsed.length;
    final score = checks == 0 ? 0 : (100 * hits / checks).round();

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
                    Text(_title(), style: AppFonts.label()),
                    const SizedBox(height: 4),
                    Text(
                      rangeLabel(start, end),
                      style: AppFonts.display(
                        size: 30,
                        height: 1,
                        letterSpacing: -0.6,
                      ),
                    ),
                  ],
                ),
              ),
              CircleIconButton(
                icon: Icons.chevron_left_rounded,
                label: 'Previous week',
                onTap: () => setState(() => _offset--),
              ),
              const SizedBox(width: 8),
              CircleIconButton(
                icon: Icons.chevron_right_rounded,
                label: 'Next week',
                onTap: _offset >= 0 ? null : () => setState(() => _offset++),
              ),
            ],
          ),
          const SizedBox(height: 20),
          NeonCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Row(
              children: [
                Text(
                  '$score%',
                  style: AppFonts.display(
                    size: 40,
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
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _offset == 0 ? 'Week score so far' : 'Week score',
                        style: AppFonts.body(size: 15, weight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$hits of $checks check-ins hit'
                        '${daysLeft > 0 ? ' · $daysLeft ${daysLeft == 1 ? 'day' : 'days'} left' : ''}',
                        style: AppFonts.body(size: 13, color: Neon.muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (habits.isEmpty)
            Text(
              'Your habits show up here, one row per habit.',
              style: AppFonts.body(color: Neon.muted),
            ),
          for (final h in habits) ...[
            Builder(
              builder: (context) {
                final stats = settings.stats(h, today);
                final done = stats.doneInWeek(start);
                final String count;
                if (h.isMonthly) {
                  final m = end.isAfter(today) ? today : end;
                  count =
                      '${stats.doneInMonth(m)} of ${h.monthlyDays} in ${shortMonth(m.month)}';
                } else if (h.isWeekly) {
                  count = '$done of ${h.weeklyDays} · weekly goal';
                } else {
                  count = '$done of 7 days';
                }
                return NeonBox(
                  radius: 18,
                  padding: const EdgeInsets.all(14),
                  onTap: () => widget.onOpenInsights(h.id),
                  semanticLabel: '${h.name}, $count',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: h.color,
                              shape: BoxShape.circle,
                              boxShadow: neonGlow(h.color, blur: 8),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              h.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppFonts.body(
                                size: 15,
                                weight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            count,
                            style: AppFonts.body(size: 12, color: Neon.muted),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          for (var i = 0; i < 7; i++) ...[
                            if (i > 0) const SizedBox(width: 6),
                            Expanded(child: _cell(h, addDays(start, i), today)),
                          ],
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 6),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _legend(accent, 'Done'),
              _legend(accent.withValues(alpha: 0.28), 'Partial'),
              _legend(Neon.surface2, 'Missed', border: Neon.line2),
              _legend(Colors.transparent, 'Upcoming', border: Neon.line3),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cell(Habit h, DateTime d, DateTime today) {
    final future = d.isAfter(today);
    final isToday = sameDay(d, today);
    final p = future ? 0.0 : h.progressOn(d);
    final c = h.color;
    final bg = future
        ? Colors.transparent
        : p >= 1
        ? c
        : p > 0
        ? c.withValues(alpha: 0.28)
        : Neon.surface2;
    final fg = p >= 1 ? Neon.bg : (p > 0 ? Neon.text : Neon.muted);
    final border = isToday
        ? Neon.text
        : future
        ? Neon.line3
        : (p == 0 ? Neon.line2 : Colors.transparent);
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: border, width: isToday ? 1.5 : 1),
        ),
        alignment: Alignment.center,
        child: Text(
          weekdayNames[d.weekday - 1][0],
          style: AppFonts.body(size: 11, weight: FontWeight.w600, color: fg),
        ),
      ),
    );
  }

  Widget _legend(Color c, String label, {Color? border}) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: c,
          borderRadius: BorderRadius.circular(4),
          border: border == null ? null : Border.all(color: border),
        ),
      ),
      const SizedBox(width: 6),
      Text(label, style: AppFonts.body(size: 12, color: Neon.muted)),
    ],
  );
}
