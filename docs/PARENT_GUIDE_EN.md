# OmniLearn — Parent guide (Family & Church pilot, version 0.4.0)

OmniLearn runs **entirely on the device**: no account, no Internet, no data sent anywhere. The app does not even have permission to use the network.

> **Pilot version:** content checked by the team, teacher review in progress. Please tell us about any mistake.
>
> In practice: every exercise, micro-lesson and glossary definition shown by the app has been read by the team. Review by teachers is in progress; until it is done, the app never presents content as approved by teachers. If you or your child spot a mistake, please let us know.

## 1. Installing the app (from a file)

> **Reminder:** the pilot is installed **only from an APK file, on Android**. The app is not on the Play Store or the App Store, and there is no iPhone or iPad version. Only install a file handed to you by the pilot organizer.

1. Get `app-arm64-v8a-release.apk` (recent phones) from the pilot organizer by USB cable or memory card. For an older 32-bit phone, use `app-armeabi-v7a-release.apk`.
2. Open the file on the phone. Android asks you to **allow installs from this source** (the file manager): allow it this once.
3. Install, then turn the permission off again in *Settings › Apps › Special access › Install unknown apps*.
4. To update, install the new file over the old one: profiles and progress are kept.

Requires Android 7.0 or later and about 25 MB of space.

## 1b. First launch: choosing how the device is used
The very first time, the app asks how the device will be used:

| Mode | For whom | PIN |
|---|---|---|
| **Family** | A parent and their children's profiles. | Required, created straight away. |
| **Independent learner (13+ / university)** | A teenager or adult learning alone on their own device: first name, avatar, age band (13–14, 15–18 or University/Adult) and language, then straight to the path and the micro-lessons. | Optional, can be added later. |
| **Tutor / Classroom** | A tutor or mentor (15–18 or adult) following several apprentices. | Optional, can be added later. |

Outside Family mode, the "Parent area" is called **Settings**: until a PIN is created it opens without one (card *Protect with a PIN*). The mode can be changed in Settings; switching to Family mode requires creating a PIN. An existing installation stays in Family mode after the update.

## 2. Parent PIN
- In Family mode, the 4-digit PIN is created on first launch (entered twice). In the other modes, add it from Settings.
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
| University / Adult | The whole path, from primary to high school (Independent learner or Tutor). |

The first time, a short optional **placement test** suggests a starting point. The child then picks a concept in "My path". If the app is closed, they **resume exactly where they left off**.

**Progress** (chart icon next to each profile) shows mastery per concept, frequent mistakes and time spent.

**Pilot feedback:** at the end of each exercise and micro-lesson, the child can tap "I understood", "I didn't understand" or "I think there's a mistake". Children never type text; adult and tutor profiles can add a short comment. Early-years profiles are never asked. *Parent area › Backup › Export the feedback summary* creates an **anonymous** `.md` file (no first names) in the backup folder, for you to send to us.

## 4. Backup and transfer
- *Parent area › Backup › Export a backup* creates a `.omni` file **encrypted with your PIN**.
- The file is saved in the folder shown on screen (`Android/data/com.omnilearn.omnilearn_engine/files/backups`). Copy it to a computer by USB cable.
- To restore (new device, reinstall): copy the file into that same folder, tap *Restore* and enter the PIN **used for the backup**. Restoring replaces every profile on the device.
- Uninstalling the app erases its data: export a backup first.
- Exporting needs a PIN: outside Family mode, create one in Settings first.

## 4b. Family Club
On the shared home screen:
- **Weekly challenge**: one shared goal of completed activities, Monday to Sunday, with a single progress bar for the whole family. Children are never compared. You set the goal in the parent area (*Weekly family challenge*).
- **Achievements wall**: concepts mastered, tests passed, day streaks, challenge reached.
- **Kudos**: a child sends another child an encouragement **picked from a list** ("Well done!", "You can do it!"…). There are no free-text messages. The recipient sees it on their home screen.
- **Streak** (🔥): number of days in a row with at least one activity.

This information stays on the device, in the encrypted database, and is included in backups. Early profiles do not take part.

## 4c. "My class" (Tutor profiles)
A **Tutor** profile's home screen starts with **My class**:
- one card per linked apprentice (never Early profiles): age band and current concept, overall mastery, streak, last session and the 2 most frequent mistakes;
- **Assign**: 1 to 3 concepts "To work on", pinned at the top of the apprentice's "My path" and ticked at 80 % mastery; **To work on: whole class** gives them to everyone (each apprentice only receives the concepts of their own path);
- **Class goal**: activities completed together during the week, set in steps of 5, no ranking;
- **Kudos**: encouragements picked from the list, never free text;
- **Guide**: tutored session, as before.

In Family mode, the parent links apprentices to the tutor (in the tutor's profile). In Classroom mode, the tutor adds apprentices directly (**Add an apprentice**); if a PIN exists, it is asked before opening the tutor's profile.

### Following a student remotely (`.omniprogress`)
1. On the student's device: **Share my progress** (home screen), then choose a **4-digit sharing code** (entered twice). A `progres-<name>-<date>.omniprogress` file is created in the folder shown (`…/files/progress`).
2. The student sends the file (USB cable, memory card…) and **tells the code out loud**, never together with the file.
3. On the tutor's device: *My class › Import a .omniprogress file*, copy the file into the folder shown, tap it and enter the code. The student appears under **Followed remotely**; a newer summary replaces the previous one, an older one is ignored.

The summary only contains the first name, avatar, age band, mastery per concept, homework done, streak, date of the last session and frequent mistakes. It contains no answers, no detailed history, no interests and no PIN. It is encrypted (AES-256) with the sharing code; a 4-digit code slows down someone who has the file without stopping them, so keep the file between the student and their tutor.

## 5. Privacy
- No Internet connection, no account, no ads, no analytics.
- The database is encrypted (AES-256) with a key kept in the phone's secure keystore.
- Early profiles record no data.
- Read-aloud uses the voice installed on the phone, offline.

## 6. Troubleshooting
- "Wrong PIN or damaged file": check the PIN that was set **when the backup was made**.
- "Wrong code or damaged file" when importing a `.omniprogress`: ask the student for the sharing code again, or for a new file.
- No more activities today: the daily limit has been reached; change it in the profile.
- Report any wrong content to the pilot organizer with the concept name shown.
