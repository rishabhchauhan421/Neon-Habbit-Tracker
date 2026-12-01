import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:neon_habit_tracker/updates/app_updater.dart';
import 'package:neon_habit_tracker/updates/store_app_updater.dart';

void main() {
  late List<Uri> requests;
  late List<Uri> opened;
  late http.Response Function() reply;
  String? version;
  String? country;
  bool openOk = true;

  StoreAppUpdater make() => StoreAppUpdater(
    client: MockClient((request) async {
      requests.add(request.url);
      return reply();
    }),
    version: () async => version,
    openUrl: (url) async {
      opened.add(url);
      return openOk;
    },
    country: () => country,
    now: () => DateTime.utc(2026, 11, 30, 12),
  );

  http.Response store(String latest) => http.Response(
    jsonEncode({
      'resultCount': 1,
      'results': [
        {
          'version': latest,
          'trackViewUrl': 'https://apps.apple.com/in/app/neon/id123',
        },
      ],
    }),
    200,
  );

  setUp(() {
    requests = [];
    opened = [];
    version = '1.0.0 (2)';
    country = 'IN';
    openOk = true;
    reply = () => store('1.1.0');
  });

  test('is supported and reports the installed version', () async {
    final u = make();
    expect(u.supported, isTrue);
    expect(await u.currentVersion(), '1.0.0 (2)');
  });

  test('looks the app up in the user\'s store country', () async {
    await make().check();
    final url = requests.single;
    expect(url.host, 'itunes.apple.com');
    expect(url.path, '/lookup');
    expect(url.queryParameters['bundleId'], 'com.rishabhchauhan.neon');
    expect(url.queryParameters['country'], 'in');
  });

  test('leaves the country out when the phone has none', () {
    country = null;
    expect(make().lookupUrl().queryParameters, isNot(contains('country')));
  });

  test('offers a newer App Store version', () async {
    expect(
      await make().check(),
      const AvailableUpdate(id: '1.1.0', version: '1.1.0'),
    );
  });

  test('finds nothing when the store has the same or older version', () async {
    reply = () => store('1.0.0');
    expect(await make().check(), isNull);
    reply = () => store('0.9.0');
    expect(await make().check(), isNull);
  });

  test('finds nothing when the app is not on the App Store', () async {
    reply = () => http.Response('{"resultCount":0,"results":[]}', 200);
    expect(await make().check(), isNull);
  });

  test('finds nothing on a server error or bad reply', () async {
    reply = () => http.Response('oops', 503);
    expect(await make().check(), isNull);
    reply = () => http.Response('not json', 200);
    expect(await make().check(), isNull);
    reply = () => http.Response('{"results":[{}]}', 200);
    expect(await make().check(), isNull);
  });

  test('finds nothing when the installed version is unknown', () async {
    version = null;
    expect(await make().check(), isNull);
    expect(requests, isEmpty);
  });

  test('opens the store page for the update', () async {
    final u = make();
    final found = (await u.check())!;
    expect(await u.start(found), UpdateOutcome.started);
    expect(
      opened.single.toString(),
      'https://apps.apple.com/in/app/neon/id123',
    );
    await u.install();
  });

  test('reports when the store page will not open', () async {
    final u = make();
    final found = (await u.check())!;
    openOk = false;
    expect(await u.start(found), UpdateOutcome.failed);
  });

  test('reports a launcher error', () async {
    final u = StoreAppUpdater(
      client: MockClient((_) async => store('2.0.0')),
      version: () async => '1.0.0',
      openUrl: (_) async => throw StateError('no browser'),
      country: () => 'us',
    );
    final found = (await u.check())!;
    expect(await u.start(found), UpdateOutcome.failed);
  });

  test('can\'t start before finding the store page', () async {
    expect(
      await make().start(const AvailableUpdate(id: '1.1.0')),
      UpdateOutcome.failed,
    );
    expect(opened, isEmpty);
  });
}
