# Antigravity Prompt — Convert Tata Play Binge+ (`usw4026tat`) to a Clean Android TV Box

Copy and paste the prompt below into Antigravity (or another coding agent) after connecting to your Tata Play Binge+ box over ADB.

---

```text
Convert my Tata Sky / Tata Play Binge+ Android TV set-top box (Technicolor usw4026tat, Android 11 / API 30, build RTT4.240808.001) into a fast, clean Android TV box running Iyal TV Home (com.iyal.tv.launcher), while keeping every change 100% reversible.

Repos
- Guide & debloat repo: https://github.com/ElvanParthasarathy/tataplay-bingeplus-androidtv
- Launcher repo: https://github.com/ElvanParthasarathy/Nyekil-TV-Home
- ADB enabler source (MIT, included in adb-enabler/): https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler

Hard safety rules (non-negotiable)
1. Disable only (`pm disable-user --user 0`, one package per call). NEVER run `pm uninstall`, never root, never flash.
2. Back up `pm list packages -f`, `pm list packages -d`, `getprop`, and `settings list global/secure/system` to a local `backup/` folder (git-ignored) before making any change.
3. NEVER toggle or turn off the greyed-out USB debugging switch inside Developer Options.
4. NEVER disable `tv.accedo.studio.paytv.tatasky` until AFTER ADB is enabled, verified, and `com.iyal.tv.launcher` is installed and confirmed as default Home (`dumpsys activity activities`).
5. Keep these packages ENABLED:
   - `com.uei.uas.tataskyhybrid` (IR remote TV control)
   - `com.tataplay.adbtrigger` (ADB enabler)
   - `com.technicolor.tv.settings.device.adbenabler` (OEM ADB helper)
   - `com.google.android.tungsten.setupwraith` (check `dumpsys wifi` for `cname=` first — it owns saved Wi-Fi networks; disabling it disconnects Wi-Fi & ADB)
   - Play Store, Play Services, Gboard, Bluetooth, Android TV Settings, and all Android core packages.
6. Never start factory/test/diagnostic packages.
7. Never commit serial numbers, Wi-Fi names, private IPs, account emails, or prebuilt APKs.

Step 1 — Verify ADB connection
- Confirm the box is connected (`adb devices`) with `ro.product.device=usw4026tat`.
- If ADB is not enabled yet, guide me through:
  a. Sideloading `TataPlayAdbTrigger.apk` (built from `adb-enabler/app/compile_and_package.py` or downloaded from upstream releases) while USB mode is Host.
  b. Unlocking Developer Options (Settings -> Device Preferences -> About -> click Build 7 times).
  c. Switching `Change USB Mode` to `Client`.
  d. Opening Tata Sky ADB Enabler -> `1. Force ADB ON` -> confirm `SYSTEM ADB: ENABLED (1)`.
  e. Connecting via USB-A male-to-male cable, running `adb devices`, approving RSA, then optionally `adb tcpip 5555`.

Step 2 — Back up current state
- Save package lists, disabled list, `getprop`, global/secure/system settings, and current Home activities into `backup/tatasky-before/`.
- Record baseline RAM using `dumpsys meminfo` and `cat /proc/meminfo`.

Step 3 — Build & install Iyal TV Home BEFORE disabling Tata Play Home
- On Windows PowerShell 5.1, set `JAVA_HOME` to Android Studio's JBR (`C:\Program Files\Android\Android Studio\jbr`).
- Build `Nyekil-TV-Home/launcher` with:
  `.\gradlew.bat --no-daemon -PgoogleAccountsEnabled=true testReleaseUnitTest lintRelease assembleRelease`
- Install via `adb -s <tv-ip>:5555 install -r launcher/app/build/outputs/apk/release/app-release.apk`.
- Set default Home: `adb -s <tv-ip>:5555 shell cmd package set-home-activity com.iyal.tv.launcher/.MainActivity`.
- Press Home and verify `mFocusedApp` shows `com.iyal.tv.launcher/.MainActivity`.
- Note: Iyal TV Home includes a `directBootAware="true"` black Jai boot splash (`BootHomeActivity`, priority `-1`) and a built-in **Special access** tile exposing hidden Android 11 settings (Display over other apps, Install unknown apps, Usage access, Notification access, Picture-in-picture, All files access, Default Home app, Captions, Default volume).

Step 4 — Debloat in small batches & verify
- Apply `debloat/disabled-packages.txt` using `debloat/apply.ps1` (disables Tata Play/Accedo launchers, recharge popups, KPI telemetry, OTA updaters, Technicolor DTV/CAS/diagnostic bloat, unused Google TV recommendations/games/music, calendar/contacts sync, and print spooler).
- Screenshot Home, Settings grid, Special access, Language picker (System / தமிழ் / Thamizh / English), and Profiles after applying.
- Reboot once, reconnect ADB, confirm all 33 packages remain disabled (`pm list packages -d`), confirm `com.iyal.tv.launcher` comes straight up as Home, and confirm zero `AndroidRuntime:E` crashes.

Step 5 — Configure AdGuard Private DNS (optional)
- Ask me first; if approved:
  - `adb -s <tv-ip>:5555 shell settings put global private_dns_mode hostname`
  - `adb -s <tv-ip>:5555 shell settings put global private_dns_specifier dns.adguard-dns.com`
- Verify DNS resolution (`ping -c 2 google.com`).

Step 6 — RAM report & restore verification
- Capture final `dumpsys meminfo`, `dumpsys meminfo <launcher-pid>`, and `cat /proc/meminfo`.
- Summarize before/after RAM, every disabled package, every kept package and why, and exact restore command (`debloat/restore.ps1`).
- Remind me to turn off network ADB (`5555`) when I no longer need remote debugging.
```
