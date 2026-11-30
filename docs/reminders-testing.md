# Checking reminders on a real phone

Reminders depend on the phone's own alarm service, which unit tests can't
reach, so check these once on a device before a release.

## Android (13 or newer is best)

1. Install a fresh build (`flutter run --release`), add a habit with "Remind
   me" on and the time set two or three minutes ahead. The system asks to
   allow notifications: allow it.
2. The app then asks "Ring on time?". Tap Allow, switch "Alarms & reminders"
   on for Neon, and come back.
3. Close the app (swipe it away). The reminder should arrive at the minute.
4. Restart the phone, set another reminder a few minutes ahead first, and
   check it still arrives after the restart.
5. Tick the habit off for today, set its time a minute ahead: no reminder
   today.
6. Settings > Reminders off: nothing arrives. On again: they come back.
7. Turn notifications off for Neon in system settings, open the app:
   Settings shows "Notifications are blocked. Tap to allow."

Handy commands while plugged in:

```sh
adb shell dumpsys alarm | grep -A3 com.rishabhchauhan.neon   # pending alarms
adb shell cmd appops set com.rishabhchauhan.neon SCHEDULE_EXACT_ALARM deny   # test the late path
```

## iPhone

1. Add a habit with a reminder a few minutes ahead and allow notifications.
2. Lock the phone: it arrives on the lock screen with sound.
3. With the app open: it shows as a banner.
4. Change the phone's time zone in Settings > General > Date & Time, open the
   app, and check a reminder still fires at the local time you picked.
