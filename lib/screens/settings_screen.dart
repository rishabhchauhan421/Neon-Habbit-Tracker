import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../data/sample_habits.dart';
import '../state/app_clock.dart';
import '../state/habits_cubit.dart';
import '../state/settings_cubit.dart';
import '../theme.dart';
import '../widgets/neon.dart';
import 'habit_actions.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;
    final settingsCubit = context.read<SettingsCubit>();
    final habitsState = context.watch<HabitsCubit>().state;
    final habitsCubit = context.read<HabitsCubit>();
    final today = context.read<AppClock>().today;
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        children: [
          Text(
            'Settings',
            style: AppFonts.display(size: 30, letterSpacing: -0.6),
          ),
          const SizedBox(height: 24),
          _Group(
            label: 'LOOK',
            children: [
              const _Row(title: 'Theme', value: 'Neon dark'),
              _Row(
                title: 'Glow color',
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < Neon.accentCount; i++) ...[
                      if (i > 0) const SizedBox(width: 4),
                      _Swatch(
                        color: Neon.palette[i],
                        label: Neon.paletteNames[i],
                        selected: settings.accentIndex == i,
                        onTap: () => settingsCubit.setAccent(i),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          _Group(
            label: 'PREFERENCES',
            children: [
              _Row(
                title: 'Week starts on',
                value: settings.weekStartsMonday ? 'Monday' : 'Sunday',
                onTap: () => settingsCubit.setWeekStartsMonday(
                  !settings.weekStartsMonday,
                ),
              ),
              _Row(
                title: 'Reminders',
                trailing: NeonSwitch(
                  label: 'Reminders',
                  value: settings.reminders,
                  onChanged: settingsCubit.setReminders,
                ),
              ),
              _Row(
                title: 'Celebrations',
                subtitle: 'A cheer when every habit is done',
                trailing: NeonSwitch(
                  label: 'Celebrations',
                  value: settings.celebrations,
                  onChanged: settingsCubit.setCelebrations,
                ),
              ),
            ],
          ),
          _Group(
            label: 'YOUR DATA',
            children: [
              _Row(
                title: 'Archived habits',
                value: '${habitsState.archived.length}',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const _ArchivedScreen(),
                  ),
                ),
              ),
              _Row(
                title: 'Load sample habits',
                value: 'Add ${sampleHabits(today).length}',
                onTap: () => habitsCubit.loadSamples(today),
              ),
              _Row(
                title: 'Erase all habits',
                danger: true,
                onTap: () async {
                  final ok = await confirm(
                    context,
                    title: 'Erase all habits?',
                    message: 'Every habit and its history is deleted from this device.',
                    action: 'Erase',
                  );
                  if (ok) habitsCubit.clearAll();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.label, required this.children});

  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: AppFonts.label()),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: Neon.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Neon.line),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) const Divider(height: 1, color: Neon.line),
                children[i],
              ],
            ],
          ),
        ),
      ],
    ),
  );
}

class _Row extends StatelessWidget {
  const _Row({
    required this.title,
    this.subtitle,
    this.value,
    this.trailing,
    this.onTap,
    this.danger = false,
  });

  final String title;
  final String? subtitle;
  final String? value;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 60),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppFonts.body(
                        size: 15,
                        weight: FontWeight.w500,
                        color: danger ? const Color(0xFFFF6B6B) : Neon.text,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: AppFonts.body(size: 12, color: Neon.muted),
                      ),
                    ],
                  ],
                ),
              ),
              if (value != null)
                Text(value!, style: AppFonts.body(size: 14, color: Neon.muted)),
              if (value != null && onTap != null) ...[
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Neon.muted,
                  size: 20,
                ),
              ],
              ?trailing,
            ],
          ),
        ),
      ),
    ),
  );
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final Color color;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    label: label,
    excludeSemantics: true,
    child: InkResponse(
      onTap: onTap,
      radius: 22,
      child: SizedBox(
        width: 40,
        height: 44,
        child: Center(
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? Neon.text : Neon.surface,
                width: 2,
              ),
              boxShadow: selected ? neonGlow(color, alpha: 0.7) : null,
            ),
          ),
        ),
      ),
    ),
  );
}

class _ArchivedScreen extends StatelessWidget {
  const _ArchivedScreen();

  @override
  Widget build(BuildContext context) {
    final list = context.watch<HabitsCubit>().state.archived;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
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
                  child: Text(
                    'Archived habits',
                    style: AppFonts.display(size: 22),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (list.isEmpty)
              Text(
                'Nothing archived. Archive a habit from its options to pause it '
                'without losing its history.',
                style: AppFonts.body(color: Neon.muted, height: 1.45),
              ),
            for (final h in list) ...[
              NeonBox(
                height: 64,
                radius: 18,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                onTap: () => showHabitOptions(context, h),
                semanticLabel: '${h.name}, archived. Options',
                child: Row(
                  children: [
                    HabitIconTile(icon: h.icon, color: h.color),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        h.name,
                        style: AppFonts.body(size: 15, weight: FontWeight.w600),
                      ),
                    ),
                    const Icon(Icons.more_horiz_rounded, color: Neon.muted),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}
