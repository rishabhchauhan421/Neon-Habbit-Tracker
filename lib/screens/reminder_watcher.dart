import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../state/reminders_cubit.dart';
import '../theme.dart';

/// Refreshes reminders when the app returns to the foreground, and asks
/// once whether Android may ring them at the exact minute.
class ReminderWatcher extends StatefulWidget {
  const ReminderWatcher({super.key, required this.child});

  final Widget child;

  @override
  State<ReminderWatcher> createState() => _ReminderWatcherState();
}

class _ReminderWatcherState extends State<ReminderWatcher> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => context.read<RemindersCubit>().refresh(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _offerExact(BuildContext context) async {
    final cubit = context.read<RemindersCubit>();
    final allow = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Neon.surface,
        title: Text('Ring on time?', style: AppFonts.display(size: 20)),
        content: Text(
          'To ring at the exact minute you picked, Android needs you to '
          'allow alarms and reminders for Neon. Without it, reminders can '
          'arrive a few minutes late.',
          style: AppFonts.body(size: 14, color: Neon.muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Not now'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Allow'),
          ),
        ],
      ),
    );
    if (allow ?? false) {
      await cubit.allowExactAlarms();
    } else {
      await cubit.dismissExactAlarmOffer();
    }
  }

  @override
  Widget build(BuildContext context) =>
      BlocListener<RemindersCubit, RemindersState>(
        listenWhen: (a, b) => b.offerExactAlarms && !a.offerExactAlarms,
        listener: (context, _) => _offerExact(context),
        child: widget.child,
      );
}
