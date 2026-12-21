import 'dart:convert';

import 'package:http/http.dart' as http;

import 'cloud_backup_service.dart';

/// Talks to the Drive v3 REST API, inside the app's hidden appDataFolder.
/// Only this app can see that folder; it doesn't show in the user's Drive
/// file list, but counts toward their storage and is listed under
/// Drive settings, "Manage apps".
class DriveAppDataClient {
  DriveAppDataClient(this._http, this._authHeaders);

  static const fileName = 'neon-habit-backup.json';
  static const _api = 'https://www.googleapis.com/drive/v3/files';
  static const _upload = 'https://www.googleapis.com/upload/drive/v3/files';

  final http.Client _http;

  /// Returns fresh `Authorization` headers for the Drive appdata scope.
  final Future<Map<String, String>> Function() _authHeaders;

  /// The backup file's id and details, or null if there is none.
  Future<({String id, RemoteBackup info})?> find() async {
    final uri = Uri.parse(_api).replace(
      queryParameters: {
        'spaces': 'appDataFolder',
        'q': "name = '$fileName' and trashed = false",
        'fields': 'files(id,modifiedTime,size)',
        'orderBy': 'modifiedTime desc',
        'pageSize': '1',
      },
    );
    final res = await _send(http.Request('GET', uri));
    final files =
        (jsonDecode(res.body) as Map<String, dynamic>)['files'] as List;
    if (files.isEmpty) return null;
    final f = files.first as Map<String, dynamic>;
    return (id: f['id'] as String, info: _info(f));
  }

  /// Creates the file, or replaces its contents if [existingId] is given.
  Future<RemoteBackup> write(String contents, {String? existingId}) async {
    final http.Request req;
    if (existingId == null) {
      const boundary = 'neon-habit-backup-boundary';
      req =
          http.Request(
              'POST',
              Uri.parse(
                '$_upload?uploadType=multipart&fields=id,modifiedTime,size',
              ),
            )
            ..headers['Content-Type'] = 'multipart/related; boundary=$boundary'
            ..body = [
              '--$boundary',
              'Content-Type: application/json; charset=UTF-8',
              '',
              jsonEncode({
                'name': fileName,
                'parents': ['appDataFolder'],
                'mimeType': 'application/json',
              }),
              '--$boundary',
              'Content-Type: application/json; charset=UTF-8',
              '',
              contents,
              '--$boundary--',
              '',
            ].join('\r\n');
    } else {
      req =
          http.Request(
              'PATCH',
              Uri.parse(
                '$_upload/$existingId?uploadType=media&fields=id,modifiedTime,size',
              ),
            )
            ..headers['Content-Type'] = 'application/json; charset=UTF-8'
            ..body = contents;
    }
    final res = await _send(req);
    return _info(jsonDecode(res.body) as Map<String, dynamic>);
  }

  Future<String> read(String id) async {
    final res = await _send(
      http.Request('GET', Uri.parse('$_api/$id?alt=media')),
    );
    return utf8.decode(res.bodyBytes);
  }

  Future<http.Response> _send(http.Request req) async {
    req.headers.addAll(await _authHeaders());
    final http.Response res;
    try {
      res = await http.Response.fromStream(await _http.send(req));
    } on Exception {
      throw const BackupException(
        "Couldn't reach Google Drive. Check your connection and try again.",
        BackupProblem.offline,
      );
    }
    if (res.statusCode >= 200 && res.statusCode < 300) return res;
    final (reason, message) = _googleError(res.body);
    throw switch ((res.statusCode, reason)) {
      (403, 'accessNotConfigured' || 'SERVICE_DISABLED') =>
        const BackupException(
          'The Google Drive API is turned off for this app in Google Cloud. '
          'Enable it under APIs & Services.',
        ),
      (403, 'storageQuotaExceeded') || (507, _) => const BackupException(
        'Your Google storage is full.',
        BackupProblem.storageFull,
      ),
      (401, _) || (403, _) => BackupException(
        'Google Drive refused access${message == null ? '' : ': $message'}. '
        'Disconnect and connect again in Settings.',
        BackupProblem.refused,
      ),
      _ => BackupException(
        'Google Drive had a problem (${res.statusCode}'
        '${message == null ? '' : ': $message'}). Try again later.',
        BackupProblem.serverProblem,
      ),
    };
  }

  /// The `reason` and `message` from a Google API error body, if any.
  static (String?, String?) _googleError(String body) {
    try {
      final err =
          (jsonDecode(body) as Map<String, dynamic>)['error']
              as Map<String, dynamic>;
      final errors = err['errors'] as List?;
      var reason = errors == null || errors.isEmpty
          ? null
          : (errors.first as Map<String, dynamic>)['reason'] as String?;
      for (final d in (err['details'] as List?) ?? const []) {
        final r = (d as Map<String, dynamic>)['reason'];
        if (r is String) reason ??= r;
      }
      return (reason, err['message'] as String?);
    } on Object {
      return (null, null);
    }
  }

  static RemoteBackup _info(Map<String, dynamic> f) => RemoteBackup(
    modifiedAt: DateTime.parse(f['modifiedTime'] as String).toLocal(),
    sizeBytes: int.tryParse('${f['size']}'),
  );
}
