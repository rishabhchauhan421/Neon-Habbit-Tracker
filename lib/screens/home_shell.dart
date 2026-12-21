import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme.dart';
import 'insights_screen.dart';
import 'new_habit_flow.dart';
import 'settings_screen.dart';
import 'today_screen.dart';
import 'week_screen.dart';

/// The four main tabs plus the glowing "add" button in the middle.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, this.showSampleHabits = false});

  /// Offers "Load sample habits" on Today and in Settings.
  final bool showSampleHabits;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tab = 0;
  String? _insightsHabitId;

  void _openInsights(String habitId) => setState(() {
    _insightsHabitId = habitId;
    _tab = 2;
  });

  void _addHabit() =>
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const NewHabitFlow()));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: [
          TodayScreen(
            onOpenInsights: _openInsights,
            onAddHabit: _addHabit,
            showSampleHabits: widget.showSampleHabits,
          ),
          WeekScreen(onOpenInsights: _openInsights),
          InsightsScreen(
            habitId: _insightsHabitId,
            onSelect: (id) => setState(() => _insightsHabitId = id),
          ),
          SettingsScreen(showSampleHabits: widget.showSampleHabits),
        ],
      ),
      bottomNavigationBar: _NeonNavBar(
        index: _tab,
        onSelect: (i) => setState(() => _tab = i),
        onAdd: _addHabit,
      ),
    );
  }
}

class _NeonNavBar extends StatelessWidget {
  const _NeonNavBar({
    required this.index,
    required this.onSelect,
    required this.onAdd,
  });

  final int index;
  final ValueChanged<int> onSelect;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accent = Theme.of(context).colorScheme.primary;
    final bottom = MediaQuery.paddingOf(context).bottom;
    Widget item(int i, IconData icon, String label) {
      final on = i == index;
      return Semantics(
        button: true,
        selected: on,
        label: label,
        excludeSemantics: true,
        child: InkResponse(
          onTap: () => onSelect(i),
          radius: 32,
          child: SizedBox(
            width: 64,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 22, color: on ? accent : Neon.muted),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: AppFonts.body(
                      size: 11,
                      weight: on ? FontWeight.w600 : FontWeight.w500,
                      color: on ? accent : Neon.muted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      height: 72 + bottom,
      padding: EdgeInsets.fromLTRB(12, 0, 12, bottom),
      decoration: const BoxDecoration(
        color: Neon.nav,
        border: Border(top: BorderSide(color: Neon.line)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          item(0, Icons.check_circle_outline_rounded, l10n.navToday),
          item(1, Icons.calendar_month_outlined, l10n.navWeek),
          Transform.translate(
            offset: const Offset(0, -18),
            child: Semantics(
              button: true,
              label: l10n.addHabit,
              excludeSemantics: true,
              child: Material(
                color: accent,
                shape: const CircleBorder(),
                elevation: 0,
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onAdd,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: neonGlow(accent, blur: 24, alpha: 0.5),
                    ),
                    child: const Icon(
                      Icons.add_rounded,
                      size: 30,
                      color: Neon.bg,
                    ),
                  ),
                ),
              ),
            ),
          ),
          item(2, Icons.bar_chart_rounded, l10n.navInsights),
          item(3, Icons.tune_rounded, l10n.navSettings),
        ],
      ),
    );
  }
}
