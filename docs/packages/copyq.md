# CopyQ

| | |
|---|---|
| Manifest | [`bucket/CopyQ.json`](../../bucket/CopyQ.json) |
| Upstream | [hluk.github.io/CopyQ](https://hluk.github.io/CopyQ/) ([hluk/CopyQ](https://github.com/hluk/CopyQ), GPL-3.0 or later) |
| Install | `scoop install gesu/CopyQ` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=CopyQ) (`unigetui://package?manager=scoop&source=gesu&id=CopyQ`) |

Clipboard manager: keeps a searchable history of text, HTML and images in tabs, lets you edit, tag, pin and annotate items, and paste them from a tray menu or a hotkey. Commands (Preferences > Commands) and the [scripting API](https://copyq.readthedocs.io/en/latest/scripting-api.html) automate it. The shortcut *CopyQ* is in *Scoop Apps*; `copyq` is on the `PATH` for its command line (`copyq add "text"`, `copyq read 0`, `copyq show`, `copyq exit`), which talks to the running CopyQ.

The package installs upstream's portable zip, x64 only (upstream builds no 32-bit or ARM64 Windows version).

## Settings and data

When CopyQ can write to its own folder and finds no `unins000.exe` there, it runs in portable mode ([`winplatform.cpp`](https://github.com/hluk/CopyQ/blob/HEAD/src/platform/win/winplatform.cpp)) and keeps everything next to `copyq.exe`: settings, tabs, items, commands and window state in `config\`, logs in `logs\`. Both are persisted:

```
%USERPROFILE%\scoop\persist\CopyQ\config
%USERPROFILE%\scoop\persist\CopyQ\logs
```

`scoop uninstall -p CopyQ` deletes them, clipboard history included.

Upstream's zip ships five state files of its own test session (`config\copyq-__COPYQ_TEST*`) and an empty `config\logs`; `pre_install` deletes them so they do not end up in the persist folder.

[Extras' `copyq`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/copyq.json) persists `config` under the same app name (but not `logs`, which then stay in each version's folder and are lost on update), so switching keeps the history:

```powershell
scoop uninstall copyq
scoop install gesu/CopyQ
```

On a fresh install with an empty persist folder, the data of a copy from upstream's installer goes into `config`: settings from `%APPDATA%\copyq`, and tab data, state and items from `%LOCALAPPDATA%\copyq\copyq` (where [17.0.0](https://github.com/hluk/CopyQ/blob/HEAD/CHANGES.md) moved them; older versions kept everything in `%APPDATA%\copyq`). Old logs are not copied; the originals stay.

A global install (`scoop install -g`) lives in `%ProgramData%\scoop\apps`, which ordinary users cannot write to, so for them CopyQ falls back to its usual folders in `%APPDATA%` and `%LOCALAPPDATA%`: each user gets settings and history of their own, and the persisted folders are used only when CopyQ runs elevated.

## Autostart

*Preferences > General > Autostart* creates `copyq.lnk` in the user's Startup folder, pointing to the `copyq.exe` CopyQ runs from; started from *Scoop Apps*, that is `%USERPROFILE%\scoop\apps\CopyQ\current`, which survives updates. `scoop uninstall` (not `scoop update`) deletes the shortcut when it points into this package's folder; a shortcut of another copy is left alone.

## Programs installed outside Scoop

A fresh install stops (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)):

- when CopyQ from upstream's installer (Inno Setup, found by its uninstall entry `{9DF1F443-EA0B-4C75-A4D3-767A7783228E}_is1`) is installed. Scoop cannot take it over, and two copies would fight over the clipboard, the global shortcuts, the autostart shortcut and CopyQ's single-instance server. There is no override: uninstall it in *Settings > Apps* first; its data is copied as described above;
- when CopyQ runs from anywhere ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)); `scoop update` and `scoop uninstall` check this in `pre_uninstall`.

## Updates

`checkver` follows upstream's latest GitHub release; `autoupdate` takes the hash from the `checksums-sha512.txt` upstream publishes with each release, so the manifest stores a SHA-512. For 17.0.0 it matches the downloaded zip, and its SHA-256 matches GitHub's digest of the asset.

Mirror: upstream's own [SourceForge project](https://sourceforge.net/projects/copyq/), where every release is uploaded too; same SHA-256 as GitHub for 17.0.0 (see [Installing from a mirror](../mirrors.md)):

```powershell
.\bin\Use-Mirror.ps1 gesu/CopyQ sourceforge
```

The UniGetUI icon already exists under the ID `copyq` (shared with Extras' package), so this package needs no pull request there.

[All packages](../../README.md#packages)
