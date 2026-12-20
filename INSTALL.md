# Tasks app: two ways to run it

The same code is published two ways. Every `git push` to the `tasks` repository updates BOTH.

| | Android app (use this daily) | Website version (use this to test/debug) |
|---|---|---|
| Address | https://github.com/youssef0000oooo/tasks/releases/download/latest/Tasks.apk | https://youssef0000oooo.github.io/tasks/ |
| Reminders when closed | Yes (real notifications) | No (only while the page is open) |
| NVIDIA AI direct | Yes | Needs a relay |
| Updates | Download + install the new APK (takes ~3 min after a change) | Instant on next open |

**The two keep SEPARATE data.** Use the website for experiments, the APK for real tasks.
To move tasks between them: AI tab -> Export backup in one, Import backup in the other.

## Install the Android app
1. On the phone open the APK link above in Chrome. Download `Tasks.apk`.
2. Open the file. Android asks to allow installs from this source: allow it for Chrome.
   Play Protect may say "unknown developer": tap **Install anyway** (it is your own app).
3. Open Tasks. Allow **notifications**. If Android asks about **Alarms & reminders**, allow it (needed for exact times).
4. AI tab -> **Send test notification**, then close the app and wait 5 seconds.

If reminders arrive late or not at all, the phone's battery saver is killing the app:
Settings -> Apps -> Tasks -> Battery -> **No restrictions** (Xiaomi/Huawei/Oppo/Samsung: also enable Autostart / "Never sleeping apps").

## Update the Android app
Download the APK link again and install it over the old one. Your data stays, because every build is signed with the same key.
The signing key backup is in `C:\Users\youss\TasksPhone-signing-key`. KEEP IT PRIVATE. If it is lost, updates can no longer install over the old app (you would have to uninstall, losing the data: export a backup first).

## How a change reaches the phone
Edit the files -> push to GitHub -> GitHub builds the APK (about 3 minutes) -> new `Tasks.apk` at the link above.
Progress: https://github.com/youssef0000oooo/tasks/actions

## The website version
Open https://youssef0000oooo.github.io/tasks/ in Chrome (menu -> Install app). Test on a laptop first with `node serve.js` then http://localhost:8080

## AI chat
AI tab -> Settings -> pick a service, type the model name, paste your key (stays on the phone).
Free options: Groq, OpenRouter (models ending in :free), Gemini. NVIDIA works directly in the Android app; the website needs NVIDIA-RELAY.md.
