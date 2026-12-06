# OmniLearn — Parent guide (Family & Church pilot, version 0.4.0)

OmniLearn runs **entirely on the device**: no account, no Internet, no data sent anywhere. The app does not even have permission to use the network.

## 1. Installing the app (from a file)
1. Get `app-arm64-v8a-release.apk` (recent phones) from the pilot organizer by USB cable or memory card. For an older 32-bit phone, use `app-armeabi-v7a-release.apk`.
2. Open the file on the phone. Android asks you to **allow installs from this source** (the file manager): allow it this once.
3. Install, then turn the permission off again in *Settings › Apps › Special access › Install unknown apps*.
4. To update, install the new file over the old one: profiles and progress are kept.

Requires Android 7.0 or later and about 25 MB of space.

## 2. Parent PIN
- On first launch, tap **Parent area** and choose a 4-digit PIN (entered twice).
- The PIN protects the parent area: creating and deleting profiles, language, time limits, progress reports and backups.
- The PIN is never stored in plain text. **It cannot be recovered**: write it down somewhere safe. You also need it to restore a backup.

## 3. Children's profiles
In the parent area, **Add a profile**: first name, avatar, age band, learning language, decimal separator (`3.14` or `3,14`), interests, read-aloud and daily time limit.

| Age band | Content |
|---|---|
| Early (3–5) | Counting, comparing, sorting, **with an adult**. Nothing is recorded; stops automatically after 10 minutes. |
| Primary (6–10) | Fractions, equivalent fractions, simple ratios. |
| Middle school (11–14) | Proportions, equations, slope, units. |
| High school (15–18) | Algebra, dimensional analysis, moles, stoichiometry, SAT. The **Tutor** role lets them guide a younger child. |

The first time, a short optional **placement test** suggests a starting point. The child then picks a concept in "My path". If the app is closed, they **resume exactly where they left off**.

**Progress** (chart icon next to each profile) shows mastery per concept, frequent mistakes and time spent.

## 4. Backup and transfer
- *Parent area › Backup › Export a backup* creates a `.omni` file **encrypted with your PIN**.
- The file is saved in the folder shown on screen (`Android/data/com.omnilearn.omnilearn_engine/files/backups`). Copy it to a computer by USB cable.
- To restore (new device, reinstall): copy the file into that same folder, tap *Restore* and enter the PIN **used for the backup**. Restoring replaces every profile on the device.
- Uninstalling the app erases its data: export a backup first.

## 4b. Family Club
On the shared home screen:
- **Weekly challenge**: one shared goal of completed activities, Monday to Sunday, with a single progress bar for the whole family. Children are never compared. You set the goal in the parent area (*Weekly family challenge*).
- **Achievements wall**: concepts mastered, tests passed, day streaks, challenge reached.
- **Kudos**: a child sends another child an encouragement **picked from a list** ("Well done!", "You can do it!"…). There are no free-text messages. The recipient sees it on their home screen.
- **Streak** (🔥): number of days in a row with at least one activity.

This information stays on the device, in the encrypted database, and is included in backups. Early profiles do not take part.

## 5. Privacy
- No Internet connection, no account, no ads, no analytics.
- The database is encrypted (AES-256) with a key kept in the phone's secure keystore.
- Early profiles record no data.
- Read-aloud uses the voice installed on the phone, offline.

## 6. Troubleshooting
- "Wrong PIN or damaged file": check the PIN that was set **when the backup was made**.
- No more activities today: the daily limit has been reached; change it in the profile.
- Report any wrong content to the pilot organizer with the concept name shown.
