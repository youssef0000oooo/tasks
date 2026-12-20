#!/bin/bash
# Run inside apk/ after `npx cap add android`. Adds permissions, icons and the version number.
set -e
VC="${1:-1}"
M=android/app/src/main/AndroidManifest.xml
RES=android/app/src/main/res

# Permissions for reminders (notifications, exact alarms, survive reboot)
sed -i 's#<application#<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />\n    <uses-permission android:name="android.permission.USE_EXACT_ALARM" />\n    <uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM" />\n    <uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />\n    <uses-permission android:name="android.permission.VIBRATE" />\n    <application#' "$M"

# Version: must grow with every build so a new APK installs over the old one
G=android/app/build.gradle
[ -f android/app/build.gradle.kts ] && G=android/app/build.gradle.kts
sed -i -E "s/(versionCode[ =]+)[0-9]+/\1$VC/; s/(versionName[ =]+)\"[^\"]*\"/\1\"1.$VC\"/" "$G"
grep -nE "versionCode|versionName" "$G" || true

# Status-bar icon for notifications
mkdir -p $RES/drawable
cp res/ic_stat_tasks.png $RES/drawable/ic_stat_tasks.png

# App icon from our own icon
IM=$(command -v magick || command -v convert || true)
if [ -n "$IM" ]; then
  for pair in mdpi:48 hdpi:72 xhdpi:96 xxhdpi:144 xxxhdpi:192; do
    d=${pair%%:*}; s=${pair##*:}; mkdir -p $RES/mipmap-$d
    for n in ic_launcher ic_launcher_round; do $IM ../icon-512.png -resize ${s}x${s} $RES/mipmap-$d/$n.png; done
  done
  rm -rf $RES/mipmap-anydpi-v26 $RES/mipmap-anydpi-v33
else
  echo "ImageMagick not found: keeping default app icon"
fi
echo "customize done"
