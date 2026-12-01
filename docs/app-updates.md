# App update popup

Neon checks for a newer release when it opens and when it comes back to the
foreground (at most every 6 hours), and shows a neon popup when one is out.

| | Android | iPhone |
|---|---|---|
| Source | Google Play In-App Updates (`in_app_update`) | App Store lookup API (`itunes.apple.com/lookup`) |
| "Update" | Downloads in the background; app stays usable. Then "Update ready → Restart now". | Opens the App Store page. |
| Critical | Release with in-app update priority 4 or 5: popup has no "Later", Play shows its full-screen update. | Not supported. |

- **Later** hides the popup for that release for 3 days. A newer release asks right away.
- **Settings → About → Version** shows the installed version and update status. Tapping it checks now (ignoring "Later"), updates, or restarts into a downloaded update.
- Debug builds never check.

## Testing on Android

In-app updates only work for a copy **installed from Google Play**. A
`flutter run` or sideloaded APK always gets "no update".

1. Build and upload a release with a higher `versionCode` (e.g. `1.0.1+4`) to
   **Internal testing** (or use Internal app sharing).
2. On a test phone signed in with a tester account, install the **older**
   release from the Play Store link.
3. Upload the newer one. Open the Play Store app once so it notices it, then open Neon.
4. The popup appears. "Update" downloads in the background, then "Restart now" installs.

With **Internal app sharing**, install the old build's link, then open the new
build's link but don't tap Update in the Play Store; reopen Neon instead.

## Marking a release critical

Play Console has no field for this. Set `inAppUpdatePriority` (0–5) on the
release through the Play Developer API (`edits.tracks.update`) when you
publish. 4 or 5 makes it critical. The default (0) is an ordinary update.
