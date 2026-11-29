import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

import 'cloud_backup_service.dart';
import 'google_drive_backup_service.dart';
import 'icloud_backup_service.dart';

/// The *web* OAuth client id from the Google Cloud project. It is public
/// (it ships inside every app build), so it lives here. Override at build
/// time with `--dart-define=GOOGLE_SERVER_CLIENT_ID=<web client id>`.
const googleServerClientId = String.fromEnvironment(
  'GOOGLE_SERVER_CLIENT_ID',
  defaultValue:
      '1040978594351-0cdngn7kagke9m9a85tavqs3c16p1ahs.apps.googleusercontent.com',
);

/// Must match ios/Runner/Runner.entitlements.
const iCloudContainerId = String.fromEnvironment(
  'ICLOUD_CONTAINER_ID',
  defaultValue: 'iCloud.com.rishabhchauhan.neon',
);

/// Google Drive on Android, iCloud on iPhone, nothing elsewhere.
CloudBackupService platformBackupService() {
  if (kIsWeb) return UnsupportedBackupService();
  return switch (defaultTargetPlatform) {
    TargetPlatform.android => GoogleDriveBackupService(
      auth: PluginGoogleAuth(
        serverClientId: googleServerClientId.isEmpty
            ? null
            : googleServerClientId,
      ),
    ),
    TargetPlatform.iOS => ICloudBackupService(
      const PluginICloudFiles(iCloudContainerId),
    ),
    _ => UnsupportedBackupService(),
  };
}
