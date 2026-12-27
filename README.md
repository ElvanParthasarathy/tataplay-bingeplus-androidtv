# Tata Play Binge+ (`usw4026tat`) → Clean Android TV Box

Complete, reversible guide, debloat list, RAM report, ADB enabler source, and copy-paste **Antigravity / AI Agent prompt** for turning a **Tata Sky / Tata Play Binge+** set-top box (**Technicolor `usw4026tat`**, Android 11 / SDK 30) into a fast, clean Android TV box running **[Iyal TV Home](https://github.com/ElvanParthasarathy/Nyekil-TV-Home)**.

> [!IMPORTANT]
> **Disable only — never uninstall, never root, never flash.** Every change in this repository uses `pm disable-user --user 0` and can be undone with [`debloat/restore.ps1`](debloat/restore.ps1).

---

## Target Hardware

| Field | Value |
|---|---|
| Model | Tata Sky Binge Plus (Tata Play Binge+) |
| Manufacturer / Board | Technicolor / `usw4026tat` |
| OS / SDK | Android 11 (API 30) |
| Build | `RTT4.240808.001` |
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

### 1. Enable ADB (OEM-locked USB Debugging)
The standard **USB debugging** toggle inside Developer Options is greyed out by Technicolor firmware. This repo includes the MIT-licensed source of **[Tatasky_Binge_ADB_Enabler](https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler)** in [`adb-enabler/`](adb-enabler/) (no prebuilt binary committed — build from source or download from upstream releases).

> [!WARNING]
> - **Do NOT touch the greyed-out USB debugging switch** once ADB is enabled.
> - **Do NOT disable `tv.accedo.studio.paytv.tatasky` BEFORE enabling ADB** (the ADB enabler trigger relies on the OEM IPC gateway while the operator launcher is still enabled).
> - **Switch `Change USB Mode` to `Client`** in *Settings → Device Preferences → Developer Options* before plugging in the USB-A male-to-male cable.

Quick steps (full details in [`adb-enabler/Installation.md`](adb-enabler/Installation.md)):
1. Copy the built/downloaded `TataPlayAdbTrigger.apk` to a USB drive and sideload it while USB mode is **Host**.
2. Build **7 times** in *Settings → Device Preferences → About* to unlock **Developer Options**.
3. Set **Change USB Mode** → **Client**.
4. Open **Tata Sky ADB Enabler** → select **1. Force ADB ON** → confirm `SYSTEM ADB: ENABLED (1)`.
5. Connect PC via USB-A male-to-male cable, run `adb devices`, approve the RSA prompt, then optionally enable TCP/IP debugging on your local LAN:
   ```powershell
   adb tcpip 5555
   adb connect <tv-ip>:5555
   ```
   *(Remember to disable ADB when finished — port 5555 is plaintext.)*

### 2. Back up & Install Iyal TV Home FIRST (Home Guard)
Clone and build **[Nyekil-TV-Home](https://github.com/ElvanParthasarathy/Nyekil-TV-Home)** with `-PgoogleAccountsEnabled=true`:
```powershell
$env:JAVA_HOME = 'C:\Program Files\Android\Android Studio\jbr'
Push-Location launcher
.\gradlew.bat --no-daemon -PgoogleAccountsEnabled=true assembleRelease
Pop-Location
adb -s <tv-ip>:5555 install -r launcher/app/build/outputs/apk/release/app-release.apk
adb -s <tv-ip>:5555 shell cmd package set-home-activity com.iyal.tv.launcher/.MainActivity
```
Confirm `com.iyal.tv.launcher` opens on **Home** before disabling the Tata Play launcher.

### 3. Debloat (33 packages disabled, 0 uninstalled)
Run [`debloat/apply.ps1`](debloat/apply.ps1) to apply [`debloat/disabled-packages.txt`](debloat/disabled-packages.txt) (30 packages disabled + 3 already disabled by default on stock firmware).

**Intentionally KEPT enabled (do not disable):**
- `com.uei.uas.tataskyhybrid` — IR remote TV power/volume control
- `com.tataplay.adbtrigger` — ADB enabler utility
- `com.technicolor.tv.settings.device.adbenabler` — Technicolor ADB settings helper
- `com.google.android.tungsten.setupwraith` — **owns saved Wi-Fi networks** on this firmware (disabling it drops Wi-Fi & ADB)
- Play Store, Play Services, Gboard, Bluetooth, Android TV Settings, core Android packages

### 4. Optional AdGuard Private DNS (ad/tracker blocking)
```powershell
adb -s <tv-ip>:5555 shell settings put global private_dns_mode hostname
adb -s <tv-ip>:5555 shell settings put global private_dns_specifier dns.adguard-dns.com
```
To undo:
```powershell
adb -s <tv-ip>:5555 shell settings put global private_dns_mode opportunistic
```

### 5. Restore Everything
```powershell
.\debloat\restore.ps1 -Device <tv-ip>:5555
```

---

## RAM Report
See [`RAM-REPORT.md`](RAM-REPORT.md) for full `dumpsys meminfo` and `/proc/meminfo` measurements:
- **Total RAM:** `1,554,952 kB` (~1.52 GB)
- **Available RAM (`MemAvailable`):** `531,696 kB` (~519 MB)
- **Free RAM (`dumpsys meminfo`):** `734,922K` (including cached PSS + kernel cache)
- **Iyal TV Home (`com.iyal.tv.launcher`):** `~43.6 MB` PSS at rest after clean boot (`1` Activity); `~69.5 MB` PSS during active multi-screen navigation (`3` Activities, `103 KB` SwapPss)
- **Tata Play / Accedo / OTA processes:** `0` active app processes after reboot (6 disabled system APKs retain empty persistent shells)

---

## Antigravity / AI Agent Prompt
Paste [`PROMPT.md`](PROMPT.md) directly into Antigravity (or any coding agent with ADB access) to reproduce this exact conversion step by step.

---

## Repository Contents

```text
├── README.md
├── PROMPT.md                         # Copy-paste Antigravity / AI agent setup prompt
├── RAM-REPORT.md                     # Measured RAM breakdown on usw4026tat
├── debloat/
│   ├── disabled-packages.txt         # 33 disabled packages (grouped, commented)
│   ├── apply.ps1                     # Safe one-by-one pm disable-user script (with Home guard)
│   └── restore.ps1                   # Undo script (pm enable)
├── adb-enabler/                      # MIT source from GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler
├── screenshots/                      # 10 verified clean screenshots (no PII)
└── LICENSE                           # MIT
```

## Credits & Disclaimer
- **ADB Enabler (`adb-enabler/`):** MIT-licensed source from [GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler](https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler) — license retained in [`adb-enabler/LICENSE`](adb-enabler/LICENSE). Prebuilt APK is intentionally excluded; build from source using `python3 adb-enabler/app/compile_and_package.py` or download from upstream releases.
- **Launcher:** [ElvanParthasarathy/Nyekil-TV-Home](https://github.com/ElvanParthasarathy/Nyekil-TV-Home) (`com.iyal.tv.launcher`).
- Independent community project, not affiliated with Tata Play / Tata Sky, Technicolor, or Google. Use only on hardware you own.
