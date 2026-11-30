import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:neon_habit_tracker/backup/cloud_backup_service.dart';
import 'package:neon_habit_tracker/backup/drive_app_data_client.dart';

void main() {
  late List<http.Request> requests;
  late http.Response Function(http.Request) reply;

  DriveAppDataClient client() {
    requests = [];
    return DriveAppDataClient(
      MockClient((r) async {
        requests.add(r);
        return reply(r);
      }),
      () async => {'Authorization': 'Bearer t0k3n'},
    );
  }

  http.Response json(Object body, [int status = 200]) =>
      http.Response(jsonEncode(body), status);

  group('find', () {
    test('searches only the appDataFolder, by name, newest first', () async {
      reply = (_) => json({'files': <Object>[]});
      final c = client();
      expect(await c.find(), isNull);
      final r = requests.single;
      expect(r.method, 'GET');
      expect(r.headers['Authorization'], 'Bearer t0k3n');
      expect(r.url.path, '/drive/v3/files');
      expect(r.url.queryParameters['spaces'], 'appDataFolder');
      expect(
        r.url.queryParameters['q'],
        "name = '${DriveAppDataClient.fileName}' and trashed = false",
      );
      expect(r.url.queryParameters['orderBy'], 'modifiedTime desc');
    });

    test('returns the file id, time and size', () async {
      reply = (_) => json({
        'files': [
          {
            'id': 'f1',
            'modifiedTime': '2026-11-28T09:00:00.000Z',
            'size': '42',
          },
        ],
      });
      final f = (await client().find())!;
      expect(f.id, 'f1');
      expect(f.info.modifiedAt, DateTime.utc(2026, 11, 28, 9).toLocal());
      expect(f.info.sizeBytes, 42);
    });
  });

  test('write without an id creates the file in appDataFolder', () async {
    reply = (_) => json({'id': 'new', 'modifiedTime': '2026-11-28T09:00:00Z'});
    final info = await client().write('{"hello":1}');
    final r = requests.single;
    expect(r.method, 'POST');
    expect(r.url.path, '/upload/drive/v3/files');
    expect(r.url.queryParameters['uploadType'], 'multipart');
    expect(
      r.headers['Content-Type'],
      startsWith('multipart/related; boundary='),
    );
    expect(r.body, contains('"parents":["appDataFolder"]'));
    expect(r.body, contains('"name":"${DriveAppDataClient.fileName}"'));
    expect(r.body, contains('{"hello":1}'));
    expect(info.sizeBytes, isNull);
  });

  test('write with an id replaces the contents', () async {
    reply = (_) =>
        json({'id': 'f1', 'modifiedTime': '2026-11-28T10:00:00Z', 'size': '3'});
    final info = await client().write('abc', existingId: 'f1');
    final r = requests.single;
    expect(r.method, 'PATCH');
    expect(r.url.path, '/upload/drive/v3/files/f1');
    expect(r.url.queryParameters['uploadType'], 'media');
    expect(r.body, 'abc');
    expect(info.sizeBytes, 3);
  });

  test('read downloads the contents as UTF-8', () async {
    reply = (_) => http.Response.bytes(utf8.encode('{"name":"Café"}'), 200);
    expect(await client().read('f1'), '{"name":"Café"}');
    expect(requests.single.url.path, '/drive/v3/files/f1');
    expect(requests.single.url.queryParameters['alt'], 'media');
  });

  group('errors become messages', () {
    Future<void> expectMessage(int status, String text) async {
      reply = (_) => http.Response('nope', status);
      await expectLater(
        client().find(),
        throwsA(
          isA<BackupException>().having(
            (e) => e.message,
            'message',
            contains(text),
          ),
        ),
      );
    }

    test('401 and 403', () async {
      await expectMessage(401, 'refused access');
      await expectMessage(403, 'refused access');
    });

    test('507 storage full', () => expectMessage(507, 'storage is full'));

    Future<void> expectGoogleError(
      int status,
      Map<String, Object> error,
      String text,
    ) async {
      reply = (_) => json({'error': error}, status);
      await expectLater(
        client().find(),
        throwsA(
          isA<BackupException>().having(
            (e) => e.message,
            'message',
            contains(text),
          ),
        ),
      );
    }

    test('Drive API turned off (old and new error shapes)', () async {
      await expectGoogleError(403, {
        'message': 'Drive API has not been used',
        'errors': [
          {'reason': 'accessNotConfigured'},
        ],
      }, 'Drive API is turned off');
      await expectGoogleError(403, {
        'message': 'Drive API has not been used',
        'details': [
          {'reason': 'SERVICE_DISABLED'},
        ],
      }, 'Enable it under APIs & Services');
    });

    test('quota exceeded', () async {
      await expectGoogleError(403, {
        'errors': [
          {'reason': 'storageQuotaExceeded'},
        ],
      }, 'storage is full');
    });

    test("Google's message is included", () async {
      await expectGoogleError(403, {
        'message': 'Insufficient Permission',
        'errors': [
          {'reason': 'insufficientPermissions'},
        ],
      }, 'refused access: Insufficient Permission');
      await expectGoogleError(500, {
        'message': 'Backend Error',
      }, '(500: Backend Error)');
    });

    test('other statuses', () => expectMessage(500, '(500)'));

    test('no connection', () async {
      final c = DriveAppDataClient(
        MockClient((_) => throw const SocketException('offline')),
        () async => const {},
      );
      await expectLater(
        c.find(),
        throwsA(
          isA<BackupException>().having(
            (e) => e.message,
            'message',
            contains("Couldn't reach Google Drive"),
          ),
        ),
      );
    });
  });

  test('auth header failures pass through untouched', () async {
    final c = DriveAppDataClient(
      MockClient((_) async => http.Response('', 200)),
      () async => throw const BackupException('sign in again'),
    );
    await expectLater(c.find(), throwsA(isA<BackupException>()));
  });
}
