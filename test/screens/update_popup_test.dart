import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:neon_habit_tracker/state/app_clock.dart';
import 'package:neon_habit_tracker/state/update_cubit.dart';
import 'package:neon_habit_tracker/updates/app_updater.dart';

import '../helpers.dart';

UpdateCubit updatesOf(WidgetTester tester) =>
    tester.element(find.byType(Scaffold).first).read<UpdateCubit>();

Future<void> openSettingsVersion(WidgetTester tester) async {
  await openTab(tester, 'Settings');
  await scrollTo(tester, find.text('Version'));
}

void main() {
  testWidgets('no popup when the app is up to date', (tester) async {
    await pumpApp(tester);
    expect(find.text('New version available'), findsNothing);
  });

  testWidgets('shows the popup when a new version is out', (tester) async {
    final updater = FakeAppUpdater(available: const AvailableUpdate(id: '3'));
    await pumpApp(tester, updater: updater);
    expect(find.text('New version available'), findsOneWidget);
    expect(find.textContaining('A new version of Neon'), findsOneWidget);
    expect(find.text('Later'), findsOneWidget);
  });

  testWidgets('names the version when the store gives one', (tester) async {
    final updater = FakeAppUpdater(
      available: const AvailableUpdate(id: '1.1.0', version: '1.1.0'),
    );
    await pumpApp(tester, updater: updater);
    expect(find.textContaining('Neon 1.1.0 is out'), findsOneWidget);
  });

  testWidgets('Later closes it and it stays away', (tester) async {
    final updater = FakeAppUpdater(available: const AvailableUpdate(id: '3'));
    final repo = await pumpApp(tester, updater: updater);
    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(find.text('New version available'), findsNothing);
    expect(repo.loadUpdateSnooze()?.id, '3');

    // Reopening the app the same day doesn't ask again.
    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester, repository: await reopenRepo(), updater: updater);
    expect(find.text('New version available'), findsNothing);
  });

  testWidgets('tapping outside counts as Later', (tester) async {
    final updater = FakeAppUpdater(available: const AvailableUpdate(id: '3'));
    final repo = await pumpApp(tester, updater: updater);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('New version available'), findsNothing);
    expect(repo.loadUpdateSnooze()?.id, '3');
  });

  testWidgets('Update downloads, then Restart installs', (tester) async {
    final updater = FakeAppUpdater(available: const AvailableUpdate(id: '3'));
    await pumpApp(tester, updater: updater);
    await tapLabel(tester, 'Update');
    expect(updater.calls, contains('start 3'));
    expect(find.text('Update ready'), findsOneWidget);
    await tapLabel(tester, 'Restart now');
    expect(updater.calls.last, 'install');
    expect(find.text('Update ready'), findsNothing);
  });

  testWidgets('a critical update cannot be put off', (tester) async {
    final updater = FakeAppUpdater(
      available: const AvailableUpdate(id: '3', critical: true),
      outcome: UpdateOutcome.declined,
    );
    await pumpApp(tester, updater: updater);
    expect(find.text('Update needed'), findsOneWidget);
    expect(find.text('Later'), findsNothing);

    // Neither tapping outside nor Back closes it.
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('Update needed'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Update needed'), findsOneWidget);

    // Backing out of Play's own screen brings the popup back.
    await tapLabel(tester, 'Update');
    expect(find.text('Update needed'), findsOneWidget);
  });

  testWidgets('a failed download says so', (tester) async {
    final updater = FakeAppUpdater(
      available: const AvailableUpdate(id: '3'),
      outcome: UpdateOutcome.failed,
    );
    await pumpApp(tester, updater: updater);
    await tapLabel(tester, 'Update');
    expect(find.textContaining('didn\'t finish'), findsOneWidget);
  });

  testWidgets('checks again when the app comes back later', (tester) async {
    var now = DateTime(2026, 11, 28, 9);
    final updater = FakeAppUpdater();
    await pumpApp(tester, updater: updater, clock: AppClock(() => now));
    expect(updater.checks, 1);
    updater.available = const AvailableUpdate(id: '3');
    now = now.add(const Duration(hours: 7));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(updater.checks, 2);
    expect(find.text('New version available'), findsOneWidget);
  });

  group('Settings', () {
    testWidgets('shows the version and that it is up to date', (tester) async {
      await pumpApp(tester);
      await openSettingsVersion(tester);
      expect(find.text('1.0.0 (2)'), findsOneWidget);
      expect(find.text('You have the latest version'), findsOneWidget);
    });

    testWidgets('Check for updates finds a snoozed release', (tester) async {
      final updater = FakeAppUpdater(available: const AvailableUpdate(id: '3'));
      await pumpApp(tester, updater: updater);
      await tester.tap(find.text('Later'));
      await tester.pumpAndSettle();
      await openSettingsVersion(tester);
      expect(find.text('Update available. Tap to update.'), findsOneWidget);
      await tester.tap(find.text('Version'));
      await tester.pumpAndSettle();
      // Straight to the download, then the restart popup.
      expect(find.text('Update ready'), findsOneWidget);
      await tester.tap(find.text('Later'));
      await tester.pumpAndSettle();
      expect(find.text('Update downloaded. Tap to restart.'), findsOneWidget);
      await tester.tap(find.text('Version'));
      await tester.pumpAndSettle();
      expect(updater.calls.last, 'install');
    });

    testWidgets('tapping Version checks again', (tester) async {
      final updater = FakeAppUpdater();
      await pumpApp(tester, updater: updater);
      await openSettingsVersion(tester);
      updater.available = const AvailableUpdate(id: '9', version: '1.2.0');
      await tester.tap(find.text('Version'));
      await tester.pumpAndSettle();
      expect(updater.checks, 2);
      expect(find.text('New version available'), findsOneWidget);
      await tester.tap(find.text('Later'));
      await tester.pumpAndSettle();
      expect(find.text('Version 1.2.0 is out. Tap to update.'), findsOneWidget);
    });

    testWidgets('shows each step of the update', (tester) async {
      await pumpApp(tester);
      await openSettingsVersion(tester);
      final cubit = updatesOf(tester);
      Future<void> show(UpdateStatus s) async {
        cubit.emit(cubit.state.copyWith(status: s));
        await tester.pump();
        await tester.pump();
      }

      await show(UpdateStatus.idle);
      expect(find.text('Tap to check for updates'), findsOneWidget);
      await show(UpdateStatus.checking);
      expect(find.text('Checking for updates…'), findsOneWidget);
      await show(UpdateStatus.downloading);
      expect(find.text('Downloading the update…'), findsOneWidget);
      await show(UpdateStatus.failed);
      expect(
        find.text('The update didn\'t finish. Tap to retry.'),
        findsOneWidget,
      );
    });

    testWidgets('debug builds show no update row', (tester) async {
      await pumpApp(
        tester,
        updater: FakeAppUpdater(supported: false, version: null),
      );
      await openTab(tester, 'Settings');
      await scrollTo(tester, find.text('Erase all habits'));
      expect(find.text('ABOUT'), findsNothing);
    });

    testWidgets('shows only the version where updates are unsupported', (
      tester,
    ) async {
      await pumpApp(tester, updater: FakeAppUpdater(supported: false));
      await openSettingsVersion(tester);
      expect(find.text('1.0.0 (2)'), findsOneWidget);
      expect(find.text('Tap to check for updates'), findsNothing);
    });
  });
}
