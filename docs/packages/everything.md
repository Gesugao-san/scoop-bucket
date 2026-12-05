# Everything

| | |
|---|---|
| Manifest | [`bucket/Everything.json`](../../bucket/Everything.json) |
| Upstream | [voidtools.com](https://www.voidtools.com) (proprietary freeware) |
| Install | `scoop install gesu/Everything` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Everything) (`unigetui://package?manager=scoop&source=gesu&id=Everything`) |

[Everything](https://www.voidtools.com) by voidtools finds files and folders by name as you type, on every NTFS drive, from an index it keeps current through the NTFS change journal. It also has an HTTP/ETP server and a command-line client (`es.exe`, separate). This is the stable 1.4; [`Everything-beta`](everything-beta.md) is 1.5.

Downloads voidtools' portable zips (`Everything-<version>.x64.zip`, `.x86.zip`, `.ARM64.zip`). Autoupdate takes the hashes from the `Everything-<version>.sha256` file voidtools publishes next to them; the current ones match it. Same files and hashes as Scoop's Extras bucket ([`everything`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/everything.json), 1.4.1.1032 as of December 2026), which Scoop treats as the same app. Extras calls the license MIT; voidtools' own license is a freeware license, here `LicenseRef-Everything`.

## Settings and data

voidtools' installer turns on *Store settings and data in %APPDATA%\Everything*, the portable zip does not, and that switch is read from an `Everything.ini` next to the exe ([voidtools: INI](https://www.voidtools.com/support/everything/ini/)). The installer step writes such an ini with `app_data=1` into each version's folder, so the settings, the index (`Everything.db`), bookmarks, filters and history are in `%APPDATA%\Everything`, as with the installer: they survive updates without `persist` (Everything replaces its files when it saves, which would break Scoop's hard links), `scoop uninstall --purge` keeps them, and a copy installed earlier with voidtools' installer hands its settings over. Scoop's Extras bucket instead copies those files in and out of its persist folder around every update.

## Administrator rights and the service

Everything reads the NTFS index (MFT and USN journal) directly, which needs administrator rights: without its service it asks for them at every start. The *Everything Service* (*Tools > Options > General*) does the privileged part, so the window can run without them. The service is registered with the path of the version folder it was installed from: after `scoop update`, turn it off and on again in the options. *Start Everything on system startup* and the Explorer context menu are switched in the same place.

## Conflicts

`pre_install` stops while the other Everything package from this bucket is installed, and while voidtools' installer copy is there (`GESU_ALLOW_EXISTING` installs anyway, side by side, without taking it over), and `scoop update` stops while Everything runs.

[All packages](../../README.md#packages)
