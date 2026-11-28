import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

import 'cloud_backup_service.dart';
import 'google_drive_backup_service.dart';
import 'icloud_backup_service.dart';

/// Set at build time: `--dart-define=GOOGLE_SERVER_CLIENT_ID=<web client id>`.
const googleServerClientId = String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID');

/// Must match ios/Runner/Runner.entitlements.
const iCloudContainerId = String.fromEnvironment(
  'ICLOUD_CONTAINER_ID',
  defaultValue: 'iCloud.com.neonhabit.neonHabitTracker',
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
