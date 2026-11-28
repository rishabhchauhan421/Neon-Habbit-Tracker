import 'package:material_ui/material_ui.dart';

import 'screens/home_shell.dart';
import 'state/habit_store.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await HabitStore.load();
  runApp(NeonHabitApp(store: store));
}

class NeonHabitApp extends StatelessWidget {
  const NeonHabitApp({super.key, required this.store});

  final HabitStore store;

  @override
  Widget build(BuildContext context) => StoreScope(
    store: store,
    child: ListenableBuilder(
      listenable: store,
      builder: (context, _) => MaterialApp(
        title: 'Neon Habit Tracker',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(store.accent),
        darkTheme: buildTheme(store.accent),
        themeMode: ThemeMode.dark,
        home: const HomeShell(),
      ),
    ),
  );
}
