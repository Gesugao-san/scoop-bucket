# Notepad3

| | |
|---|---|
| Manifest | [`bucket/Notepad3.json`](../../bucket/Notepad3.json) |
| Upstream | [rizonesoft.com](https://www.rizonesoft.com/downloads/notepad3/) ([rizonesoft/Notepad3](https://github.com/rizonesoft/Notepad3), BSD-3-Clause) |
| Install | `scoop install gesu/Notepad3` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Notepad3) (`unigetui://package?manager=scoop&source=gesu&id=Notepad3`) |

Notepad-like text editor based on Scintilla, descended from Notepad2: syntax highlighting, regex find and replace (PCRE2), code folding, encoding detection, dark mode and themes. The zip also holds MiniPath, a small file browser, `np3encrypt`, a console tool for Notepad3's encrypted files, and a portable grepWin for *Find in Files*. Since 7.0, Notepad3 needs Windows 10 1809 or later.

The manifest installs upstream's portable zips for x64 and x86 from GitHub Releases. Upstream builds ARM64 too, but only as GitHub Actions artifacts that expire after 30 days, not as release files; on Windows 11 on ARM, Scoop installs the x64 build, which runs under emulation. Upstream's `x64_Setup.exe` and `x86_Setup.exe` (Inno Setup) are not used.

| Shortcut in Scoop Apps | Command | What it starts |
|---|---|---|
| *Notepad3* | `notepad3` | The editor |
| *MiniPath* | `minipath` | The file browser |
| *np3encrypt* | `np3encrypt` | A console window with the tool's usage (`np3encrypt-usage.cmd`, written at install time), which stays open |

grepWin has no shortcut or command: Notepad3 starts it from *Search > Search in Files* (Ctrl+Shift+F) and passes it the current search. Its exe is `grepWin-x64_portable.exe` or `grepWin-x86_portable.exe`, depending on the build.

Licenses: Notepad3 and MiniPath are BSD-3-Clause ([`Build/Docs/License.txt`](https://github.com/rizonesoft/Notepad3/blob/HEAD/Build/Docs/License.txt), which also holds the notices of Scintilla and the other parts); the bundled grepWin is GPL-3.0.

`checkver` reads the latest release through GitHub's API and takes the version from the x64 portable zip's URL, so a release without that zip is skipped. Tags are `RELEASE_<version>`. Upstream publishes no hashes, so Excavator computes them from the downloaded zips. Pre-releases are not packaged.

## Data in persist

Notepad3 looks for `Notepad3.ini` next to its exe first, and the zip ships one, so it runs in portable mode. Everything it and its tools write lives in `%USERPROFILE%\scoop\persist\Notepad3`, survives updates and is deleted only by `scoop uninstall -p`:

| Persisted | What it holds |
|---|---|
| `Notepad3.ini` | All of Notepad3's settings, recent files, find history, window position, the schemes' styles |
| `minipath.ini` | MiniPath's settings |
| `Favorites` | Notepad3's favorites (*File > Favorites*), as `.lnk` files |
| `Themes` | Theme files (the *Themes* menu): the bundled `Dark.ini`, `Obsidian.ini` and `Sombra.ini`, and your own |
| `grepWin\grepwin.ini` | grepWin's settings and search history; Notepad3 also writes the current search and its own path there each time it starts grepWin |
| `grepWin\bookmarks` | grepWin's saved searches |

Notepad3, MiniPath and grepWin write these files in place, so Scoop's hard links to them stay intact.

`pre_install` creates `grepWin\grepwin.ini` and `grepWin\bookmarks` empty on the first install, because they are not in the zip and Scoop would otherwise create folders with these names.

### Settings of an installed Notepad3

Upstream's installer keeps the settings in `%APPDATA%\Rizonesoft\Notepad3`. If `Notepad3.ini` or `minipath.ini` is there, the first install copies it instead of the default one from the zip and says so, so the history and settings carry over. The installed copy keeps its own files; the two are not synced afterwards. Favorites, themes and grepWin's settings are not copied.

### Bundled themes

Scoop never touches a persisted folder again, so upstream's changes to the bundled themes would never arrive. Every install and update therefore copies `Dark.ini`, `Obsidian.ini` and `Sombra.ini` from the new zip into the persisted `Themes`, before Scoop links it. If the persisted copy differs (an older version, or styles you changed while that theme was active), it is kept next to it as `<name>.ini.bak` first, and the install says so; Notepad3 lists only `.ini` files, so the backups do not show up as themes. Themes under other names are never touched: to customise one of the bundled themes for good, copy it under a new name first.

### Global install

In a global install (`-g`) the app and persist folders are in `%ProgramData%\scoop`, and settings are shared by every account, as far as their rights to write there allow. A per-user install is the default; a global one is useful mainly for the Notepad replacement below.

## Windows integration

Nothing is registered with Windows by itself. As for [SumatraPDF](sumatrapdf.md), the manifest ships [registry templates](../../scripts/notepad3) (written by [`make_reg.py`](../../scripts/notepad3/make_reg.py)); `post_install` fills in the path to `current`, so they survive updates, and for a global install writes them for `HKEY_LOCAL_MACHINE`. All names end in `.Scoop`, so nothing clashes with a Notepad3 installed with upstream's installer. `scoop uninstall` undoes all three parts below.

### Default apps and "Open with"

```cmd
reg import "%USERPROFILE%\scoop\apps\Notepad3\current\install-associations.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\Notepad3\current\install-associations.reg"
```

This registers *Notepad3 (Scoop)* under `RegisteredApplications`, so it shows up in *Settings > Apps > Default apps*, and adds it to "Open with" for the 272 extensions that upstream's installer registers (its `FileExtensions` as recorded by [winget](https://github.com/microsoft/winget-pkgs/tree/master/manifests/r/Rizonesoft/Notepad3), kept as is: source code, scripts, markup, config and log files, `.txt` and so on). One ProgID, `Notepad3.Scoop`, serves them all; it has no type name of its own, so Explorer keeps showing "PY File", "JSON File" and the like. No default changes: pick *Notepad3 (Scoop)* in *Default apps* or through "Open with" > *Always*.

### Context menu

```cmd
reg import "%USERPROFILE%\scoop\apps\Notepad3\current\install-context-menu.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\Notepad3\current\install-context-menu.reg"
```

Adds *Edit with Notepad3* to Explorer's context menu for every file; on Windows 11 it is under *Show more options*.

### Replacing Windows Notepad

From an elevated PowerShell:

```powershell
& "$env:USERPROFILE\scoop\apps\Notepad3\current\Set-NotepadReplacement.ps1" -Enable    # -Disable undoes it
```

[`Set-NotepadReplacement.ps1`](../../scripts/notepad3/Set-NotepadReplacement.ps1) uses the method that Notepad3 inherited from Notepad2-mod and that upstream's installer offers (see Notepad3's [FAQ](https://github.com/rizonesoft/Notepad3/blob/HEAD/readme/faq/FAQ.md)): a `Debugger` value under `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\notepad.exe` that starts `"...\current\Notepad3.exe" /z` whenever anything starts `notepad.exe`; `/z` makes Notepad3 skip the path of `notepad.exe` that Windows passes along. Explorer's *Edit* verb, programs that call Notepad and the `notepad` command then open Notepad3.

- **Windows 11** ships that key with `UseFilter=1` and filter subkeys that send `notepad.exe` to the Store Notepad, which makes Windows ignore a `Debugger` at the top of the key. The script sets `UseFilter` to `0` and keeps the old value in `Notepad3.Scoop.UseFilter`, so that `-Disable` puts it back; the filter subkeys are not touched.
- It stops if Notepad is already replaced by something else (Notepad++, a Notepad3 from upstream's installer); `-Force` replaces that entry, and `-Disable` then does not bring it back.
- It writes only the 64-bit registry view. Security software may report or undo changes to Image File Execution Options, a key that malware abuses too.
- **Use the 64-bit build** (the default on 64-bit Windows), as upstream's FAQ advises: the 32-bit one sees `SysWOW64` instead of `System32`.
- **Per-user install:** the entry points into your profile, which other Windows accounts cannot read, so Notepad stops starting for them. On a shared computer install globally (`scoop install -g gesu/Notepad3`).

`scoop uninstall Notepad3` runs the script with `-Disable`, which only removes an entry that points into this package. Without an elevated shell it cannot, and it prints the `reg` commands to run from one; until then `notepad.exe` would try to start the removed Notepad3 and fail. `scoop update` keeps the entry: it points at `current`.

## Compared with extras/notepad3

The [Extras](https://github.com/ScoopInstaller/Extras) bucket's [`notepad3`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/notepad3.json) (7.26.602.1 as of December 2026) installs the same two zips (same SHA-256) and persists `Notepad3.ini`, `minipath.ini`, `Favorites` and `Themes`. It differs in that:

- it does not persist grepWin's settings and bookmarks, so they are lost on every update;
- its persisted `Themes` keep the bundled themes of the version first installed;
- it does not copy the settings of an installed Notepad3;
- it offers a context menu entry only, with no "Open with", *Default apps* or Notepad replacement;
- it has no shortcut or console window for `np3encrypt`.

### Switching from extras/notepad3

Scoop is case-insensitive, so `extras/notepad3` and `gesu/Notepad3` share the app and persist folders and cannot be installed side by side. Close Notepad3, then:

```powershell
scoop uninstall notepad3        # without -p: settings, favorites and themes stay in the persist folder
scoop install gesu/Notepad3
```

The new install finds the settings in persist and uses them as they are. If you imported Extras' `install-context.reg`, import its `uninstall-context.reg` first, from `%USERPROFILE%\scoop\apps\notepad3\current` before uninstalling.

## Copies installed without Scoop

A Notepad3 installed with upstream's installer (`%ProgramFiles%\Notepad3`, uninstall entry `Notepad3_is1`) runs alongside this one: the Scoop copy keeps its own settings and registers under its own names, so the manifest does not stop for it. Only the first install copies its settings (see above). Both copies share Notepad3's taskbar group (`ShellAppUserModelID=Rizonesoft.Notepad3` by default; set another value under `[Settings2]` in the Scoop copy's `Notepad3.ini` to separate them). If that copy replaced Windows Notepad, `Set-NotepadReplacement.ps1 -Enable` stops and asks for `-Force`. `scoop update` and `scoop uninstall` stop while Notepad3 from the app folder is running (Scoop's own check).

## Mirror

None found: upstream publishes the zips only on GitHub Releases (rizonesoft.com links its installer); the [SourceForge project](https://sourceforge.net/projects/notepad3/) holds only an old build from the Notepad2 era. winget downloads the installers from GitHub too.

[All packages](../../README.md#packages)
