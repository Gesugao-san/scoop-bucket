# DismPP

| | |
|---|---|
| Manifest | [`bucket/DismPP.json`](../../bucket/DismPP.json) |
| Upstream | [Chuyu-Team/Dism-Multi-language](https://github.com/Chuyu-Team/Dism-Multi-language) (MIT) |
| Install | `scoop install gesu/DismPP` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DismPP) (`unigetui://package?manager=scoop&source=gesu&id=DismPP`) |

**Dism++**, a Windows maintenance tool that works on the component store (CBS) directly, like DISM but with a GUI: cleanup of the component store, update caches and temporary files, installed updates and drivers, built-in apps and optional features, startup items and services, and backup and restore of a Windows image (WIM/ESD). It also works on an offline Windows, mounted or on another drive.

The manifest is named `DismPP`, as `C++` becomes `CPP`: `+` cannot be part of a Scoop app name, and the bucket's rule keeps one token for a single-token upstream name. Scoop's Extras bucket calls it `dismplusplus`, which Scoop treats as the same app.

Downloads the release zip from GitHub (`Dism++10.1.1002.1B.zip` under tag `v10.1.1002.2`: the file and the tag have different version numbers, so `checkver` reads both). The zip has an exe for x64, x86 and ARM64; `pre_install` keeps the one for this machine as `Dism++.exe`. The last release is from 2022 and upstream has not published one since; the program still runs on Windows 10 and 11. Upstream publishes no hash file; the hash is the one Extras has too.

## Using it

Dism++ asks for administrator rights at start. Several cleanups are irreversible (superseded updates, the component store's backups): read the list before you click *Clean*. *Scoop Apps* gets a **Dism++** shortcut.

## Settings and data

`Config\Config.ini` (settings) and `ActiveBackup` (what Dism++ saves before removing things) are in `persist`; `pre_install` creates an empty `Config.ini` on first install, because Scoop would otherwise create a folder of that name. `scoop update` stops while Dism++ runs.

## Conflicts

Scoop's Extras bucket has [`dismplusplus`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/dismplusplus.json): the same zip, with all three exes kept and `DISM++` as a command; same app to Scoop.

[All packages](../../README.md#packages)
