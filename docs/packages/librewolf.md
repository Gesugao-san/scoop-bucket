# LibreWolf

| | |
|---|---|
| Manifest | [`bucket/LibreWolf.json`](../../bucket/LibreWolf.json) |
| Upstream | [librewolf.net](https://librewolf.net/) ([librewolf/bsys6](https://librewolf.dev/librewolf/bsys6), MPL-2.0; [portable launcher](https://librewolf.dev/librewolf/portable), GPL-3.0) |
| Install | `scoop install gesu/LibreWolf` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=LibreWolf) (`unigetui://package?manager=scoop&source=gesu&id=LibreWolf`) |

Firefox fork focused on privacy: no telemetry, uBlock Origin built in, hardened defaults (resist fingerprinting, strict tracking protection, no Pocket or sponsored content). The manifest installs upstream's official portable zip for x64 and ARM64 (there is no 32-bit build). It contains the browser itself in `LibreWolf\`, an empty `Profiles\Default` and the portable launcher `LibreWolf-Portable.exe` by ltGuillaume (an AutoHotkey script compiled to a 32-bit x86 exe, the same file in both zips; on ARM64 it runs under Windows' x86 emulation, while the browser itself is native). *LibreWolf* shortcut in Scoop Apps and the `librewolf` command, both starting the launcher.

The launcher starts `librewolf.exe -profile Profiles\Default`, rewrites absolute paths stored in the profile (`extensions.json`, `addonStartup.json.lz4`, `pkcs11.txt`, `prefs.js`) when the folder has moved, and after the browser closes, removes what Windows recorded about it (recent-items and icon-cache entries, `AppUserModelId` keys, compatibility-assistant records). Because it is AutoHotkey-based, some anti-cheat software flags it (see upstream's [Issues](https://github.com/ltguillaume/librewolf-portable#anti-cheat-software)).

`checkver` reads the latest release from [librewolf.dev's API](https://librewolf.dev/api/v1/repos/librewolf/bsys6/releases/latest); downloads come from `dl.librewolf.net`, the host the release assets link to. Upstream publishes a `.sha256sum` next to every file and a `sha256sums.txt` per release; autoupdate takes the hash from the `.sha256sum`.

## WinUpdater

The portable zip also ships `LibreWolf-WinUpdater.exe` with two scheduled-task scripts; the launcher runs WinUpdater once a day when it finds it, and WinUpdater replaces the browser files in place. Inside Scoop that would update the versioned app folder behind Scoop's back, so `pre_install` deletes WinUpdater and its scripts; update with `scoop update LibreWolf`.

## Data in persist

| Persisted | What it holds |
|---|---|
| `Profiles` | The profile in `Profiles\Default`: bookmarks, history, passwords, cookies, extensions, settings. [`librewolf.overrides.cfg`](https://librewolf.net/docs/settings/) for your own preferences goes into `Profiles\Default` too; the launcher points LibreWolf at it there and ignores `%USERPROFILE%\.librewolf\librewolf.overrides.cfg`. Extra profiles started with `-P "<name>"` land next to `Default`. |
| `LibreWolf-Portable.ini` | Launcher settings. `pre_install` creates it with the defaults (`HideTrayIcon=0`, `StartMaximized=0`) if it is not in persist yet, because Scoop would otherwise create a folder with that name. Set `HideTrayIcon=1` to hide the launcher's tray icon, `StartMaximized=1` to open the window maximized. |

Both live in `%USERPROFILE%\scoop\persist\LibreWolf`, survive updates, and are deleted only by `scoop uninstall -p`.

A profile from LibreWolf installed with upstream's setup (`%APPDATA%\LibreWolf\Profiles\<random>.default-default`) is not copied: close LibreWolf and copy that folder's contents into `%USERPROFILE%\scoop\persist\LibreWolf\Profiles\Default`; the launcher fixes the paths at the next start.

## Taskbar

Pinning the running window pins `librewolf.exe`, not the launcher, so the pinned icon starts LibreWolf with an empty profile in `%APPDATA%\LibreWolf` and without the launcher's cleanup. Pin the *LibreWolf* shortcut from Scoop Apps instead (it may then show as a separate taskbar icon while LibreWolf runs; upstream's [notes](https://github.com/ltguillaume/librewolf-portable#pinning-librewolf-to-the-taskbar)).

## Default browser

As with [Cromite](cromite.md#default-browser), the browser's own *Make default* button registers `librewolf.exe` without the profile, so links from other programs would open in an empty one. The manifest ships [registry templates](../../scripts/librewolf) instead; `post_install` fills in the install path, and after install, run:

```cmd
reg import "%USERPROFILE%\scoop\apps\LibreWolf\current\install-default-browser.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\LibreWolf\current\install-default-browser.reg"
```

This registers *LibreWolf (Scoop)* (ProgID `LibreWolfHTML.Scoop`) for `http`, `https`, `.htm`, `.html`, `.shtml`, `.xht`, `.xhtml`, `.pdf`, `.svg` and `.webp`, and adds it to "Open with" for those files; pick it in *Settings > Apps > Default apps*. The commands start `librewolf.exe -profile "...\current\Profiles\Default" -osint -url "%1"` directly rather than the launcher, the same command line the launcher uses, so a link opened while LibreWolf runs goes to the open window. A link opened while LibreWolf is closed starts it without the launcher: no tray icon, no cleanup after closing that session. Paths point to `current`, so they survive updates. For a global install (`-g`) the templates write to `HKEY_LOCAL_MACHINE`. `scoop uninstall` imports `uninstall-default-browser.reg` and removes the entries.

## Compared with extras/librewolf

The [Extras](https://github.com/ScoopInstaller/Extras) bucket's [`librewolf`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/librewolf.json) (161.0-1 as of November 2026) installs the same x64 portable zip (same SHA-256), downloaded from `librewolf.dev`'s package registry, also removes WinUpdater and also persists `Profiles`. It differs in that:

- it has no ARM64 build;
- it copies `defaults\pref\*`, `*.js`, `*.cfg` and `distribution\policies.json` between the app folder and `persist\librewolf\LibreWolf` on install and uninstall, for [AutoConfig](https://support.mozilla.org/kb/customizing-firefox-using-autoconfig) and policies. This manifest does not: `librewolf.overrides.cfg` in the profile covers preferences, and the persisted profile needs no copying;
- it does not persist the launcher's `.ini` and has no browser registration.

### Switching from extras/librewolf

Scoop is case-insensitive, so `extras/librewolf` and `gesu/LibreWolf` share the app and persist folders and cannot be installed side by side. Close LibreWolf, then:

```powershell
scoop uninstall librewolf        # without -p: the profile stays in the persist folder
scoop install gesu/LibreWolf
```

The new install finds the profile in `Profiles` already in place. Files you kept in `persist\librewolf\LibreWolf` for Extras' AutoConfig copy are no longer used: move preferences into `Profiles\Default\librewolf.overrides.cfg`.

## Copies installed without Scoop

Upstream states that portable copies run alongside each other and alongside an installed LibreWolf (`setup.exe`, `%ProgramFiles%\LibreWolf`, profile in `%APPDATA%\LibreWolf`), so the manifest does not look for them. When another LibreWolf copy is already running, the launcher adds `--new-instance`, so the two do not merge. `scoop update` and `scoop uninstall` stop while LibreWolf from the app folder is running (Scoop's own check).

## Mirror

`librewolf.dev` serves the same files from its package registry (`/api/packages/librewolf/generic/librewolf/<version>/`), which extras/librewolf downloads from; for 161.0-1 both zips have the same SHA-256 there as on `dl.librewolf.net` and in `sha256sums.txt`. Both hosts belong to the LibreWolf project. See [Installing from a mirror](../mirrors.md).

[All packages](../../README.md#packages)
