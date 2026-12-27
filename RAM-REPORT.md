# RAM Report — Tata Play Binge+ (`usw4026tat`)

Measured over ADB on **Tata Sky Binge Plus** (`Technicolor usw4026tat`, Android 11 / API 30, `RTT4.240808.001`, `armeabi-v7a`) after debloating `33` packages (`30` newly disabled + `3` disabled on stock firmware) and setting **Iyal TV Home (`com.iyal.tv.launcher`)** as default Home with AdGuard Private DNS enabled.

---

## System Memory (`dumpsys meminfo` + `/proc/meminfo`)

| Metric | Value |
|---|---|
| `MemTotal` | `1,554,952 kB` (~1.52 GB) |
| `MemAvailable` | **`531,696 kB`** (~519 MB) |
| `MemFree` | `239,484 kB` |
| `Cached` | `479,680 kB` |
| `Free RAM` (`dumpsys meminfo`) | **`734,922K`** (`305,494K` cached PSS + `192,216K` cached kernel + `237,212K` free) |
| `Used RAM` (`dumpsys meminfo`) | `1,039,887K` (`867,871K` used PSS + `172,016K` kernel) |
| `ZRAM` | `130,516K` physical used for `360,492K` swap (`1,048,572K` total) |
| `Status` | `normal` |

---

## Iyal TV Home (`com.iyal.tv.launcher`)

| State | Total PSS | Notes |
|---|---|---|
| Clean boot, at rest | **`43,611 KB`** (~42.6 MB) | `1` Activity, `1` ViewRootImpl (`BootHomeActivity` GC'd cleanly) |
| Active session (after Settings / navigation) | **`69,468 KB`** (~67.8 MB) | `3` Activities, `3` ViewRootImpl, `331` Views, `103 KB` SwapPss |

Active-session breakdown (`dumpsys meminfo <pid>`):

| Category | PSS (KB) |
|---|---|
| Native Heap | `29,352` |
| Java Heap | `11,568` |
| Code (`.apk` / `.so` / `.jar` / `.dex`) | `12,824` |
| Private Other | `9,400` |
| System | `5,900` |
| Stack | `424` |
| Graphics | `0` |
| **TOTAL PSS** | **`69,468`** |
| **TOTAL RSS** | **`146,104`** |
| **TOTAL SWAP PSS** | **`103`** |

---

## Notable Processes Still Present (Top RSS)

| Process | RSS | Why kept |
|---|---|---|
| `system` | `206,288K` | Android OS |
| `com.google.android.gms` | `162,620K` | Play Services |
| `com.netflix.ninja` | `146,712K` | User streaming app (kept untouched) |
| `com.android.vending` | `134,728K` | Play Store |
| `com.google.android.katniss:search` | `127,732K` | Google Assistant (kept untouched) |
| `com.iyal.tv.launcher` | `125,836K` | Default Home launcher |
| `com.google.android.apps.mediashell` | `79,344K` | Chromecast built-in (kept untouched) |
| `com.google.android.tungsten.setupwraith` | `73,708K` | Owns saved Wi-Fi networks — do not disable |
| `com.uei.uas.tataskyhybrid` | `62,272K` | IR remote TV power/volume control |

## Disabled Tata Play / Accedo / OTA Status
- **Active Tata Play / Accedo / PayTV / KPI / updater app processes:** `0`
- **Packages remaining disabled after reboot:** `33 / 33`
- Some disabled persistent system APKs (`com.technicolor.ota`, `com.technicolor.android.hddtemperaturemonitor`, `com.technicolor.android.dtvinput`) still spawn empty placeholder shells (`~51 MB` RSS shared pages) because Android initializes `android:persistent="true"` system flags regardless of `pm disable-user`. Their app code/services/UI do not run.
