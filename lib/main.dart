import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'backup/backup_services.dart';
import 'backup/cloud_backup_service.dart';
import 'data/habit_repository.dart';
import 'domain/app_settings.dart';
import 'l10n/l10n.dart';
import 'reminders/reminder_scheduler.dart';
import 'screens/backup_scheduler.dart';
import 'screens/home_shell.dart';
import 'screens/reminder_watcher.dart';
import 'screens/update_watcher.dart';
import 'state/app_clock.dart';
import 'state/backup_cubit.dart';
import 'state/habits_cubit.dart';
import 'state/reminders_cubit.dart';
import 'state/settings_cubit.dart';
import 'state/update_cubit.dart';
import 'theme.dart';
import 'updates/app_updater.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repository = await HabitRepository.open();
  runApp(NeonHabitApp(repository: repository));
}

class NeonHabitApp extends StatelessWidget {
  const NeonHabitApp({
    super.key,
    required this.repository,
    this.clock,
    this.backupService,
    this.reminderScheduler,
    this.appUpdater,
    this.showSampleHabits = kDebugMode,
  });

  final HabitRepository repository;

  /// Defaults to Google Drive on Android and iCloud on iPhone.
  final CloudBackupService? backupService;

  /// Schedules habit reminders on the device. Defaults to local
  /// notifications on Android and iPhone.
  final ReminderScheduler? reminderScheduler;

  /// Finds newer releases. Defaults to Google Play in-app updates on
  /// Android and the App Store on iPhone; never looks in debug builds.
  final AppUpdater? appUpdater;

  /// Defaults to the real clock; tests pass a fixed one.
  final AppClock? clock;

  /// Offers "Load sample habits". Debug builds only: release builds never
  /// show demo data.
  final bool showSampleHabits;

  @override
  Widget build(BuildContext context) => MultiRepositoryProvider(
    providers: [
      RepositoryProvider.value(value: repository),
      RepositoryProvider(create: (_) => clock ?? AppClock()),
    ],
    child: MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HabitsCubit(repository)),
        BlocProvider(create: (_) => SettingsCubit(repository)),
        BlocProvider(
          create: (context) => BackupCubit(
            service: backupService ?? platformBackupService(),
            repository: repository,
            habits: context.read<HabitsCubit>(),
            settings: context.read<SettingsCubit>(),
            clock: context.read<AppClock>(),
          )..start(),
        ),
        BlocProvider(
          lazy: false,
          create: (context) => RemindersCubit(
            scheduler: reminderScheduler ?? platformReminderScheduler(),
            repository: repository,
            habits: context.read<HabitsCubit>(),
            settings: context.read<SettingsCubit>(),
            clock: context.read<AppClock>(),
          )..start(),
        ),
        BlocProvider(
          lazy: false,
          create: (context) => UpdateCubit(
            updater: appUpdater ?? platformAppUpdater(),
            repository: repository,
            clock: context.read<AppClock>(),
          )..start(),
        ),
      ],
      child: BlocSelector<SettingsCubit, AppSettings, (Color, String?)>(
        selector: (s) => (s.accent, s.language),
        builder: (context, look) => MaterialApp(
          title: 'Neon Habit Tracker',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(look.$1),
          darkTheme: buildTheme(look.$1),
          themeMode: ThemeMode.dark,
          locale: look.$2 == null ? null : Locale(look.$2!),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (context, child) {
            AppFonts.useLanguage(Localizations.localeOf(context).languageCode);
            return child!;
          },
          home: UpdateWatcher(
            child: ReminderWatcher(
              child: BackupScheduler(
                child: HomeShell(showSampleHabits: showSampleHabits),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
