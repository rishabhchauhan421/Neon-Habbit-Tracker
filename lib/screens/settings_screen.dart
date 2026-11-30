import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../backup/backup_schedule.dart';
import '../data/sample_habits.dart';
import '../state/app_clock.dart';
import '../state/backup_cubit.dart';
import '../state/habits_cubit.dart';
import '../state/reminders_cubit.dart';
import '../state/settings_cubit.dart';
import '../state/update_cubit.dart';
import '../theme.dart';
import '../widgets/neon.dart';
import 'habit_actions.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, this.showSampleHabits = false});

  /// Offers "Load sample habits". Off by default and in
  /// release builds, so release builds never
  /// show demo data.
  final bool showSampleHabits;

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
              _RemindersRow(
                on: settings.reminders,
                onChanged: (on) {
                  settingsCubit.setReminders(on);
                  if (on) context.read<RemindersCubit>().reminderTurnedOn();
                },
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
          const _BackupGroup(),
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
              if (showSampleHabits)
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
          const _AboutGroup(),
        ],
      ),
    );
  }
}

/// Opt-in cloud backup: connect, schedule, back up now, restore.
class _BackupGroup extends StatelessWidget {
  const _BackupGroup();

  @override
  Widget build(BuildContext context) {
    final b = context.watch<BackupCubit>().state;
    final cubit = context.read<BackupCubit>();
    final now = context.read<AppClock>().now;
    if (!b.supported) {
      return const _Group(
        label: 'BACKUP',
        children: [
          _Row(
            title: 'Cloud backup',
            subtitle: 'Available in the Android and iPhone apps',
          ),
        ],
      );
    }
    final last = b.lastBackupAt;
    return _Group(
      label: 'BACKUP',
      children: [
        _Row(
          title: b.providerName,
          subtitle: b.connected
              ? (b.account == b.providerName ? 'Connected' : b.account)
              : 'Off. Your habits stay on this phone.',
          value: b.activity == BackupActivity.connecting
              ? 'Connecting…'
              : (b.connected ? 'Disconnect' : 'Connect'),
          onTap: b.busy
              ? null
              : () async {
                  if (!b.connected) {
                    await cubit.connect();
                    return;
                  }
                  final ok = await confirm(
                    context,
                    title: 'Disconnect ${b.providerName}?',
                    message:
                        'Automatic backups stop. Your last backup stays in '
                        '${b.providerName}, so you can restore it later.',
                    action: 'Disconnect',
                  );
                  if (ok) await cubit.disconnect();
                },
        ),
        _Row(
          title: 'Automatic backup',
          subtitle: b.frequency == BackupFrequency.off
              ? 'Only when you tap Back up now'
              : 'When you open the app, if the last backup is older than a '
                    '${b.frequency == BackupFrequency.daily ? 'day' : 'week'}',
          value: b.frequency.label,
          onTap: b.busy ? null : () => _pickFrequency(context, b.frequency),
        ),
        _Row(
          title: 'Back up now',
          subtitle: b.activity == BackupActivity.backingUp
              ? 'Backing up…'
              : b.lastError ??
                    (last == null
                        ? 'No backup yet'
                        : 'Last backup: ${backupTimeLabel(last, now)}'),
          trailing: b.activity == BackupActivity.backingUp
              ? const _Spinner()
              : const Icon(Icons.cloud_upload_outlined, color: Neon.muted),
          onTap: b.busy ? null : cubit.backUpNow,
        ),
        _Row(
          title: 'Restore from backup',
          subtitle: 'Replaces the habits on this phone',
          trailing:
              b.activity == BackupActivity.checking ||
                  b.activity == BackupActivity.restoring
              ? const _Spinner()
              : const Icon(Icons.cloud_download_outlined, color: Neon.muted),
          onTap: b.busy ? null : () => _restore(context),
        ),
      ],
    );
  }

  Future<void> _pickFrequency(
    BuildContext context,
    BackupFrequency current,
  ) async {
    final cubit = context.read<BackupCubit>();
    final picked = await showModalBottomSheet<BackupFrequency>(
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
                child: Text(
                  'Automatic backup',
                  style: AppFonts.display(size: 20),
                ),
              ),
              for (final f in BackupFrequency.values)
                ListTile(
                  title: Text(f.label, style: AppFonts.body(size: 15)),
                  trailing: f == current
                      ? Icon(
                          Icons.check_rounded,
                          color: Theme.of(context).colorScheme.primary,
                        )
                      : null,
                  onTap: () => Navigator.pop(context, f),
                ),
            ],
          ),
        ),
      ),
    );
    if (picked != null) await cubit.setFrequency(picked);
  }

  Future<void> _restore(BuildContext context) async {
    final cubit = context.read<BackupCubit>();
    final now = context.read<AppClock>().now;
    final remote = await cubit.findBackup();
    if (remote == null || !context.mounted) return;
    final ok = await confirm(
      context,
      title: 'Restore backup?',
      message:
          'The backup from ${backupTimeLabel(remote.modifiedAt, now)} '
          'replaces every habit and setting on this phone.',
      action: 'Restore',
    );
    if (ok) await cubit.restore();
  }
}

class _Spinner extends StatelessWidget {
  const _Spinner();

  @override
  Widget build(BuildContext context) => const SizedBox(
    width: 20,
    height: 20,
    child: CircularProgressIndicator(strokeWidth: 2),
  );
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

/// The installed version and, in store builds, update status: tap to
/// check, update, or restart into a downloaded update.
class _AboutGroup extends StatelessWidget {
  const _AboutGroup();

  @override
  Widget build(BuildContext context) {
    final u = context.watch<UpdateCubit>().state;
    final cubit = context.read<UpdateCubit>();
    if (!u.supported && u.currentVersion == null) return const SizedBox();
    final (String? subtitle, VoidCallback? onTap) = switch (u.status) {
      _ when !u.supported => (null, null),
      UpdateStatus.idle => (
        'Tap to check for updates',
        () {
          cubit.check(manual: true);
        },
      ),
      UpdateStatus.checking => ('Checking for updates…', null),
      UpdateStatus.upToDate => (
        'You have the latest version',
        () {
          cubit.check(manual: true);
        },
      ),
      UpdateStatus.available => (
        u.update?.version == null
            ? 'Update available. Tap to update.'
            : 'Version ${u.update!.version} is out. Tap to update.',
        cubit.update,
      ),
      UpdateStatus.downloading => ('Downloading the update…', null),
      UpdateStatus.ready => (
        'Update downloaded. Tap to restart.',
        cubit.restart,
      ),
      UpdateStatus.failed => (
        'The update didn\'t finish. Tap to retry.',
        () {
          cubit.check(manual: true);
        },
      ),
    };
    return _Group(
      label: 'ABOUT',
      children: [
        _Row(
          title: 'Version',
          subtitle: subtitle,
          value: u.currentVersion,
          onTap: onTap,
          trailing:
              u.status == UpdateStatus.checking ||
                  u.status == UpdateStatus.downloading
              ? const Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: _Spinner(),
                )
              : null,
        ),
      ],
    );
  }
}

/// The Reminders switch, with what's stopping reminders when something is.
class _RemindersRow extends StatelessWidget {
  const _RemindersRow({required this.on, required this.onChanged});

  final bool on;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final r = context.watch<RemindersCubit>().state;
    final cubit = context.read<RemindersCubit>();
    final (String? subtitle, VoidCallback? fix) = switch (r) {
      _ when !r.supported => (null, null),
      _ when !on => ('Off for every habit', null),
      _ when r.blocked => (
        'Notifications are blocked. Tap to allow.',
        cubit.allowNotifications,
      ),
      _ when r.inexact => (
        'May arrive a few minutes late. Tap to ring on time.',
        cubit.allowExactAlarms,
      ),
      _ => ('Rings on this phone at each habit\'s time', null),
    };
    return _Row(
      title: 'Reminders',
      subtitle: subtitle,
      onTap: fix,
      trailing: NeonSwitch(label: 'Reminders', value: on, onChanged: onChanged),
    );
  }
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
