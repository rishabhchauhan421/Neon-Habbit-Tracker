import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

import 'play_app_updater.dart';
import 'store_app_updater.dart';

/// A newer version of the app that the user can move to.
class AvailableUpdate extends Equatable {
  const AvailableUpdate({
    required this.id,
    this.version,
    this.critical = false,
    this.downloaded = false,
  });

  /// Identifies this release, for "don't ask again about this one".
  /// The Play version code on Android, the version name on iPhone.
  final String id;

  /// The version name to show, when the store tells us (App Store does,
  /// Google Play doesn't).
  final String? version;

  /// The release must be installed before the app is used again.
  final bool critical;

  /// Already downloaded in the background: a restart installs it.
  final bool downloaded;

  @override
  List<Object?> get props => [id, version, critical, downloaded];
}

/// How starting an update went.
enum UpdateOutcome {
  /// Downloaded in the background. [AppUpdater.install] restarts into it.
  downloaded,

  /// Installed, or handed to the store to install.
  started,

  /// The user said no on the store's own screen.
  declined,

  /// The store couldn't start or finish the update.
  failed,
}

/// Finds and installs newer releases of the app from its store.
abstract class AppUpdater {
  /// False where the app can't update itself: debug builds, web, desktop.
  bool get supported;

  /// The installed version, such as "1.0.0 (2)". Null if unknown.
  Future<String?> currentVersion();

  /// A newer release, or null when this one is the latest.
  Future<AvailableUpdate?> check();

  /// Starts moving to [update]: a background download, a full-screen
  /// update, or a trip to the store.
  Future<UpdateOutcome> start(AvailableUpdate update);

  /// Restarts into a downloaded update.
  Future<void> install();
}

/// Never finds an update. Used in debug builds and on platforms without a
/// store to update from.
class NoAppUpdater implements AppUpdater {
  const NoAppUpdater({this.version});

  final String? version;

  @override
  bool get supported => false;

  @override
  Future<String?> currentVersion() async => version;

  @override
  Future<AvailableUpdate?> check() async => null;

  @override
  Future<UpdateOutcome> start(AvailableUpdate update) async =>
      UpdateOutcome.failed;

  @override
  Future<void> install() async {}
}

/// Google Play in-app updates on Android, the App Store on iPhone. Debug
/// builds never look: they aren't installed from a store.
AppUpdater platformAppUpdater() {
  if (kDebugMode || kIsWeb) return const NoAppUpdater();
  return switch (defaultTargetPlatform) {
    TargetPlatform.android => PlayAppUpdater(),
    TargetPlatform.iOS => StoreAppUpdater(),
    _ => const NoAppUpdater(),
  };
}

/// Compares dotted version names such as "1.2.10" and "1.2.9". Missing
/// parts count as zero; anything after a "+" or "-" is ignored.
int compareVersions(String a, String b) {
  List<int> parts(String v) => [
    for (final p in v.split(RegExp(r'[+-]')).first.trim().split('.'))
      int.tryParse(p) ?? 0,
  ];
  final x = parts(a), y = parts(b);
  for (var i = 0; i < x.length || i < y.length; i++) {
    final d = (i < x.length ? x[i] : 0) - (i < y.length ? y[i] : 0);
    if (d != 0) return d.sign;
  }
  return 0;
}
