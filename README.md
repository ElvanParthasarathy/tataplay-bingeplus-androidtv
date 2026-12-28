# Tata Play Binge+ / Tata Sky Binge+ (`usw4026tat`) to Android TV Box — ADB, Debloat & Custom Launcher Guide

[![Device](https://img.shields.io/badge/Device-Technicolor%20usw4026tat-blue)](#target-hardware)
[![Android](https://img.shields.io/badge/Android-11%20(API%2030)-3DDC84)](#target-hardware)
[![Root](https://img.shields.io/badge/Root-Not%20Required-success)](#how-to-enable-usb-debugging-on-tata-play-binge-plus)
[![Reversible](https://img.shields.io/badge/Changes-100%25%20Reversible-brightgreen)](#restore-tata-play-binge-plus-to-stock)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Turn any **Tata Play Binge+** or **Tata Sky Binge+** set-top box (**Technicolor `usw4026tat`**, Android 11 / API 30) into a clean, fast, debloated **Android TV box** — **no root, no flashing, 100% reversible**.

This guide covers everything people search for on `usw4026tat`:
- **Unlock greyed-out USB debugging (ADB)** using the included MIT-licensed `TataPlayAdbTrigger.apk`
- **Remove the Tata Play "Recharge to continue" popup** without root
- **Disable 33 bloatware, telemetry, and OTA update packages** (`pm disable-user --user 0`, `0` uninstalled)
- **Install a fast custom launcher** ([Iyal TV Home](https://github.com/ElvanParthasarathy/Nyekil-TV-Home)) with hidden Android 11 **Special access** settings built in
- **Block ads & trackers** with optional AdGuard Private DNS (`dns.adguard-dns.com`)
- **Full RAM report**, clean screenshots, and a copy-paste **[Antigravity / AI Agent prompt](PROMPT.md)**

> [!TIP]
> **Step 0 — Download the ADB Enabler APK (unlocks greyed-out USB debugging):**
> - **Direct APK in this repo:** [`adb-enabler/TataPlayAdbTrigger.apk`](adb-enabler/TataPlayAdbTrigger.apk) *(24,979 bytes, MIT License)*
> - **GitHub Release:** [Download `v1.0` from Releases](../../releases/tag/v1.0)
> - **SHA-256:** `a7bf925983379691b5db39a578aa99a343cc8ed2478978c84d3f83bce067e65b`
> - **Credit:** Unmodified upstream utility by **[GhostInTheRepo-exe / Tatasky_Binge_ADB_Enabler](https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler)** (MIT License — see [`CREDITS.md`](CREDITS.md) and [`adb-enabler/LICENSE`](adb-enabler/LICENSE)). Full source code is in [`adb-enabler/app/`](adb-enabler/app/).

---

## Before vs After

| Issue on Stock Tata Play / Tata Sky Binge+ | Result After This Guide |
|---|---|
| **"Recharge to continue"** popup blocking the screen | Removed (`tv.accedo.studio.paytv.tatasky` + `blockservice` disabled) |
| **USB debugging** toggle greyed out in Developer Options | Unlocked cleanly via `TataPlayAdbTrigger.apk` |
| Operator launcher, telemetry & forced OTA updates | **33 packages disabled** (`0` uninstalled, `0` active Tata Play/OTA processes) |
| OTA updates risking breakage | `com.technicolor.ota`, `com.technicolor.checkota`, `tv.accedo.paytv.updater` disabled |
| Hidden Android 11 **Special app access** screens | Accessible directly inside **Settings → Special access** |
| Tight `1.5 GB` RAM box | **`531 MB` MemAvailable** (`~43.6 MB` launcher PSS at rest) |
| Network ads & trackers | Optional **AdGuard Private DNS** (`dns.adguard-dns.com`) |
| Risk of bricking | **Zero root, zero uninstalls** — undo anytime via [`debloat/restore.ps1`](debloat/restore.ps1) |

---

## Target Hardware

| Field | Value |
|---|---|
| Model | Tata Sky Binge Plus / Tata Play Binge+ |
| Manufacturer / Board | Technicolor / `usw4026tat` |
| OS / SDK | Android 11 (API 30) |
| Tested Firmware Build | `RTT4.240808.001` |
| CPU ABI | `armeabi-v7a` |
| Total RAM | `1,554,952 kB` (~1.52 GB) |
| Encryption (`ro.crypto.state`) | `unsupported` |

---

## Screenshots

| Screen | Preview |
|---|---|
| **Home Screen** — clean Android TV layout, pinned apps, My Apps & Get More Apps | ![Tata Play Binge+ clean Android TV Home screen](screenshots/home.png) |
| **More Apps Shelf** — Kodi, Play Store, Send Files to TV, USB Mounter | ![Tata Play Binge+ More Apps shelf on Android 11](screenshots/more-apps.png) |
| **Settings Grid** — Network, System, Profiles, Apps, Sound, Button Remapper, Language, Update, About, Special access | ![Tata Play Binge+ custom Android TV Settings grid](screenshots/settings-grid.png) |
| **Hidden Special Access** — Display over other apps, Install unknown apps, Usage, Notification, PIP, All files, Default Home, Captions, Default volume | ![Hidden Android 11 Special access settings on usw4026tat](screenshots/special-access-en.png) |
| **Wi-Fi Quick Shelf** — instant Network settings shortcut | ![Wi-Fi context shelf on Tata Play Binge+ Android TV](screenshots/wifi-settings-en.png) |
| **App Context Shelf** — App info & last-opened timestamp | ![YouTube app context shelf with last opened time](screenshots/youtube-shelf.png) |
| **Profiles Switcher** — local household profiles with edit shortcut | ![Profiles switcher on Tata Play Binge+ Android TV](screenshots/profiles-switcher-en.png) |
| **Edit Profile** — rename and customize avatars locally | ![Edit profile screen on Iyal TV Home](screenshots/profile-editor-en.png) |
| **Profile Icon Picker** — avatars and gradient colors | ![Avatar icon picker on Android TV launcher](screenshots/profile-icon.png) |
| **Home Language Picker** — available launcher languages | ![Home language selector showing System default, Tamil, Thamizh, English](screenshots/language-selector-en.png) |

*Available launcher languages: English, System default, Tamil, Thamizh, plus inherited locales from the launcher repository.*

---

## How to Enable USB Debugging on Tata Play Binge Plus

Technicolor disables the standard **USB debugging** toggle inside Developer Options. Use the MIT-licensed **[`adb-enabler/TataPlayAdbTrigger.apk`](adb-enabler/TataPlayAdbTrigger.apk)** (credited to **[GhostInTheRepo-exe](https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler)**) to enable ADB cleanly without root.

> [!WARNING]
> - **Do NOT touch the greyed-out USB debugging switch** once ADB is enabled.
> - **Do NOT disable `tv.accedo.studio.paytv.tatasky` BEFORE enabling ADB** — `TataPlayAdbTrigger` relies on the OEM IPC gateway while the operator launcher is still enabled.
> - **Switch `Change USB Mode` to `Client`** in *Settings → Device Preferences → Developer Options* before plugging in your USB-A male-to-male cable.

Steps (full details in [`adb-enabler/Installation.md`](adb-enabler/Installation.md)):
1. Copy [`adb-enabler/TataPlayAdbTrigger.apk`](adb-enabler/TataPlayAdbTrigger.apk) (SHA-256: `a7bf925983379691b5db39a578aa99a343cc8ed2478978c84d3f83bce067e65b`) to a USB flash drive and sideload it while USB mode is **Host**. *(Or build from source: `python3 adb-enabler/app/compile_and_package.py`.)*
2. Go to *Settings → Device Preferences → About* and click **Build** **7 times** to unlock **Developer Options**.
3. Open **Developer Options** → **Change USB Mode** → **Client**.
4. Open **Tata Sky ADB Enabler** → select **1. Force ADB ON** → verify `SYSTEM ADB: ENABLED (1)`.
5. Connect your PC using a **USB-A male-to-male data cable**, run `adb devices`, approve the RSA prompt, then optionally connect over Wi-Fi on your local network:
   ```powershell
   adb tcpip 5555
   adb connect <tv-ip>:5555
   ```
   *(Disable network ADB when finished — port 5555 is plaintext.)*

---

## Install Replacement Home Launcher FIRST (Home Guard)

Clone and build **[Nyekil-TV-Home](https://github.com/ElvanParthasarathy/Nyekil-TV-Home)** with `-PgoogleAccountsEnabled=false`:
```powershell
$env:JAVA_HOME = 'C:\Program Files\Android\Android Studio\jbr'
Push-Location launcher
.\gradlew.bat --no-daemon -PgoogleAccountsEnabled=false testReleaseUnitTest lintRelease assembleRelease
Pop-Location
adb -s <tv-ip>:5555 install -r launcher/app/build/outputs/apk/release/app-release.apk
adb -s <tv-ip>:5555 shell cmd package set-home-activity com.iyal.tv.launcher/.MainActivity
```
On a fresh installation, create the first local profile. Updates preserve existing profiles. Press **Home** and verify `com.iyal.tv.launcher` opens before disabling the Tata Play launcher.

---

## Technicolor `usw4026tat` Debloat List (Remove Recharge Popup & Disable OTA Updates)

Run [`debloat/apply.ps1`](debloat/apply.ps1) to apply [`debloat/disabled-packages.txt`](debloat/disabled-packages.txt) (`30` newly disabled + `3` disabled by default on stock firmware = `33` total disabled, `0` uninstalled).

**Kept enabled on purpose (do NOT disable):**
- `com.uei.uas.tataskyhybrid` — IR remote TV power & volume control
- `com.tataplay.adbtrigger` — ADB enabler utility
- `com.technicolor.tv.settings.device.adbenabler` — OEM ADB settings helper
- `com.google.android.tungsten.setupwraith` — **owns saved Wi-Fi networks** on this firmware (disabling it drops Wi-Fi & ADB)
- Play Store, Play Services, Gboard, Bluetooth, Android TV Settings, and all Android core packages

---

## Optional AdGuard Private DNS (Ad & Tracker Blocking)
```powershell
adb -s <tv-ip>:5555 shell settings put global private_dns_mode hostname
adb -s <tv-ip>:5555 shell settings put global private_dns_specifier dns.adguard-dns.com
```
Undo:
```powershell
adb -s <tv-ip>:5555 shell settings put global private_dns_mode opportunistic
```

---

## Restore Tata Play Binge Plus to Stock
```powershell
.\debloat\restore.ps1 -Device <tv-ip>:5555
```

---

## Use with Antigravity (Copy-Paste AI Setup Prompt)
Open **[`PROMPT.md`](PROMPT.md)** and paste it directly into Antigravity (or any coding agent with ADB access) to run backup, launcher setup, debloating, DNS, and verification safely.

---

## Performance on Tata Play Binge+

We kept the 1080p interface and all three animation scales at 0.5×. To diagnose menu lag, compare Android Settings with and without screen mirroring. If scrcpy is your only remote, arrange another control method first.

With mirroring closed, the updated Iyal TV Home reduced rapid navigation jank from **50.3% to 36.6%** across six runs per build. Jank for isolated presses rose from **31.9% to 35.8%**. [See the test method, frame times and limitations](RAM-REPORT.md#navigation-tests-on-android-11).

For four cameras, [Onizhal](https://github.com/ElvanParthasarathy/Onizhal) uses hardware video for the focused camera and JPEG snapshots for the other tiles on this box. Each camera needs a compatible snapshot endpoint for previews.

## RAM Report
See **[`RAM-REPORT.md`](RAM-REPORT.md)** for full `dumpsys meminfo` and `/proc/meminfo` measurements:
- **Total RAM:** `1,554,952 kB` (~1.52 GB)
- **Available RAM (`MemAvailable`):** **`531,696 kB`** (~519 MB)
- **Free RAM (`dumpsys meminfo`):** **`734,922K`** (cached PSS + kernel cache + free)
- **Iyal TV Home (`com.iyal.tv.launcher`):** **`~43.6 MB` PSS** at rest after boot (`1` Activity); **`69,468 KB` PSS** during active navigation (`3` Activities, `103 KB` SwapPss)
- **Active Tata Play / Accedo / OTA app processes:** **`0`**

---

## Frequently Asked Questions

<details>
<summary><b>How do I enable USB debugging on Tata Play / Tata Sky Binge+ when it is greyed out?</b></summary>
Sideload <a href="adb-enabler/TataPlayAdbTrigger.apk"><code>adb-enabler/TataPlayAdbTrigger.apk</code></a> (by <a href="https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler">GhostInTheRepo-exe</a>, MIT), set <b>Change USB Mode</b> to <b>Client</b> in Developer Options, open the app, and select <b>1. Force ADB ON</b>.
</details>

<details>
<summary><b>How do I remove the Tata Play "Recharge to continue" popup without root?</b></summary>
Install and confirm a replacement Home launcher first, then run <code>debloat/apply.ps1</code>, which disables <code>tv.accedo.studio.paytv.tatasky</code> and <code>tv.accedo.studio.paytv.tatasky.blockservice</code> via <code>pm disable-user --user 0</code>.
</details>

<details>
<summary><b>Can I use Tata Play Binge+ as a normal Android TV box without recharge?</b></summary>
Yes — Play Store, YouTube, Netflix, Prime Video, Kodi, VLC, and sideloaded Android TV apps all continue working normally once the operator launcher and recharge popup are disabled.
</details>

<details>
<summary><b>Will Tata Play push an OTA update and break the setup?</b></summary>
<code>com.technicolor.ota</code>, <code>com.technicolor.checkota</code>, and <code>tv.accedo.paytv.updater</code> are all disabled in <code>debloat/disabled-packages.txt</code> and remain disabled after reboot.
</details>

<details>
<summary><b>Does the IR remote still control TV power and volume?</b></summary>
Yes — <code>com.uei.uas.tataskyhybrid</code> is kept enabled so IR remote TV control keeps working.
</details>

<details>
<summary><b>Where are the hidden "Display over other apps" and "Special app access" settings?</b></summary>
Stock Tata Play Settings hides the entire Special app access menu. Iyal TV Home adds a <b>Special access</b> tile exposing Overlay, Install unknown apps, Usage access, Notification access, Picture-in-picture, All files access, Default Home app, Captions, and Default volume.
</details>

<details>
<summary><b>Is this reversible?</b></summary>
Yes — zero packages are uninstalled, nothing is rooted, and nothing is flashed. Running <code>debloat/restore.ps1</code> re-enables every package we disabled.
</details>

---

## Repository Layout

```text
├── README.md
├── CREDITS.md                        # Upstream attribution & SHA-256 checksum
├── PROMPT.md                         # Copy-paste Antigravity / AI agent setup prompt
├── RAM-REPORT.md                     # Measured RAM breakdown on usw4026tat
├── adb-enabler/                      # MIT source + verified TataPlayAdbTrigger.apk (by GhostInTheRepo-exe)
├── debloat/
│   ├── disabled-packages.txt         # 33 disabled packages (grouped, commented)
│   ├── apply.ps1                     # Safe one-by-one pm disable-user script (with Home guard)
│   └── restore.ps1                   # Undo script (pm enable)
├── screenshots/                      # 10 clean English screenshots (no PII)
└── LICENSE                           # MIT
```

## Credits & Disclaimer
- **ADB Enabler (`adb-enabler/`):** Full credit to **[GhostInTheRepo-exe](https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler)** (MIT License, preserved in [`adb-enabler/LICENSE`](adb-enabler/LICENSE)). See [`CREDITS.md`](CREDITS.md).
- **Launcher:** **[ElvanParthasarathy/Nyekil-TV-Home](https://github.com/ElvanParthasarathy/Nyekil-TV-Home)** (`com.iyal.tv.launcher`).
- Independent community project, not affiliated with Tata Play / Tata Sky, Technicolor, or Google. Use only on hardware you own. If this guide helped revive your set-top box, **star the repository** so others searching for it can find it.
