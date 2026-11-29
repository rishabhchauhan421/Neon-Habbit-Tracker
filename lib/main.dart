import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'data/habit_repository.dart';
import 'domain/app_settings.dart';
import 'screens/home_shell.dart';
import 'state/app_clock.dart';
import 'state/habits_cubit.dart';
import 'state/settings_cubit.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repository = await HabitRepository.open();
  runApp(NeonHabitApp(repository: repository));
}

class NeonHabitApp extends StatelessWidget {
  const NeonHabitApp({super.key, required this.repository, this.clock});

  final HabitRepository repository;

  /// Defaults to the real clock; tests pass a fixed one.
  final AppClock? clock;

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
      ],
      child: BlocSelector<SettingsCubit, AppSettings, Color>(
        selector: (s) => s.accent,
        builder: (context, accent) => MaterialApp(
          title: 'Neon Habit Tracker',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(accent),
          darkTheme: buildTheme(accent),
          themeMode: ThemeMode.dark,
          home: const HomeShell(),
        ),
      ),
    ),
  );
}
