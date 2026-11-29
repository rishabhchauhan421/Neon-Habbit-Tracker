import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:neon_habit_tracker/backup/cloud_backup_service.dart';
import 'package:neon_habit_tracker/backup/google_drive_backup_service.dart';

class FakeGoogleAuth implements GoogleAuth {
  String? silentEmail;
  Object? signInError;
  bool granted = true;
  final prompts = <bool>[];
  var signedOut = false;

  @override
  Future<void> initialize() async {}

  @override
  Future<String?> signInSilently() async => silentEmail;

  @override
  Future<String> signIn() async {
    if (signInError != null) throw signInError!;
    return 'me@example.com';
  }

  @override
  Future<Map<String, String>?> headers(
    List<String> scopes, {
    required bool prompt,
  }) async {
    expect(scopes, GoogleDriveBackupService.scopes);
    prompts.add(prompt);
    return granted ? {'Authorization': 'Bearer x'} : null;
  }

  @override
  Future<void> signOut() async => signedOut = true;
}

void main() {
  late FakeGoogleAuth auth;
  late List<http.Request> requests;
  late List<Map<String, dynamic>> files;
  String? content;

  GoogleDriveBackupService service() {
    requests = [];
    return GoogleDriveBackupService(
      auth: auth,
      httpClient: MockClient((r) async {
        requests.add(r);
        if (r.method == 'GET' && r.url.queryParameters['alt'] == 'media') {
          return http.Response(content ?? '', 200);
        }
        if (r.method == 'GET') {
          return http.Response(jsonEncode({'files': files}), 200);
        }
        return http.Response(
          jsonEncode({'id': 'f1', 'modifiedTime': '2026-11-28T09:00:00Z'}),
          200,
        );
      }),
    );
  }

  setUp(() {
    auth = FakeGoogleAuth();
    files = [];
    content = null;
  });

  test('uses only the drive.appdata scope', () {
    expect(GoogleDriveBackupService.scopes, [
      'https://www.googleapis.com/auth/drive.appdata',
    ]);
    expect(service().providerName, 'Google Drive');
    expect(service().isSupported, isTrue);
  });

  test('restoreSession returns the silently signed-in email', () async {
    expect(await service().restoreSession(), isNull);
    auth.silentEmail = 'me@example.com';
    expect(await service().restoreSession(), 'me@example.com');
  });

  test('connect signs in and asks for Drive access up front', () async {
    expect(await service().connect(), 'me@example.com');
    expect(auth.prompts, [true]);
  });

  test('connect fails if Drive access is refused', () async {
    auth.granted = false;
    await expectLater(service().connect(), throwsA(isA<BackupException>()));
  });

  test('connect passes on a cancelled sign-in', () async {
    auth.signInError = const BackupCancelled();
    await expectLater(service().connect(), throwsA(isA<BackupCancelled>()));
  });

  test('disconnect signs out', () async {
    await service().disconnect();
    expect(auth.signedOut, isTrue);
  });

  test('first upload creates the file; later ones replace it', () async {
    final s = service();
    await s.upload('one');
    expect(requests.map((r) => r.method), ['GET', 'POST']);
    files = [
      {'id': 'f1', 'modifiedTime': '2026-11-28T09:00:00Z'},
    ];
    requests.clear();
    await s.upload('two');
    expect(requests.map((r) => r.method), ['GET', 'PATCH']);
    expect(requests.last.url.path, endsWith('/f1'));
  });

  test('automatic uploads never prompt', () async {
    await service().upload('x', interactive: false);
    expect(auth.prompts, everyElement(isFalse));
  });

  test(
    'an automatic upload with a lapsed sign-in says to sign in again',
    () async {
      auth.granted = false;
      await expectLater(
        service().upload('x', interactive: false),
        throwsA(
          isA<BackupException>().having(
            (e) => e.message,
            'message',
            contains('sign in again'),
          ),
        ),
      );
    },
  );

  test('latest and download', () async {
    final s = service();
    expect(await s.latest(), isNull);
    await expectLater(s.download(), throwsA(isA<BackupException>()));
    files = [
      {'id': 'f1', 'modifiedTime': '2026-11-28T09:00:00Z', 'size': '5'},
    ];
    content = 'hello';
    expect((await s.latest())!.sizeBytes, 5);
    expect(await s.download(), 'hello');
  });
}
