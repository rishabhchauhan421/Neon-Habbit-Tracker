# Releasing on Google Play

The app is already set up in Play Console with **Play App Signing**: Google
holds the app-signing key and re-signs every bundle. You sign uploads with
your own **upload key**, which never goes into this repo.

## One-time: create the upload key

```sh
mkdir -p ~/keys
keytool -genkey -v -keystore ~/keys/neon-upload.jks \
  -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Back up `neon-upload.jks` and its passwords (password manager + an offline
copy). If it is lost, Play Console → Test and release → App integrity →
"Request upload key reset".

Then create `android/key.properties` (ignored by git):

```properties
storePassword=<keystore password>
keyPassword=<key password>
keyAlias=upload
storeFile=/Users/<you>/keys/neon-upload.jks
```

`android/app/build.gradle.kts` signs release builds with this file when it
exists. Without it, release builds fall back to the debug key so
`flutter run --release` still works, but Play Console rejects those bundles.

## Every release

1. Raise the version in `pubspec.yaml`. The part after `+` is the Android
   `versionCode` and must go up on every upload (`1.0.0+1` → `1.0.1+2`).
2. Build:

   ```sh
   flutter pub get
   flutter test
   flutter build appbundle --release
   ```

3. Upload `build/app/outputs/bundle/release/app-release.aab` in Play Console
   (Internal testing first, then promote).

The Google web OAuth client id is compiled in (`lib/backup/backup_services.dart`),
so no `--dart-define` is needed.

## Google sign-in and SHA-1s

Drive backup needs an **Android** OAuth client in Google Cloud whose package
is `com.rishabhchauhan.neon` and whose SHA-1 matches the key the installed app
is signed with:

- Installs from Play: the **app-signing key** SHA-1 (Play Console → App
  integrity). Already registered.
- Local `flutter run` debug builds: the debug key SHA-1
  (`keytool -list -v -keystore ~/.android/debug.keystore -storepass android`).
- Sideloaded release builds: the upload key SHA-1
  (`keytool -list -v -keystore ~/keys/neon-upload.jks -alias upload`).

Each SHA-1 needs its own Android OAuth client. Before a public release, set
the OAuth app to **In production** (Google Auth Platform → Audience).
`drive.appdata` is a non-sensitive scope, so no security review is needed.

## Store assets

`store/android/` holds the Play icon (512×512), feature graphic (1024×500) and
four phone screenshots (1080×1920). The privacy policy is
`docs/privacy-policy.md`, served by GitHub Pages from `/docs` at
`https://rishabhchauhan421.github.io/Neon-Habbit-Tracker/privacy-policy`.
