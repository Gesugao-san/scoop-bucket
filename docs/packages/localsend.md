# LocalSend

| | |
|---|---|
| Manifest | [`bucket/LocalSend.json`](../../bucket/LocalSend.json) |
| Upstream | [localsend.org](https://localsend.org/) ([localsend/localsend](https://github.com/localsend/localsend), Apache-2.0) |
| Install | `scoop install gesu/LocalSend` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=LocalSend) (`unigetui://package?manager=scoop&source=gesu&id=LocalSend`) |

Sends files and text to nearby devices (Windows, macOS, Linux, Android, iOS) over the local network: devices find each other by multicast, transfers go directly over HTTPS, with no internet connection, account or server. The shortcut *LocalSend* is in *Scoop Apps*; `localsend` is on the `PATH` (`localsend --hidden` starts it in the tray only).

The package installs upstream's portable zip for x64 and ARM64 (upstream builds no 32-bit Windows version).

LocalSend listens on port 53317, TCP and UDP. On first start Windows Firewall asks whether to allow `localsend_app.exe`; allow it for private networks, or other devices will not see this one. Guest networks and routers with AP isolation block discovery too ([upstream's notes](https://github.com/localsend/localsend#setup)).

## Settings and data

LocalSend uses [portable mode](https://github.com/localsend/localsend#setup) when a `settings.json` exists next to `localsend_app.exe`; upstream's zip ships an empty one. It holds everything LocalSend keeps: alias, device key and certificate, received-files folder, favourites, theme and the other settings. It is persisted:

```
%USERPROFILE%\scoop\persist\LocalSend\settings.json
```

`scoop uninstall -p LocalSend` deletes it; other devices then see a new device (new key and fingerprint) and favourites are gone. Received files go to *Downloads* by default and are not touched by Scoop.

On a fresh install with an empty persist folder, the settings of a copy from upstream's installer (`%APPDATA%\LocalSend\settings.json`) are copied into it, so the device keeps its identity; the original stays. The legacy file of versions before 1.15 (`%APPDATA%\org.localsend\localsend_app\shared_preferences.json`) is not copied: start the installed copy once on a current version first, and it migrates the file itself.

A global install (`scoop install -g`) uses the same `settings.json` in `%ProgramData%\scoop\persist\LocalSend` for every user, which only works when LocalSend runs elevated; install it per user instead.

[Extras' `localsend`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/localsend.json) persists the same file under the same app name, so switching keeps the settings:

```powershell
scoop uninstall localsend
scoop install gesu/LocalSend
```

## Autostart

*Settings > Start on login* writes the exe's path into `HKCU\Software\Microsoft\Windows\CurrentVersion\Run\LocalSend` ([`autostart_helper.dart`](https://github.com/localsend/localsend/blob/HEAD/app/lib/util/native/autostart_helper.dart)). LocalSend writes its resolved path, which may be the version folder rather than `current`; `post_install` points such an entry at `%USERPROFILE%\scoop\apps\LocalSend\current` on every install and update, so autostart survives updates. `scoop uninstall` (not `scoop update`) deletes the entry when it points into this package's folder; an entry of another copy is left alone.

## Programs installed outside Scoop

A fresh install stops (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)):

- when LocalSend from upstream's installer (Inno Setup, found by its uninstall entry `{00809252-FEC6-448E-83B4-E7F55AE7E47D}_is1`) is installed. Scoop cannot take it over, and two copies would fight over port 53317, the device identity and the autostart entry. There is no override: uninstall it in *Settings > Apps* first; its settings are copied as described above;
- when LocalSend runs from anywhere ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)); `scoop update` and `scoop uninstall` check this in `pre_uninstall`.

The Microsoft Store version is not detected: it keeps its own settings in its package folder and does not clash over files, but it would clash over the port if both run.

## Updates

`checkver` follows upstream's latest GitHub release; `autoupdate` rebuilds both URLs. Upstream publishes no checksum file, so Excavator hashes the downloads itself. For 1.19.0 the SHA-256 of both zips matches Extras' manifest.

The UniGetUI icon and screenshots already exist under the ID `localsend` (shared with Extras' package), so this package needs no pull request there.

[All packages](../../README.md#packages)
