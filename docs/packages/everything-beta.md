# Everything-beta

| | |
|---|---|
| Manifest | [`bucket/Everything-beta.json`](../../bucket/Everything-beta.json) |
| Upstream | [voidtools.com](https://www.voidtools.com/everything-1.5/) (proprietary freeware) |
| Install | `scoop install gesu/Everything-beta` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Everything-beta) (`unigetui://package?manager=scoop&source=gesu&id=Everything-beta`) |

**Everything 1.5**, the next version of [`Everything`](everything.md): dark mode, a preview pane, a sidebar with filters, more columns and properties, folder sizes, content search, and much more. voidtools published it as an alpha for years; it is a beta since 2026 (`1.5.0.1424b` in December 2026), hence the `-beta` suffix. Settings of 1.5 are kept in files of their own (`Everything-1.5a.ini` and so on), so it does not overwrite those of 1.4.

Downloads voidtools' portable zips for x64, x86 and ARM64; `checkver` picks the 1.5 build from the downloads page, and the hashes come from voidtools' `.sha256` file. Not in Scoop's official buckets.

## Settings and data

voidtools' installer turns on *Store settings and data in %APPDATA%\Everything*, the portable zip does not, and that switch is read from an `Everything.ini` next to the exe ([voidtools: INI](https://www.voidtools.com/support/everything/ini/)). The installer step writes such an ini with `app_data=1` into each version's folder, so the settings, the index (`Everything.db`), bookmarks, filters and history are in `%APPDATA%\Everything`, as with the installer: they survive updates without `persist` (Everything replaces its files when it saves, which would break Scoop's hard links), `scoop uninstall --purge` keeps them, and a copy installed earlier with voidtools' installer hands its settings over. Scoop's Extras bucket instead copies those files in and out of its persist folder around every update.

## Administrator rights and the service

Everything reads the NTFS index (MFT and USN journal) directly, which needs administrator rights: without its service it asks for them at every start. The *Everything Service* (*Tools > Options > General*) does the privileged part, so the window can run without them. The service is registered with the path of the version folder it was installed from: after `scoop update`, turn it off and on again in the options. *Start Everything on system startup* and the Explorer context menu are switched in the same place.

## Conflicts

`pre_install` stops while the other Everything package from this bucket is installed, and while voidtools' installer copy is there (`GESU_ALLOW_EXISTING` installs anyway, side by side, without taking it over), and `scoop update` stops while Everything runs.

The installer step writes the `app_data=1` ini both as `Everything-1.5a.ini` (the name 1.5 has used for its files) and as `Everything.ini`, in case the beta reads the plain name. If the settings do not land in `%APPDATA%\Everything`, tell the bucket: the name may have changed with the beta.

[All packages](../../README.md#packages)
