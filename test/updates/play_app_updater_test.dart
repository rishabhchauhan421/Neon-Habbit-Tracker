import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:neon_habit_tracker/updates/app_updater.dart';
import 'package:neon_habit_tracker/updates/play_app_updater.dart';

AppUpdateInfo info({
  UpdateAvailability availability = UpdateAvailability.updateAvailable,
  bool immediate = true,
  bool flexible = true,
  int? code = 3,
  InstallStatus status = InstallStatus.unknown,
  int priority = 0,
}) => AppUpdateInfo(
  updateAvailability: availability,
  immediateUpdateAllowed: immediate,
  immediateAllowedPreconditions: null,
  flexibleUpdateAllowed: flexible,
  flexibleAllowedPreconditions: null,
  availableVersionCode: code,
  installStatus: status,
  packageName: 'com.rishabhchauhan.neon',
  clientVersionStalenessDays: 2,
  updatePriority: priority,
);

void main() {
  late List<String> calls;
  late AppUpdateInfo next;
  Object? checkError;
  late AppUpdateResult result;
  Object? startError;
  Object? completeError;

  PlayAppUpdater make() => PlayAppUpdater(
    checkForUpdate: () async {
      calls.add('check');
      if (checkError case final e?) throw e;
      return next;
    },
    startFlexibleUpdate: () async {
      calls.add('flexible');
      if (startError case final e?) throw e;
      return result;
    },
    performImmediateUpdate: () async {
      calls.add('immediate');
      if (startError case final e?) throw e;
      return result;
    },
    completeFlexibleUpdate: () async {
      calls.add('complete');
      if (completeError case final e?) throw e;
    },
    version: () async => '1.0.0 (2)',
  );

  setUp(() {
    calls = [];
    next = info();
    checkError = null;
    result = AppUpdateResult.success;
    startError = null;
    completeError = null;
  });

  test('is supported and reports the installed version', () async {
    final u = make();
    expect(u.supported, isTrue);
    expect(await u.currentVersion(), '1.0.0 (2)');
  });

  group('check', () {
    test('offers an available release by its version code', () async {
      expect(await make().check(), const AvailableUpdate(id: '3'));
    });

    test('finds nothing when Play has no update', () async {
      next = info(availability: UpdateAvailability.updateNotAvailable);
      expect(await make().check(), isNull);
      next = info(availability: UpdateAvailability.unknown);
      expect(await make().check(), isNull);
    });

    test('an update already in progress is still offered', () async {
      next = info(
        availability: UpdateAvailability.developerTriggeredUpdateInProgress,
      );
      expect(await make().check(), const AvailableUpdate(id: '3'));
    });

    test('finds nothing when Play allows neither kind of update', () async {
      next = info(immediate: false, flexible: false);
      expect(await make().check(), isNull);
    });

    test('a downloaded update is ready to install', () async {
      next = info(
        availability: UpdateAvailability.updateNotAvailable,
        status: InstallStatus.downloaded,
      );
      expect(
        await make().check(),
        const AvailableUpdate(id: '3', downloaded: true),
      );
    });

    test('priority 4 and up is critical when immediate is allowed', () async {
      next = info(priority: 4);
      expect((await make().check())!.critical, isTrue);
      next = info(priority: 5);
      expect((await make().check())!.critical, isTrue);
      next = info(priority: 3);
      expect((await make().check())!.critical, isFalse);
      next = info(priority: 5, immediate: false);
      expect((await make().check())!.critical, isFalse);
    });

    test('a missing version code still gives an id', () async {
      next = info(code: null);
      expect((await make().check())!.id, 'latest');
    });

    test('a copy not installed from Play finds nothing', () async {
      checkError = PlatformException(code: 'TASK_FAILURE');
      expect(await make().check(), isNull);
    });
  });

  group('start', () {
    test('downloads ordinary releases in the background', () async {
      final u = make();
      final found = (await u.check())!;
      expect(await u.start(found), UpdateOutcome.downloaded);
      expect(calls, ['check', 'flexible']);
    });

    test('runs the full-screen update for critical releases', () async {
      next = info(priority: 5);
      final u = make();
      final found = (await u.check())!;
      expect(await u.start(found), UpdateOutcome.started);
      expect(calls, ['check', 'immediate']);
    });

    test(
      'uses the full-screen update when it is the only one allowed',
      () async {
        next = info(flexible: false);
        final u = make();
        final found = (await u.check())!;
        expect(await u.start(found), UpdateOutcome.started);
        expect(calls.last, 'immediate');
      },
    );

    test('restarts into a downloaded update', () async {
      final u = make();
      expect(
        await u.start(const AvailableUpdate(id: '3', downloaded: true)),
        UpdateOutcome.started,
      );
      expect(calls, ['complete']);
    });

    test('reports when the user says no', () async {
      result = AppUpdateResult.userDeniedUpdate;
      expect(
        await make().start(const AvailableUpdate(id: '3')),
        UpdateOutcome.declined,
      );
    });

    test('reports when Play fails', () async {
      result = AppUpdateResult.inAppUpdateFailed;
      expect(
        await make().start(const AvailableUpdate(id: '3')),
        UpdateOutcome.failed,
      );
      startError = PlatformException(code: 'REQUIRE_CHECK_FOR_UPDATE');
      expect(
        await make().start(const AvailableUpdate(id: '3')),
        UpdateOutcome.failed,
      );
    });
  });

  test('install survives Play refusing', () async {
    completeError = PlatformException(code: 'REQUIRE_CHECK_FOR_UPDATE');
    await make().install();
    expect(calls, ['complete']);
  });
}
