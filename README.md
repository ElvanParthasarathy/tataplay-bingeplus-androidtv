# Turn Tata Play / Tata Sky Binge+ (`usw4026tat`) into a Clean, Fast Android TV Box

[![Device](https://img.shields.io/badge/Device-Technicolor%20usw4026tat-blue)](#target-hardware)
[![Android](https://img.shields.io/badge/Android-11%20(API%2030)-3DDC84)](#target-hardware)
[![Root](https://img.shields.io/badge/Root-Not%20Required-success)](#step-by-step-guide)
[![Reversible](https://img.shields.io/badge/Changes-100%25%20Reversible-brightgreen)](#5-restore-everything)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Complete, **no-root**, **100% reversible** guide to turn an unused or locked **Tata Sky / Tata Play Binge+** set-top box (**Technicolor `usw4026tat`**, Android 11 / API 30) into a fast, ad-free, debloated Android TV box — **no recharge popup, no Tata Play bloat, no forced OTA updates**, with the greyed-out **USB debugging (ADB)** unlocked, **[Iyal TV Home](https://github.com/ElvanParthasarathy/Nyekil-TV-Home)** as default launcher, AdGuard Private DNS, measured RAM report, screenshots, and a copy-paste **[Antigravity / AI Agent prompt](PROMPT.md)**.

> [!TIP]
> **First-time setup? Grab the ADB Enabler APK right here:**
> - **Direct APK in this repo:** [`adb-enabler/TataPlayAdbTrigger.apk`](adb-enabler/TataPlayAdbTrigger.apk) *(~25 KB, MIT-licensed)*
> - **GitHub Releases:** [Download from Releases](../../releases)
> - **SHA-256:** `a7bf925983379691b5db39a578aa99a343cc8ed2478978c84d3f83bce067e65b`
> - **Full credit:** Unmodified upstream app by **[GhostInTheRepo-exe / Tatasky_Binge_ADB_Enabler](https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler)** (MIT License — see [`CREDITS.md`](CREDITS.md) and [`adb-enabler/LICENSE`](adb-enabler/LICENSE)). Full source is included in [`adb-enabler/app/`](adb-enabler/app/).

---

## Why Use This?

| Problem on Stock Tata Play Binge+ | After This Guide |
|---|---|
| Constant **"Recharge to continue"** popup blocking the box | Disabled (`tv.accedo.studio.paytv.tatasky` + `blockservice`) |
| **USB debugging** toggle greyed out in Developer Options | Unlocked cleanly via MIT-licensed `TataPlayAdbTrigger.apk` |
| Heavy operator launcher + telemetry + OTA updaters | **33 packages disabled** (`0` uninstalled, `0` active Tata Play/OTA processes) |
| Risk of forced OTA breaking your setup | `com.technicolor.ota`, `com.technicolor.checkota`, `tv.accedo.paytv.updater` disabled |
| Hidden Android 11 **Special app access** menus | Exposed directly inside Iyal TV Home → **Special access** |
| Slow box with `~1.5 GB` RAM | **`531 MB` MemAvailable** (`~43.6 MB` launcher PSS at rest) |
| Ads & trackers across apps | Optional **AdGuard Private DNS** (`dns.adguard-dns.com`) |
| Worried about bricking? | **Zero root, zero uninstalls** — undo anytime with [`debloat/restore.ps1`](debloat/restore.ps1) |

---

## Target Hardware

| Field | Value |
|---|---|
| Model | Tata Sky Binge Plus / Tata Play Binge+ |
| Manufacturer / Board | Technicolor / `usw4026tat` |
| OS / SDK | Android 11 (API 30) |
| Tested Build | `RTT4.240808.001` |
| CPU ABI | `armeabi-v7a` |
| Total RAM | `1,554,952 kB` (~1.52 GB) |
| Encryption (`ro.crypto.state`) | `unsupported` |

---

## Screenshots (After Setup)

| Screen | Preview |
|---|---|
| **Home (Tamil)** — clean baseline clock `4:26 · திங்., 28 டிச.` | ![Home Tamil](screenshots/home-tamil.png) |
| **Home (Thamizh / `ta-Latn`)** — `4:29 · Thingal, 28 Dec` | ![Home Thamizh](screenshots/home-thamizh.png) |
| **Settings Grid (Tamil)** — 5×2 including hidden `சிறப்பு அணுகல்` | ![Settings Tamil](screenshots/settings-grid-tamil.png) |
| **Settings Grid (Thamizh)** — auto-generated Tolkappiyam phonetic transliteration | ![Settings Thamizh](screenshots/settings-grid-thamizh.png) |
| **Language Picker** — System, தமிழ், Thamizh, English | ![Language Picker](screenshots/language-picker.png) |
| **Hidden Special Access** — overlay, unknown apps, usage, notification, PIP, all files, default Home, captions, default volume | ![Special Access](screenshots/special-access.png) |
| **Profiles Pane** — centered avatars, edit pencil, `தன்னுரு சேர்` | ![Profiles Pane](screenshots/profiles-pane.png) |
| **Profile Editor** — pure Tamil `கைவிடு` / `சேமி` | ![Profile Edit](screenshots/profile-edit.png) |
| **Wi-Fi Context Shelf** — English `Wi-Fi` acronym + `பிணைய அமைப்புகள்` | ![Wi-Fi Shelf](screenshots/wifi-shelf.png) |
| **YouTube Context Shelf (`ta-Latn`)** — `Indru, 2:30` | ![YouTube Shelf](screenshots/youtube-shelf-thamizh.png) |

---

## Step-by-Step Guide

### 1. Unlock Greyed-Out USB Debugging (ADB)
Technicolor locks the **USB debugging** switch in Developer Options. Use the MIT-licensed **[`adb-enabler/TataPlayAdbTrigger.apk`](adb-enabler/TataPlayAdbTrigger.apk)** (credited to **[GhostInTheRepo-exe](https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler)**) to enable ADB cleanly without root.

> [!WARNING]
> - **Do NOT touch the greyed-out USB debugging switch** once ADB is enabled.
> - **Do NOT disable `tv.accedo.studio.paytv.tatasky` BEFORE enabling ADB** — `TataPlayAdbTrigger` relies on the OEM IPC gateway while the operator launcher is still enabled.
> - **Switch `Change USB Mode` to `Client`** in *Settings → Device Preferences → Developer Options* before plugging in your USB-A male-to-male cable.

Quick steps (full details in [`adb-enabler/Installation.md`](adb-enabler/Installation.md)):
1. Copy [`adb-enabler/TataPlayAdbTrigger.apk`](adb-enabler/TataPlayAdbTrigger.apk) (SHA-256: `a7bf925983379691b5db39a578aa99a343cc8ed2478978c84d3f83bce067e65b`) onto a USB drive and sideload it while USB mode is **Host**. *(Or build from source: `python3 adb-enabler/app/compile_and_package.py`.)*
2. Click **Build** **7 times** in *Settings → Device Preferences → About* to unlock **Developer Options**.
3. Open **Developer Options** → **Change USB Mode** → **Client**.
4. Launch **Tata Sky ADB Enabler** → click **1. Force ADB ON** → verify `SYSTEM ADB: ENABLED (1)`.
5. Connect your PC via a **USB-A male-to-male data cable**, run `adb devices`, approve the RSA prompt, then optionally connect over Wi-Fi on your LAN:
   ```powershell
   adb tcpip 5555
   adb connect <tv-ip>:5555
   ```
   *(Turn off network ADB when done — port 5555 is plaintext.)*

### 2. Install Iyal TV Home FIRST (Home Guard)
Clone and build **[Nyekil-TV-Home](https://github.com/ElvanParthasarathy/Nyekil-TV-Home)** with `-PgoogleAccountsEnabled=true`:
```powershell
$env:JAVA_HOME = 'C:\Program Files\Android\Android Studio\jbr'
Push-Location launcher
.\gradlew.bat --no-daemon -PgoogleAccountsEnabled=true assembleRelease
Pop-Location
adb -s <tv-ip>:5555 install -r launcher/app/build/outputs/apk/release/app-release.apk
adb -s <tv-ip>:5555 shell cmd package set-home-activity com.iyal.tv.launcher/.MainActivity
```
Press **Home** and confirm `com.iyal.tv.launcher` opens before disabling Tata Play Home.

### 3. Debloat (33 packages disabled, 0 uninstalled)
Run [`debloat/apply.ps1`](debloat/apply.ps1) to apply [`debloat/disabled-packages.txt`](debloat/disabled-packages.txt) (`30` newly disabled + `3` already disabled by default on stock firmware).

**Kept enabled on purpose (do NOT disable):**
- `com.uei.uas.tataskyhybrid` — IR remote TV power & volume control
- `com.tataplay.adbtrigger` — ADB enabler utility
- `com.technicolor.tv.settings.device.adbenabler` — OEM ADB settings helper
- `com.google.android.tungsten.setupwraith` — **owns saved Wi-Fi networks** on this firmware (disabling it drops Wi-Fi & ADB)
- Play Store, Play Services, Gboard, Bluetooth, Android TV Settings, and all Android core packages

### 4. Optional AdGuard Private DNS (ad & tracker blocking)
```powershell
adb -s <tv-ip>:5555 shell settings put global private_dns_mode hostname
adb -s <tv-ip>:5555 shell settings put global private_dns_specifier dns.adguard-dns.com
```
Undo:
```powershell
adb -s <tv-ip>:5555 shell settings put global private_dns_mode opportunistic
```

### 5. Restore Everything
```powershell
.\debloat\restore.ps1 -Device <tv-ip>:5555
```

---

## Use with Antigravity (One-Prompt Automation)
Open **[`PROMPT.md`](PROMPT.md)** and paste the full prompt into Antigravity (or any coding agent with ADB access) to automate backup, Home installation, debloating, DNS, and verification safely.

---

## RAM Report
Full measurements in **[`RAM-REPORT.md`](RAM-REPORT.md)**:
- **Total RAM:** `1,554,952 kB` (~1.52 GB)
- **Available RAM (`MemAvailable`):** **`531,696 kB`** (~519 MB)
- **Free RAM (`dumpsys meminfo`):** **`734,922K`** (cached PSS + kernel cache + free)
- **Iyal TV Home (`com.iyal.tv.launcher`):** **`~43.6 MB` PSS** at rest after boot (`1` Activity); **`69,468 KB` PSS** during active multi-screen navigation (`3` Activities, `103 KB` SwapPss)
- **Active Tata Play / Accedo / OTA app processes:** **`0`**

---

## FAQ (Common Searches)

<details>
<summary><b>How do I enable USB debugging on Tata Play / Tata Sky Binge+ when the toggle is greyed out?</b></summary>
Sideload <a href="adb-enabler/TataPlayAdbTrigger.apk"><code>adb-enabler/TataPlayAdbTrigger.apk</code></a> (by <a href="https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler">GhostInTheRepo-exe</a>, MIT), switch <b>Change USB Mode</b> to <b>Client</b> in Developer Options, open the app, and choose <b>1. Force ADB ON</b>.
</details>

<details>
<summary><b>Can I remove the Tata Play "Recharge to continue" popup without root?</b></summary>
Yes — install and confirm a replacement Home launcher first, then run <code>debloat/apply.ps1</code>, which disables <code>tv.accedo.studio.paytv.tatasky</code> and <code>tv.accedo.studio.paytv.tatasky.blockservice</code> with <code>pm disable-user --user 0</code>.
</details>

<details>
<summary><b>Will Tata Play push an OTA update and undo everything?</b></summary>
<code>com.technicolor.ota</code>, <code>com.technicolor.checkota</code>, and <code>tv.accedo.paytv.updater</code> are all disabled in <code>debloat/disabled-packages.txt</code> and remain disabled after reboot.
</details>

<details>
<summary><b>Does the IR remote still control my TV power and volume?</b></summary>
Yes — <code>com.uei.uas.tataskyhybrid</code> is kept enabled specifically so IR remote TV control keeps working.
</details>

<details>
<summary><b>Is it safe and reversible?</b></summary>
Yes — zero packages are uninstalled, nothing is rooted, and nothing is flashed. Running <code>debloat/restore.ps1</code> re-enables every package we disabled.
</details>

---

## Repository Contents

```text
├── README.md
├── CREDITS.md                        # Full upstream attribution & checksums
├── PROMPT.md                         # Copy-paste Antigravity / AI agent setup prompt
├── RAM-REPORT.md                     # Measured RAM breakdown on usw4026tat
├── adb-enabler/                      # MIT source + verified TataPlayAdbTrigger.apk (by GhostInTheRepo-exe)
├── debloat/
│   ├── disabled-packages.txt         # 33 disabled packages (grouped, commented)
│   ├── apply.ps1                     # Safe one-by-one pm disable-user script (with Home guard)
│   └── restore.ps1                   # Undo script (pm enable)
├── screenshots/                      # 10 verified clean screenshots (no PII)
└── LICENSE                           # MIT
```

## Credits & Disclaimer
- **ADB Enabler (`adb-enabler/`):** Full credit to **[GhostInTheRepo-exe](https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler)** (MIT License, preserved in [`adb-enabler/LICENSE`](adb-enabler/LICENSE)). See [`CREDITS.md`](CREDITS.md).
- **Launcher:** **[ElvanParthasarathy/Nyekil-TV-Home](https://github.com/ElvanParthasarathy/Nyekil-TV-Home)** (`com.iyal.tv.launcher`).
- Independent community project, not affiliated with Tata Play / Tata Sky, Technicolor, or Google. Use only on hardware you own. If this guide helped revive your box, **star the repo** so others searching for it can find it!
