import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/data/habit_repository.dart';
import 'package:neon_habit_tracker/state/app_clock.dart';
import 'package:neon_habit_tracker/state/update_cubit.dart';
import 'package:neon_habit_tracker/updates/app_updater.dart';

import '../helpers.dart';

const release = AvailableUpdate(id: '3');
const critical = AvailableUpdate(id: '3', critical: true);

void main() {
  late HabitRepository repo;
  late FakeAppUpdater updater;
  late DateTime now;

  UpdateCubit make() => UpdateCubit(
    updater: updater,
    repository: repo,
    clock: AppClock(() => now),
  );

  setUp(() async {
    repo = await makeRepo();
    updater = FakeAppUpdater(available: release);
    now = DateTime(2026, 11, 30, 9);
  });

  test('starts with the installed version and asks about an update', () async {
    final c = make();
    expect(c.state.supported, isTrue);
    await c.start();
    expect(c.state.currentVersion, '1.0.0 (2)');
    expect(c.state.status, UpdateStatus.available);
    expect(c.state.update, release);
    expect(c.state.prompt, UpdatePrompt.available);
  });

  test('up to date: no popup', () async {
    updater.available = null;
    final c = make();
    await c.start();
    expect(c.state.status, UpdateStatus.upToDate);
    expect(c.state.prompt, UpdatePrompt.none);
  });

  test('an unknown version leaves the version empty', () async {
    updater.version = null;
    final c = make();
    await c.start();
    expect(c.state.currentVersion, isNull);
  });

  test('never checks where updates are not supported', () async {
    updater = FakeAppUpdater(available: release, supported: false);
    final c = make();
    await c.start();
    await c.check(manual: true);
    expect(updater.checks, 0);
    expect(c.state.status, UpdateStatus.idle);
  });

  group('Later', () {
    test('hides the popup and snoozes this release for 3 days', () async {
      final c = make();
      await c.start();
      await c.later();
      expect(c.state.prompt, UpdatePrompt.none);
      expect(repo.loadUpdateSnooze()?.id, '3');

      // Reopened a day later: no popup, but Settings still shows it.
      now = now.add(const Duration(days: 1));
      final again = make();
      await again.start();
      expect(again.state.status, UpdateStatus.available);
      expect(again.state.prompt, UpdatePrompt.none);

      // After 3 days it asks again.
      now = now.add(const Duration(days: 2));
      final later = make();
      await later.start();
      expect(later.state.prompt, UpdatePrompt.available);
    });

    test('a newer release asks right away', () async {
      final c = make();
      await c.start();
      await c.later();
      updater.available = const AvailableUpdate(id: '4');
      final next = make();
      await next.start();
      expect(next.state.prompt, UpdatePrompt.available);
    });

    test('a critical release ignores the snooze', () async {
      await repo.saveUpdateSnooze('3', now);
      updater.available = critical;
      final c = make();
      await c.start();
      expect(c.state.prompt, UpdatePrompt.available);
    });

    test('checking from Settings ignores the snooze', () async {
      await repo.saveUpdateSnooze('3', now);
      final c = make();
      await c.start();
      expect(c.state.prompt, UpdatePrompt.none);
      final seen = <UpdateStatus>[];
      final sub = c.stream.listen((s) => seen.add(s.status));
      await c.check(manual: true);
      await sub.cancel();
      expect(seen.first, UpdateStatus.checking);
      expect(c.state.prompt, UpdatePrompt.available);
    });

    test('on the restart popup does not snooze', () async {
      updater.available = const AvailableUpdate(id: '3', downloaded: true);
      final c = make();
      await c.start();
      expect(c.state.prompt, UpdatePrompt.restart);
      await c.later();
      expect(c.state.prompt, UpdatePrompt.none);
      expect(c.state.status, UpdateStatus.ready);
      expect(repo.loadUpdateSnooze(), isNull);
    });
  });

  group('Update', () {
    test('downloads, then offers to restart', () async {
      final c = make();
      await c.start();
      final seen = <UpdateStatus>[];
      final sub = c.stream.listen((s) => seen.add(s.status));
      await c.update();
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();
      expect(seen, [UpdateStatus.downloading, UpdateStatus.ready]);
      expect(c.state.prompt, UpdatePrompt.restart);
      expect(c.state.update!.downloaded, isTrue);
      expect(updater.calls, ['check', 'start 3']);
    });

    test('Restart installs the download', () async {
      final c = make();
      await c.start();
      await c.update();
      await c.update(); // the restart popup's button
      expect(updater.calls.last, 'install');
      expect(c.state.prompt, UpdatePrompt.none);
    });

    test('a download found on launch restarts straight away', () async {
      updater.available = const AvailableUpdate(id: '3', downloaded: true);
      final c = make();
      await c.start();
      await c.update();
      expect(updater.calls, ['check', 'install']);
    });

    test('store handoff leaves the update listed', () async {
      updater.outcome = UpdateOutcome.started;
      final c = make();
      await c.start();
      await c.update();
      expect(c.state.status, UpdateStatus.available);
      expect(c.state.prompt, UpdatePrompt.none);
    });

    test('saying no on Play\'s screen snoozes', () async {
      updater.outcome = UpdateOutcome.declined;
      final c = make();
      await c.start();
      await c.update();
      expect(c.state.status, UpdateStatus.available);
      expect(c.state.prompt, UpdatePrompt.none);
      expect(repo.loadUpdateSnooze()?.id, '3');
    });

    test('saying no to a critical update asks again', () async {
      updater
        ..available = critical
        ..outcome = UpdateOutcome.declined;
      final c = make();
      await c.start();
      final seen = <UpdatePrompt>[];
      final sub = c.stream.listen((s) => seen.add(s.prompt));
      await c.update();
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();
      expect(seen, [UpdatePrompt.none, UpdatePrompt.available]);
      expect(repo.loadUpdateSnooze(), isNull);
    });

    test('a critical update does not show as downloading', () async {
      updater
        ..available = critical
        ..outcome = UpdateOutcome.started;
      final c = make();
      await c.start();
      final seen = <UpdateStatus>[];
      final sub = c.stream.listen((s) => seen.add(s.status));
      await c.update();
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();
      expect(seen, isNot(contains(UpdateStatus.downloading)));
    });

    test('a failure is reported', () async {
      updater.outcome = UpdateOutcome.failed;
      final c = make();
      await c.start();
      await c.update();
      expect(c.state.status, UpdateStatus.failed);
    });

    test('does nothing without an update', () async {
      updater.available = null;
      final c = make();
      await c.start();
      await c.update();
      expect(updater.calls, ['check']);
    });
  });

  group('resume', () {
    test('checks again after 6 hours, not before', () async {
      final c = make();
      await c.start();
      now = now.add(const Duration(hours: 5));
      await c.resumed();
      expect(updater.checks, 1);
      now = now.add(const Duration(hours: 1));
      await c.resumed();
      expect(updater.checks, 2);
    });

    test('checks when nothing was checked yet', () async {
      final c = make();
      await c.resumed();
      expect(updater.checks, 1);
    });

    test('does not check while downloading', () async {
      final c = make();
      await c.start();
      c.emit(c.state.copyWith(status: UpdateStatus.downloading));
      now = now.add(const Duration(days: 1));
      await c.resumed();
      expect(updater.checks, 1);
    });
  });

  test('stops quietly when closed mid-check', () async {
    final c = make();
    final pending = c.start();
    await c.close();
    await pending;
  });

  test('state copies keep and clear the update', () {
    const s = UpdateState(supported: true, update: release);
    expect(s.copyWith().update, release);
    expect(s.copyWith(update: () => null).update, isNull);
  });
}
