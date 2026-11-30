# Cloud backup

Backup is **off by default**. Nothing leaves the phone until the user opens
Settings → Backup and either taps **Back up now** or picks an **Automatic
backup** schedule (Daily or Weekly).

| Platform | Where the backup goes | Sign-in |
| --- | --- | --- |
| Android | The app's hidden `appDataFolder` in the user's Google Drive | Google account picker (Credential Manager) |
| iPhone | The app's private iCloud container (not visible in the Files app) | None. Uses the Apple ID on the phone |
| Web, desktop | Not available. Settings says so | — |

There is no server of our own. The app only ever asks Google for the
`drive.appdata` scope, so it can't see any of the user's other Drive files.

## How it behaves

- **One file**: `neon-habit-backup.json`, replaced on every backup. It holds
  every habit with its full history plus the look and preference settings.
  Backup preferences are not in the file, so a restore never changes the
  schedule.
- **Back up now**: connects first if needed, uploads, shows "Last backup: …".
- **Automatic backup**: when the app starts or comes back to the foreground,
  it backs up if the last backup is older than a day (Daily) or a week
  (Weekly), with an hour of grace so daily backups don't drift. Automatic
  backups never show a sign-in sheet; if the Google sign-in has lapsed the
  reason shows under "Back up now" until the next successful backup.
  Backups do **not** run while the app is closed. (That would need
  `workmanager` / `BGTaskScheduler`; easy to add later.)
- **Restore from backup**: shows the backup's date and asks before replacing
  every habit and setting on the phone. A damaged file, or one from a newer
  app version, is refused and nothing changes.
- **Disconnect**: signs out and turns the schedule off. The backup stays in
  the cloud so it can be restored after reinstalling.

## Code

```
lib/backup/backup_snapshot.dart        file format (versioned JSON)
lib/backup/backup_schedule.dart        Off / Daily / Weekly and "is it due?"
lib/backup/cloud_backup_service.dart   provider interface
lib/backup/drive_app_data_client.dart  Drive v3 REST calls (appDataFolder)
lib/backup/google_drive_backup_service.dart  Google sign-in + Drive
lib/backup/icloud_backup_service.dart  iCloud container via icloud_storage_plus
lib/backup/backup_services.dart        picks the provider per platform
lib/state/backup_cubit.dart            connect, schedule, back up, restore
lib/screens/backup_scheduler.dart      runs due backups on resume, snackbars
```

## One-time setup you need to do

### Android: Google Cloud project

1. In [Google Cloud Console](https://console.cloud.google.com/), create (or
   pick) a project.
2. **APIs & Services → Library**: enable the **Google Drive API**.
3. **Google Auth Platform → Branding / Audience**: fill in the app name,
   support email and privacy policy link. Add the scope
   `https://www.googleapis.com/auth/drive.appdata` under **Data access**.
   While the app is in *Testing*, add your Google account as a test user.
   `drive.appdata` is a non-sensitive scope, so publishing needs only the
   basic brand check, not a security review.
4. **Clients → Create client → Android**: package name
   `com.rishabhchauhan.neon`, plus the SHA-1 of each signing key:
   - debug: `keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android`
   - release / Play: the upload key and the **Play App Signing** key SHA-1
     from Play Console → Setup → App signing.
5. **Clients → Create client → Web application** (no redirect URIs needed).
   Copy its client ID. This is the `serverClientId` Credential Manager needs.
6. Put the **Web** client ID in `lib/backup/backup_services.dart`
   (`googleServerClientId`). It is already set to
   `1040978594351-28u2cm3opjjeeo266u85pmj8b56u8umd.apps.googleusercontent.com`.
   To try another one without editing code:

   ```sh
   flutter run --dart-define=GOOGLE_SERVER_CLIENT_ID=1234-abc.apps.googleusercontent.com
   ```

   (Or drop a `google-services.json` with a web client into `android/app/`
   if you use Firebase; then the define isn't needed.)

If the ID is wrong (for example the Android client's ID), tapping Connect shows "Google sign-in
isn't set up for this build of the app."

### iPhone: iCloud container

1. [Apple Developer → Identifiers](https://developer.apple.com/account/resources/identifiers/list/cloudContainer):
   add an **iCloud Container** `iCloud.com.rishabhchauhan.neon`.
2. Open the App ID `com.rishabhchauhan.neon`, tick **iCloud**
   (include CloudKit support is fine but not needed), and assign the container.
3. In Xcode, open `ios/Runner.xcworkspace` → Runner → **Signing &
   Capabilities**, pick your team. The entitlements file
   (`ios/Runner/Runner.entitlements`) is already in the repo with
   **iCloud Documents** and the container; Xcode should show it ticked.
   With automatic signing, Xcode registers it for you.
4. Using a different container ID? Change it in `Runner.entitlements` and
   pass `--dart-define=ICLOUD_CONTAINER_ID=iCloud.your.id`.

Test on a real iPhone signed in to iCloud with iCloud Drive on (the simulator
works too if you sign in to iCloud in its Settings app).

## Troubleshooting Google Drive

The Settings snackbar shows the reason. The usual causes:

| What you see | What to fix |
| --- | --- |
| "Google sign-in was cancelled…" right after picking an account, or "isn't set up for this build" | The SHA-1 of the key that signed **this** build isn't on the Android OAuth client. Each install path has its own key: `flutter run` / local APKs use your debug key (and release builds here are signed with the debug key too, see `android/app/build.gradle.kts`), Play installs use the Play App Signing key. Get your local SHA-1 with `cd android && ./gradlew signingReport` and add it (as an extra Android client with the same package if needed). |
| "Google Drive access was not allowed" | The consent screen is in Testing and your account isn't a test user, or `drive.appdata` isn't added under Data access. |
| "The Google Drive API is turned off…" | Enable the Google Drive API in the same Google Cloud project as the OAuth clients. |
