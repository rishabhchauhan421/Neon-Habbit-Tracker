import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/habit.dart';
import '../state/habits_cubit.dart';
import '../theme.dart';
import '../widgets/neon.dart';
import 'log_screen.dart';
import 'new_habit_flow.dart';
import 'timeline_screen.dart';

Future<void> openLog(BuildContext context, Habit h, DateTime day) =>
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LogScreen(habitId: h.id, day: day),
      ),
    );

Future<void> openTimeline(BuildContext context, Habit h) => Navigator.of(
  context,
).push(MaterialPageRoute<void>(builder: (_) => TimelineScreen(habitId: h.id)));

/// The options sheet for a habit: insights, timeline, log, edit, archive,
/// delete.
Future<void> showHabitOptions(
  BuildContext context,
  Habit h, {
  DateTime? day,
  VoidCallback? onInsights,
}) async {
  final cubit = context.read<HabitsCubit>();
  final l10n = context.l10n;
  final choice = await showModalBottomSheet<String>(
    context: context,
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Text(h.name, style: AppFonts.display(size: 20)),
            ),
            if (onInsights != null)
              _option(
                context,
                'insights',
                Icons.bar_chart_rounded,
                l10n.navInsights,
              ),
            _option(context, 'timeline', Icons.timeline_rounded, l10n.timeline),
            if (h.isMeasurable && day != null)
              _option(context, 'log', Icons.edit_note_rounded, l10n.logValue),
            _option(context, 'edit', Icons.tune_rounded, l10n.editHabit),
            _option(
              context,
              'archive',
              Icons.archive_outlined,
              h.archived ? l10n.restore : l10n.archive,
            ),
            _option(
              context,
              'delete',
              Icons.delete_outline_rounded,
              l10n.delete,
              color: const Color(0xFFFF6B6B),
            ),
          ],
        ),
      ),
    ),
  );
  if (!context.mounted || choice == null) return;
  switch (choice) {
    case 'insights':
      onInsights?.call();
    case 'timeline':
      await openTimeline(context, h);
    case 'log':
      await openLog(context, h, day!);
    case 'edit':
      await Navigator.of(
        context,
      ).push(MaterialPageRoute<void>(builder: (_) => NewHabitFlow(editing: h)));
    case 'archive':
      cubit.archive(h.id, archived: !h.archived);
    case 'delete':
      final ok = await confirm(
        context,
        title: l10n.deleteTitle(habit: h.name),
        message: l10n.deleteBody,
        action: l10n.delete,
      );
      if (ok) cubit.delete(h.id);
  }
}

Widget _option(
  BuildContext context,
  String value,
  IconData icon,
  String label, {
  Color color = Neon.text,
}) => ListTile(
  leading: Icon(icon, color: color),
  title: Text(label, style: AppFonts.body(size: 15, color: color)),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
  onTap: () => Navigator.pop(context, value),
);
