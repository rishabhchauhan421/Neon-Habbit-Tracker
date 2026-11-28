import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../state/backup_cubit.dart';
import '../theme.dart';

/// Runs a scheduled backup when the app returns to the foreground, and shows
/// backup messages as snackbars.
class BackupScheduler extends StatefulWidget {
  const BackupScheduler({super.key, required this.child});

  final Widget child;

  @override
  State<BackupScheduler> createState() => _BackupSchedulerState();
}

class _BackupSchedulerState extends State<BackupScheduler> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => context.read<BackupCubit>().runIfDue(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocListener<BackupCubit, BackupState>(
    listenWhen: (a, b) => b.notice != null && a.notice != b.notice,
    listener: (context, state) {
      final n = state.notice!;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: Neon.surface2,
            content: Text(
              n.text,
              style: AppFonts.body(
                color: n.isError ? const Color(0xFFFF6B6B) : Neon.text,
              ),
            ),
          ),
        );
    },
    child: widget.child,
  );
}
