# DesktopOK

| | |
|---|---|
| Manifest | [`bucket/DesktopOK.json`](../../bucket/DesktopOK.json) |
| Upstream | [softwareok.com](https://www.softwareok.com/?seite=Freeware/DesktopOK) (Nenad Hrg, SoftwareOK; freeware) |
| Install | `scoop install gesu/DesktopOK` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DesktopOK) (`unigetui://package?manager=scoop&source=gesu&id=DesktopOK`) |

DesktopOK saves the positions of the icons on the desktop and puts them back when Windows has shuffled them: after a resolution change, a second monitor coming and going, a game in another resolution, or Explorer restarting. It keeps layouts per screen resolution, can save on a schedule and restore at login, and has a few desktop tools besides (hide icons, minimize all windows, mouse tweaks).

Downloads SoftwareOK's portable zips for x64 (`DesktopOK_x64.zip`) and x86 (`DesktopOK.zip`); there is no ARM64 build. Their SHA-256 match the ones SoftwareOK lists on its download page. The download URLs carry no version, so the file changes under the same name with each release; Excavator reads the version from the program page and updates the hash. SoftwareOK publishes a new version every few weeks. Not in Scoop's official buckets.

## Settings and data

DesktopOK runs portable when its ini file is next to the exe, and keeps everything there: settings and every saved icon layout. `pre_install` renames the x64 exe to `DesktopOK.exe`, so the file is `DesktopOK.ini` on both architectures, and creates it empty on first install, because Scoop would otherwise create a folder of that name; `DesktopOK.ini` is in `persist`. Layouts saved by an installed copy are in its own `DesktopOK.ini` (next to it, or under `%APPDATA%\DesktopOK`): copy that file over `%USERPROFILE%\scoop\persist\DesktopOK\DesktopOK.ini` to keep them.

*Scoop Apps* gets **DesktopOK**. *Start with Windows* in its options registers the path it was started from; start it from the shortcut, which goes through the `current` folder, so the autostart survives updates.

## Updates

Update with `scoop update DesktopOK`; its own update check would replace the exe inside the Scoop folder. `scoop update` stops while DesktopOK runs (it sits in the tray): exit it first.

[All packages](../../README.md#packages)
