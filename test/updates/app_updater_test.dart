import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/updates/app_updater.dart';

void main() {
  group('compareVersions', () {
    test('orders by each dotted part as a number', () {
      expect(compareVersions('1.2.10', '1.2.9'), 1);
      expect(compareVersions('1.2.9', '1.2.10'), -1);
      expect(compareVersions('2.0.0', '1.99.99'), 1);
      expect(compareVersions('1.0.0', '1.0.0'), 0);
    });

    test('treats missing parts as zero', () {
      expect(compareVersions('1.0', '1.0.0'), 0);
      expect(compareVersions('1.0.1', '1.0'), 1);
    });

    test('ignores build numbers and suffixes', () {
      expect(compareVersions('1.0.0+5', '1.0.0+2'), 0);
      expect(compareVersions('1.1.0-beta', '1.0.9'), 1);
    });

    test('reads junk parts as zero rather than throwing', () {
      expect(compareVersions('1.x.2', '1.0.2'), 0);
    });
  });

  test('NoAppUpdater never finds or starts anything', () async {
    const updater = NoAppUpdater(version: '1.0.0');
    expect(updater.supported, isFalse);
    expect(await updater.currentVersion(), '1.0.0');
    expect(await updater.check(), isNull);
    expect(
      await updater.start(const AvailableUpdate(id: '3')),
      UpdateOutcome.failed,
    );
    await updater.install();
  });

  test('debug builds (and tests) never look for updates', () {
    expect(platformAppUpdater(), isA<NoAppUpdater>());
  });

  test('AvailableUpdate compares by value', () {
    expect(
      const AvailableUpdate(id: '3', version: '1.1.0'),
      const AvailableUpdate(id: '3', version: '1.1.0'),
    );
    expect(
      const AvailableUpdate(id: '3'),
      isNot(const AvailableUpdate(id: '3', critical: true)),
    );
  });
}
