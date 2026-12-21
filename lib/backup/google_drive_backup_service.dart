import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;

import 'cloud_backup_service.dart';
import 'drive_app_data_client.dart';

/// The parts of Google Sign-In the backup needs, so tests can fake them.
abstract class GoogleAuth {
  Future<void> initialize();

  /// Signs in without UI if the user signed in before. Returns their email.
  Future<String?> signInSilently();

  /// Shows the account picker. Returns the chosen email.
  Future<String> signIn();

  /// Headers for [scopes], asking the user to allow them when [prompt].
  /// Null when not allowed and [prompt] is false.
  Future<Map<String, String>?> headers(
    List<String> scopes, {
    required bool prompt,
  });

  Future<void> signOut();
}

/// Turns a Google Sign-In failure into something the user can act on.
///
/// On Android, Credential Manager reports a misconfigured app (an
/// unregistered signing-key SHA-1, a wrong client id) as "canceled", so a
/// cancel is not silent: it says what to check.
Object signInError(GoogleSignInException e, {bool drive = false}) {
  final detail = e.description == null || e.description!.isEmpty
      ? ''
      : ' (${e.description})';
  return switch (e.code) {
    GoogleSignInExceptionCode.interrupted => const BackupCancelled(),
    GoogleSignInExceptionCode.canceled => BackupException(
      drive
          ? 'Google Drive access was not allowed.$detail'
          : 'Google sign-in was cancelled. If you did not cancel it, this '
                "build's signing key (SHA-1) is probably not registered in "
                'Google Cloud.$detail',
      drive ? BackupProblem.accessDenied : BackupProblem.signInCancelled,
    ),
    GoogleSignInExceptionCode.clientConfigurationError ||
    GoogleSignInExceptionCode.providerConfigurationError => BackupException(
      "Google sign-in isn't set up for this build of the app. Check the "
      'Android client (package name and SHA-1) and the web client id in '
      'Google Cloud.$detail',
    ),
    _ => BackupException(
      "Couldn't sign in to Google.$detail",
      BackupProblem.signInFailed,
    ),
  };
}

/// [GoogleAuth] backed by the google_sign_in plugin.
class PluginGoogleAuth implements GoogleAuth {
  PluginGoogleAuth({this.serverClientId, this.clientId});

  /// The *web* OAuth client id. Required on Android unless the app ships a
  /// google-services.json. Passed at build time with
  /// `--dart-define=GOOGLE_SERVER_CLIENT_ID=...`.
  final String? serverClientId;

  /// The iOS OAuth client id. Not used: iOS backs up to iCloud.
  final String? clientId;

  GoogleSignInAccount? _account;
  Future<void>? _init;

  GoogleSignIn get _signIn => GoogleSignIn.instance;

  @override
  Future<void> initialize() => _init ??= _signIn.initialize(
    serverClientId: serverClientId,
    clientId: clientId,
  );

  @override
  Future<String?> signInSilently() async {
    await initialize();
    try {
      _account = await _signIn.attemptLightweightAuthentication();
    } on GoogleSignInException {
      _account = null;
    }
    return _account?.email;
  }

  @override
  Future<String> signIn() async {
    await initialize();
    try {
      _account = await _signIn.authenticate(
        scopeHint: GoogleDriveBackupService.scopes,
      );
      return _account!.email;
    } on GoogleSignInException catch (e) {
      throw signInError(e);
    }
  }

  @override
  Future<Map<String, String>?> headers(
    List<String> scopes, {
    required bool prompt,
  }) async {
    final account = _account;
    final client = account?.authorizationClient ?? _signIn.authorizationClient;
    try {
      return await client.authorizationHeaders(
        scopes,
        promptIfNecessary: prompt,
      );
    } on GoogleSignInException catch (e) {
      throw signInError(e, drive: true);
    }
  }

  @override
  Future<void> signOut() async {
    await initialize();
    _account = null;
    await _signIn.signOut();
  }
}

/// Backs up to the hidden app data folder in the user's Google Drive.
class GoogleDriveBackupService extends CloudBackupService {
  GoogleDriveBackupService({required this.auth, http.Client? httpClient})
    : _http = httpClient ?? http.Client();

  /// Only the app's own hidden folder; the app can't see any other files.
  static const scopes = ['https://www.googleapis.com/auth/drive.appdata'];

  final GoogleAuth auth;
  final http.Client _http;

  @override
  String get providerName => 'Google Drive';

  DriveAppDataClient _client({required bool interactive}) =>
      DriveAppDataClient(_http, () async {
        final h = await auth.headers(scopes, prompt: interactive);
        if (h == null) {
          throw const BackupException(
            'Google Drive needs you to sign in again. Open Settings and tap '
            'Back up now.',
            BackupProblem.signInAgain,
          );
        }
        return h;
      });

  @override
  Future<String?> restoreSession() => auth.signInSilently();

  @override
  Future<String> connect() async {
    final email = await auth.signIn();
    // Ask for Drive access now, so the first backup doesn't prompt again.
    final h = await auth.headers(scopes, prompt: true);
    if (h == null) {
      throw const BackupException(
        'Google Drive access was not allowed.',
        BackupProblem.accessDenied,
      );
    }
    return email;
  }

  @override
  Future<void> disconnect() => auth.signOut();

  @override
  Future<RemoteBackup> upload(
    String contents, {
    bool interactive = true,
  }) async {
    final c = _client(interactive: interactive);
    final existing = await c.find();
    return c.write(contents, existingId: existing?.id);
  }

  @override
  Future<RemoteBackup?> latest() async =>
      (await _client(interactive: true).find())?.info;

  @override
  Future<String> download() async {
    final c = _client(interactive: true);
    final f = await c.find();
    if (f == null) {
      throw const BackupException(
        'There is no backup in Google Drive yet.',
        BackupProblem.noBackup,
      );
    }
    return c.read(f.id);
  }
}
