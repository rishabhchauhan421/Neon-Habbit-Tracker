import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../backup/backup_schedule.dart';
import '../data/sample_habits.dart';
import '../l10n/l10n.dart';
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
    final l10n = context.l10n;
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
            l10n.settings,
            style: AppFonts.display(size: 30, letterSpacing: -0.6),
          ),
          const SizedBox(height: 24),
          _Group(
            label: l10n.lookHeader,
            children: [
              _Row(title: l10n.theme, value: l10n.themeNeonDark),
              _Row(
                title: l10n.glowColor,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < Neon.accentCount; i++) ...[
                      if (i > 0) const SizedBox(width: 4),
                      _Swatch(
                        color: Neon.palette[i],
                        label: l10n.colorName(color: Neon.paletteNames[i]),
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
            label: l10n.preferencesHeader,
            children: [
              _Row(
                title: l10n.language,
                value: languageNames[settings.language] ?? l10n.languageSystem,
                onTap: () => _pickLanguage(context, settings.language),
              ),
              _Row(
                title: l10n.weekStartsOn,
                value: l10n.weekday(
                  settings.weekStartsMonday ? DateTime.monday : DateTime.sunday,
                ),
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
                title: l10n.celebrations,
                subtitle: l10n.celebrationsBody,
                trailing: NeonSwitch(
                  label: l10n.celebrations,
                  value: settings.celebrations,
                  onChanged: settingsCubit.setCelebrations,
                ),
              ),
            ],
          ),
          const _BackupGroup(),
          _Group(
            label: l10n.yourDataHeader,
            children: [
              _Row(
                title: l10n.archivedHabits,
                value: '${habitsState.archived.length}',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const _ArchivedScreen(),
                  ),
                ),
              ),
              if (showSampleHabits)
                _Row(
                  title: l10n.loadSamples,
                  value: l10n.addCount(count: sampleHabits(today).length),
                  onTap: () => habitsCubit.loadSamples(today),
                ),
              _Row(
                title: l10n.eraseAll,
                danger: true,
                onTap: () async {
                  final ok = await confirm(
                    context,
                    title: l10n.eraseAllTitle,
                    message: l10n.eraseAllBody,
                    action: l10n.erase,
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

/// Every language by its own name, and "Same as phone" on top.
Future<void> _pickLanguage(BuildContext context, String? current) async {
  final cubit = context.read<SettingsCubit>();
  final picked = await showModalBottomSheet<(String?,)>(
    context: context,
    isScrollControlled: true,
    builder: (context) => SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Text(
                context.l10n.language,
                style: AppFonts.display(size: 20),
              ),
            ),
            for (final MapEntry(key: code, value: name) in {
              null: context.l10n.languageSystem,
              ...languageNames,
            }.entries)
              ListTile(
                title: Text(name, style: AppFonts.body(size: 15)),
                selected: code == current,
                trailing: code == current
                    ? Icon(
                        Icons.check_rounded,
                        color: Theme.of(context).colorScheme.primary,
                      )
                    : null,
                onTap: () => Navigator.pop(context, (code,)),
              ),
          ],
        ),
      ),
    ),
  );
  if (picked != null) cubit.setLanguage(picked.$1);
}

/// Opt-in cloud backup: connect, schedule, back up now, restore.
class _BackupGroup extends StatelessWidget {
  const _BackupGroup();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final b = context.watch<BackupCubit>().state;
    final cubit = context.read<BackupCubit>();
    final now = context.read<AppClock>().now;
    if (!b.supported) {
      return _Group(
        label: l10n.backupHeader,
        children: [
          _Row(title: l10n.cloudBackup, subtitle: l10n.backupUnsupported),
        ],
      );
    }
    final last = b.lastBackupAt;
    return _Group(
      label: l10n.backupHeader,
      children: [
        _Row(
          title: b.providerName,
          subtitle: b.connected
              ? (b.account == b.providerName ? l10n.connected : b.account)
              : l10n.backupOff,
          value: b.activity == BackupActivity.connecting
              ? l10n.connecting
              : (b.connected ? l10n.disconnect : l10n.connect),
          onTap: b.busy
              ? null
              : () async {
                  if (!b.connected) {
                    await cubit.connect();
                    return;
                  }
                  final ok = await confirm(
                    context,
                    title: l10n.disconnectTitle(provider: b.providerName),
                    message: l10n.disconnectBody(provider: b.providerName),
                    action: l10n.disconnect,
                  );
                  if (ok) await cubit.disconnect();
                },
        ),
        _Row(
          title: l10n.autoBackup,
          subtitle: switch (b.frequency) {
            BackupFrequency.off => l10n.autoBackupOff,
            BackupFrequency.daily => l10n.autoBackupDaily,
            BackupFrequency.weekly => l10n.autoBackupWeekly,
          },
          value: _frequencyName(l10n, b.frequency),
          onTap: b.busy ? null : () => _pickFrequency(context, b.frequency),
        ),
        _Row(
          title: l10n.backUpNow,
          subtitle: b.activity == BackupActivity.backingUp
              ? l10n.backingUp
              : b.lastError ??
                    (last == null
                        ? l10n.noBackupYet
                        : l10n.lastBackup(when: l10n.backupTime(last, now))),
          trailing: b.activity == BackupActivity.backingUp
              ? const _Spinner()
              : const Icon(Icons.cloud_upload_outlined, color: Neon.muted),
          onTap: b.busy ? null : cubit.backUpNow,
        ),
        _Row(
          title: l10n.restoreFromBackup,
          subtitle: l10n.restoreFromBackupBody,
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
                  context.l10n.autoBackup,
                  style: AppFonts.display(size: 20),
                ),
              ),
              for (final f in BackupFrequency.values)
                ListTile(
                  title: Text(
                    _frequencyName(context.l10n, f),
                    style: AppFonts.body(size: 15),
                  ),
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
    final l10n = context.l10n;
    final ok = await confirm(
      context,
      title: l10n.restoreTitle,
      message: l10n.restoreBody(when: l10n.backupTime(remote.modifiedAt, now)),
      action: l10n.restore,
    );
    if (ok) await cubit.restore();
  }
}

String _frequencyName(AppLocalizations l10n, BackupFrequency f) => switch (f) {
  BackupFrequency.off => l10n.frequencyOff,
  BackupFrequency.daily => l10n.frequencyDaily,
  BackupFrequency.weekly => l10n.frequencyWeekly,
};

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
    final l10n = context.l10n;
    final u = context.watch<UpdateCubit>().state;
    final cubit = context.read<UpdateCubit>();
    if (!u.supported && u.currentVersion == null) return const SizedBox();
    final (String? subtitle, VoidCallback? onTap) = switch (u.status) {
      _ when !u.supported => (null, null),
      UpdateStatus.idle => (
        l10n.updateTapToCheck,
        () {
          cubit.check(manual: true);
        },
      ),
      UpdateStatus.checking => (l10n.updateChecking, null),
      UpdateStatus.upToDate => (
        l10n.updateLatest,
        () {
          cubit.check(manual: true);
        },
      ),
      UpdateStatus.available => (
        u.update?.version == null
            ? l10n.updateAvailable
            : l10n.updateVersionOut(version: u.update!.version!),
        cubit.update,
      ),
      UpdateStatus.downloading => (l10n.updateDownloading, null),
      UpdateStatus.ready => (l10n.updateDownloaded, cubit.restart),
      UpdateStatus.failed => (
        l10n.updateFailed,
        () {
          cubit.check(manual: true);
        },
      ),
    };
    return _Group(
      label: l10n.aboutHeader,
      children: [
        _Row(
          title: l10n.version,
          subtitle: subtitle,
          value: u.currentVersion,
          onTap: onTap,
          trailing:
              u.status == UpdateStatus.checking ||
                  u.status == UpdateStatus.downloading
              ? const Padding(
                  padding: EdgeInsetsDirectional.only(start: 12),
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
    final l10n = context.l10n;
    final r = context.watch<RemindersCubit>().state;
    final cubit = context.read<RemindersCubit>();
    final (String? subtitle, VoidCallback? fix) = switch (r) {
      _ when !r.supported => (null, null),
      _ when !on => (l10n.remindersOff, null),
      _ when r.blocked => (l10n.remindersBlocked, cubit.allowNotifications),
      _ when r.inexact => (l10n.remindersInexact, cubit.allowExactAlarms),
      _ => (l10n.remindersOn, null),
    };
    return _Row(
      title: l10n.reminders,
      subtitle: subtitle,
      onTap: fix,
      trailing: NeonSwitch(
        label: l10n.reminders,
        value: on,
        onChanged: onChanged,
      ),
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
              if (value != null || trailing != null) const SizedBox(width: 12),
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
    final l10n = context.l10n;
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
                  label: l10n.back,
                  onTap: () => Navigator.pop(context),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.archivedHabits,
                    style: AppFonts.display(size: 22),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (list.isEmpty)
              Text(
                l10n.archivedEmpty,
                style: AppFonts.body(color: Neon.muted, height: 1.45),
              ),
            for (final h in list) ...[
              NeonBox(
                height: 64,
                radius: 18,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                onTap: () => showHabitOptions(context, h),
                semanticLabel: l10n.archivedLabel(habit: h.name),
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
