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

## Navigation tests on Android 11

These results come from a later session than the RAM snapshot above. We used a Technicolor `usw4026tat` at 1080p with all three animation scales at 0.5×.

### Iyal TV Home

The updated launcher waits 135 ms after focus changes before animating the background tint. Android shortened the previous delay at 0.5×. The focused tile still moves immediately.

| Measure | Previous build | Updated build |
|---|---:|---:|
| Rapid navigation, frames flagged as janky | 175 / 348 (50.3%) | 128 / 350 (36.6%) |
| Rapid navigation, median frame time | 20.1 ms | 15.2 ms |
| Rapid navigation, 95th percentile | 34.1 ms | 33.2 ms |
| Rapid navigation, missed frame deadlines | 30 | 25 |
| Single presses, frames flagged as janky | 51 / 160 (31.9%) | 58 / 162 (35.8%) |
| Single presses, 95th percentile | 35.8 ms | 47.2 ms |

We tested each build six times with scrcpy closed. Each run started on Home and repeated Right, Right, Left, Left three times, pausing one second between bursts. We also tested eight isolated presses per build. We tested the previous build first and reversed the order for the second round. Android's `dumpsys gfxinfo com.iyal.tv.launcher framestats` supplied the counters and timestamps. Percentages pool frames across runs. Frame times span intended vsync to frame completion. Physical remote latency remains unknown.

Rapid navigation improved overall, but individual presses sometimes stuttered more. The first three rapid runs alone favored the previous build (45.8% versus 47.5% jank). The updated launcher used 44,952 KiB total PSS after the final navigation test. No crash or application timeout appeared in the sampled logs. The test preserved existing profiles and did not exercise a fresh install.

### Android Settings and screen mirroring

At 0.5×, Android Settings flagged 28 of 56 frames during spaced navigation with scrcpy running, versus 1 of 56 with the preview closed. These were separate samples on this box. The mirror used the software AVC encoder. Keep another control method available before closing the preview. A temporary 720p interface improved some counters but left long frames in Home, so we restored 1080p.

### Onizhal multiview

The vendor codec configuration advertises one concurrent instance for each Broadcom AVC and HEVC decoder. Multiple RTSP feeds previously triggered software decoding. [Onizhal](https://github.com/ElvanParthasarathy/Onizhal) uses one focused RTSP feed and periodic JPEG previews for the other three cameras on this box.

In two four-camera sessions with mirroring closed, the focused stream used `OMX.bcm.vdec.hevc`. Android top samples showed about 22–33% CPU for Onizhal and 0–1% for `media.swcodec` (100% represents one core). Hot returns to Home took 107 and 116 ms. The system frame counter did not capture the EGL grid, so these readings do not establish video frame rate.
