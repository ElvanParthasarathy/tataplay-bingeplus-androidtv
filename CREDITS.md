# Credits & Attribution

This repository builds on open-source community work. Full credit goes to the original authors:

## 1. TataSky Binge ADB Enabler (`adb-enabler/`)
- **Author:** [GhostInTheRepo-exe](https://github.com/GhostInTheRepo-exe)
- **Upstream Repository:** https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler
- **License:** MIT License (preserved in [`adb-enabler/LICENSE`](adb-enabler/LICENSE))
- **Included here:**
  - Full source code (`adb-enabler/app/`) and documentation (`Installation.md`, `TECHNICAL_DETAILS.md`, `README.md`)
  - Unmodified upstream release binary `adb-enabler/TataPlayAdbTrigger.apk` (also attached to GitHub Releases)
  - Verified SHA-256 checksum: `a7bf925983379691b5db39a578aa99a343cc8ed2478978c84d3f83bce067e65b`
- **No modifications** were made to the upstream app source or APK binary. You can rebuild it yourself with `python3 adb-enabler/app/compile_and_package.py` or download it directly from the [upstream repository](https://github.com/GhostInTheRepo-exe/Tatasky_Binge_ADB_Enabler/releases).

## 2. Iyal TV Home Launcher
- **Author:** [Elvan Parthasarathy](https://github.com/ElvanParthasarathy)
- **Repository:** https://github.com/ElvanParthasarathy/Nyekil-TV-Home
- **Package:** `com.iyal.tv.launcher`
- Lightweight Android TV launcher with direct boot splash, profiles, button remapper, and a built-in **Special access** menu exposing hidden Android 11 permissions on `usw4026tat`. Available languages: English, System default, Tamil, Thamizh, plus inherited locales.

## 3. AdGuard Public DNS
- Optional system-level Private DNS (`dns.adguard-dns.com`) for network ad and tracker blocking without installing an extra app.
