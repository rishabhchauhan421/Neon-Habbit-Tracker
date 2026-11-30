import 'package:neon_habit_tracker/updates/app_updater.dart';

/// A store that offers [available], and answers each update with [outcome].
class FakeAppUpdater implements AppUpdater {
  FakeAppUpdater({
    this.available,
    this.outcome = UpdateOutcome.downloaded,
    this.supported = true,
    this.version = '1.0.0 (2)',
  });

  AvailableUpdate? available;
  UpdateOutcome outcome;
  String? version;

  @override
  final bool supported;

  final calls = <String>[];
  int get checks => calls.where((c) => c == 'check').length;

  @override
  Future<String?> currentVersion() async => version;

  @override
  Future<AvailableUpdate?> check() async {
    calls.add('check');
    return available;
  }

  @override
  Future<UpdateOutcome> start(AvailableUpdate update) async {
    calls.add('start ${update.id}');
    return outcome;
  }

  @override
  Future<void> install() async => calls.add('install');
}
