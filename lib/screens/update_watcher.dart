import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../state/update_cubit.dart';
import '../theme.dart';
import '../updates/app_updater.dart';
import '../widgets/neon.dart';

/// Shows the "new version" popup when an update turns up, the "restart to
/// finish" popup once it has downloaded, and checks again whenever the app
/// comes back to the foreground.
class UpdateWatcher extends StatefulWidget {
  const UpdateWatcher({super.key, required this.child});

  final Widget child;

  @override
  State<UpdateWatcher> createState() => _UpdateWatcherState();
}

class _UpdateWatcherState extends State<UpdateWatcher> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => context.read<UpdateCubit>().resumed(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _show(BuildContext context, UpdateState state) async {
    final cubit = context.read<UpdateCubit>();
    final update = state.update;
    if (update == null) return;
    final restart = state.prompt == UpdatePrompt.restart;
    final go = await showDialog<bool>(
      context: context,
      barrierDismissible: !update.critical,
      builder: (_) => UpdateDialog(update: update, restart: restart),
    );
    if (go ?? false) {
      await cubit.update();
    } else {
      await cubit.later();
    }
  }

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<UpdateCubit, UpdateState>(
        listenWhen: (a, b) =>
            b.prompt != UpdatePrompt.none && a.prompt != b.prompt,
        listener: _show,
      ),
      BlocListener<UpdateCubit, UpdateState>(
        listenWhen: (a, b) =>
            a.status == UpdateStatus.downloading &&
            b.status == UpdateStatus.failed,
        listener: (context, _) => ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.updateFailedSnack))),
      ),
    ],
    child: widget.child,
  );
}

/// The neon popup: a glowing icon, what's new, "Update" and "Later".
/// A critical update has no "Later" and can't be dismissed.
class UpdateDialog extends StatelessWidget {
  const UpdateDialog({super.key, required this.update, this.restart = false});

  final AvailableUpdate update;

  /// Downloaded already: offer to restart into it.
  final bool restart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accent = Theme.of(context).colorScheme.primary;
    final version = update.version;
    final (title, message, action) = switch (this) {
      _ when restart => (
        l10n.updateReadyTitle,
        l10n.updateReadyBody,
        l10n.restartNow,
      ),
      _ when update.critical => (
        l10n.updateNeededTitle,
        l10n.updateNeededBody,
        l10n.update,
      ),
      _ => (
        l10n.newVersionTitle,
        version == null
            ? l10n.newVersionBody
            : l10n.newVersionNamedBody(version: version),
        l10n.update,
      ),
    };
    return PopScope(
      canPop: !update.critical,
      child: Dialog(
        backgroundColor: Neon.surface,
        insetPadding: const EdgeInsets.symmetric(horizontal: 28),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: accent.withValues(alpha: 0.5)),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accent.withValues(alpha: 0.12),
                    border: Border.all(color: accent, width: 1.5),
                    boxShadow: neonGlow(accent, blur: 24, alpha: 0.45),
                  ),
                  child: Icon(
                    restart
                        ? Icons.restart_alt_rounded
                        : Icons.system_update_rounded,
                    color: accent,
                    size: 30,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppFonts.display(size: 22, letterSpacing: -0.3),
              ),
              const SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppFonts.body(size: 14, color: Neon.muted, height: 1.4),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: action,
                onPressed: () => Navigator.of(context).pop(true),
              ),
              if (!update.critical) ...[
                const SizedBox(height: 4),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(
                    l10n.later,
                    style: AppFonts.body(
                      size: 15,
                      weight: FontWeight.w500,
                      color: Neon.muted,
                    ),
                  ),
                ),
              ] else
                const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
