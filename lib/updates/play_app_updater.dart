import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter/services.dart' show PlatformException;
import 'package:in_app_update/in_app_update.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'app_updater.dart';

/// Reads the installed version as "1.0.0 (2)".
Future<String?> packageVersion() async {
  try {
    final info = await PackageInfo.fromPlatform();
    return info.buildNumber.isEmpty
        ? info.version
        : '${info.version} (${info.buildNumber})';
  } on Object catch (e) {
    debugPrint('Could not read the app version: $e');
    return null;
  }
}

/// Google Play's own update flow. Only works for copies installed from
/// Google Play (including internal testing and internal app sharing).
///
/// Ordinary releases download in the background while the app stays
/// usable, then a restart installs them. A release given in-app update
/// priority 4 or 5 through the Play Developer API is critical: Play shows
/// its full-screen update instead.
class PlayAppUpdater implements AppUpdater {
  PlayAppUpdater({
    Future<AppUpdateInfo> Function()? checkForUpdate,
    Future<AppUpdateResult> Function()? startFlexibleUpdate,
    Future<AppUpdateResult> Function()? performImmediateUpdate,
    Future<void> Function()? completeFlexibleUpdate,
    Future<String?> Function()? version,
  }) : _check = checkForUpdate ?? InAppUpdate.checkForUpdate,
       _flexible = startFlexibleUpdate ?? InAppUpdate.startFlexibleUpdate,
       _immediate =
           performImmediateUpdate ?? InAppUpdate.performImmediateUpdate,
       _complete = completeFlexibleUpdate ?? InAppUpdate.completeFlexibleUpdate,
       _version = version ?? packageVersion;

  /// Update priority (0 to 5, set per release through the Play Developer
  /// API) from which a release is critical.
  static const criticalPriority = 4;

  final Future<AppUpdateInfo> Function() _check;
  final Future<AppUpdateResult> Function() _flexible;
  final Future<AppUpdateResult> Function() _immediate;
  final Future<void> Function() _complete;
  final Future<String?> Function() _version;

  AppUpdateInfo? _last;

  @override
  bool get supported => true;

  @override
  Future<String?> currentVersion() => _version();

  @override
  Future<AvailableUpdate?> check() async {
    final AppUpdateInfo info;
    try {
      info = await _check();
    } on PlatformException catch (e) {
      // Not installed from Google Play, no Play Store, or offline.
      debugPrint('Play update check failed: ${e.code} ${e.message}');
      return null;
    }
    _last = info;
    final id = '${info.availableVersionCode ?? 'latest'}';
    if (info.installStatus == InstallStatus.downloaded) {
      return AvailableUpdate(id: id, downloaded: true);
    }
    if (info.updateAvailability != UpdateAvailability.updateAvailable &&
        info.updateAvailability !=
            UpdateAvailability.developerTriggeredUpdateInProgress) {
      return null;
    }
    if (!info.flexibleUpdateAllowed && !info.immediateUpdateAllowed) {
      return null;
    }
    final critical =
        info.updatePriority >= criticalPriority && info.immediateUpdateAllowed;
    return AvailableUpdate(id: id, critical: critical);
  }

  @override
  Future<UpdateOutcome> start(AvailableUpdate update) async {
    if (update.downloaded) {
      await install();
      return UpdateOutcome.started;
    }
    final info = _last;
    final immediate =
        update.critical ||
        (info != null &&
            !info.flexibleUpdateAllowed &&
            info.immediateUpdateAllowed);
    try {
      final result = await (immediate ? _immediate() : _flexible());
      return switch (result) {
        AppUpdateResult.success =>
          immediate ? UpdateOutcome.started : UpdateOutcome.downloaded,
        AppUpdateResult.userDeniedUpdate => UpdateOutcome.declined,
        AppUpdateResult.inAppUpdateFailed => UpdateOutcome.failed,
      };
    } on PlatformException catch (e) {
      debugPrint('Play update failed: ${e.code} ${e.message}');
      return UpdateOutcome.failed;
    }
  }

  @override
  Future<void> install() async {
    try {
      await _complete();
    } on PlatformException catch (e) {
      debugPrint('Could not install the update: ${e.code} ${e.message}');
    }
  }
}
