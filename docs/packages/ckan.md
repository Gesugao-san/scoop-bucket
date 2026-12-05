# CKAN

| | |
|---|---|
| Manifest | [`bucket/CKAN.json`](../../bucket/CKAN.json) |
| Upstream | [KSP-CKAN/CKAN](https://github.com/KSP-CKAN/CKAN) (MIT) |
| Install | `scoop install gesu/CKAN            # KSP mod manager, .NET 10 build` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=CKAN) (`unigetui://package?manager=scoop&source=gesu&id=CKAN`) |

The Comprehensive Kerbal Archive Network: the community mod manager for Kerbal Space Program (and KSP 2). It knows which mods fit the game version, installs them with their dependencies, warns about conflicts, updates and removes them. It has a GUI, a console UI (`ckan consoleui`) and a command line (`ckan install`, `ckan upgrade --all`, `ckan help`). Mods themselves come from SpaceDock, GitHub and other hosts that CKAN's metadata points to; CKAN itself only reads that metadata.

This package is `ckan-windows.exe`, the build upstream recommends for Windows since 1.36.4: self-contained .NET 10, x64, about 130 MB, so it needs no framework, and it follows the Windows dark theme. [`CKAN-NetFx`](ckan-netfx.md) is the small `ckan.exe` for .NET Framework 4.8.1. Both run the same code and use the same data, but add the same command `ckan`, so only one of the two can be installed: each manifest's `pre_install` stops if the other one, or `ksp-ckan` from another bucket, is installed (Scoop runs it after the download).

The file keeps its upstream name, `ckan-windows.exe`; the command is `ckan` (plus `Play-KSP.cmd`, see [Launching KSP](#launching-ksp-steam-and-ckan-play-time)), and Scoop Apps has two shortcuts: *CKAN* and *CKAN (--asroot)* (see [Administrator rights](#administrator-rights)). The name matters: the .NET 10 build's self-updater downloads the release asset whose name matches the running file, so renamed to `ckan.exe` it would replace itself with the .NET Framework build. Started without arguments (or from the shortcut), CKAN opens its GUI and closes its console window; a console window flashes briefly.

Releases are signed through [SignPath](https://signpath.org/projects/ksp-ckan) (SignPath Foundation, GlobalSign certificate). Upstream publishes no hashes, so autoupdate computes them from the download. `checkver` follows GitHub releases. `ckan-windows.exe` first appeared in 1.36.4 (1.36.2 had only `ckan.exe`); if upstream renames it again, autoupdate fails and the manifest needs a fix. No mirror: upstream's S3 bucket (`ksp-ckan.s3-us-west-2.amazonaws.com`) holds only development builds, and no copy on SourceForge was found.

## Updates

Update with `scoop update CKAN`. On its first start in each game instance CKAN asks whether to check for its own updates on launch: answer *No*. Its updater (also `ckan upgrade ckan` on the command line) downloads the new exe and `AutoUpdater.exe` and overwrites the file in the app folder, so Scoop's version and the real one drift apart until the next `scoop update CKAN`.

## Launching KSP: Steam and CKAN play time

CKAN's *Play* button runs one of its command lines (*Play → Edit command lines...*). [`GameInstance.PlayGame`](https://github.com/KSP-CKAN/CKAN/blob/HEAD/Core/GameInstance.cs) splits the line on spaces, makes the game folder the current directory and starts the first part through the Windows shell. CKAN's own play-time counter runs while the process it started is alive, and stays off for Steam command lines. Steam, in turn, counts play time only for games it started itself. So the two stock lines each feed one counter: `steam://rungameid/220200` counts in Steam only, `KSP_x64.exe -single-instance` in CKAN only.

Both packages add [`Play-KSP.cmd`](../../scripts/ckan/Play-KSP.cmd), a command on the PATH that feeds both. It asks Steam to start the game (`steam.exe -applaunch 220200`; Steam's path comes from `HKCU\Software\Valve\Steam`, `SteamExe`, with `%ProgramFiles(x86)%\Steam\steam.exe` as the fallback), waits up to five minutes for `KSP_x64.exe` to appear, then waits until it exits. CKAN tracks the script, Steam tracks the game. To use it, add the line `Play-KSP.cmd` in *Edit command lines...* and choose it under *Play*. The script's console window stays open while the game runs: closing it stops CKAN's counter, not the game. CKAN's time also includes Steam's start-up and the Private Division launcher, if it shows up. The script is for KSP 1 (Steam app 220200) only.

The command line cannot hold a path with spaces, because CKAN splits it, so `"C:\Program Files (x86)\Steam\steam.exe" -applaunch 220200` breaks. An 8.3 short path such as `C:\PROGRA~2\Steam\steam.exe -applaunch 220200` works, but only Steam counts then: `steam.exe` hands the request to the running Steam and exits at once, which stops CKAN's counter.

On one system with CKAN 1.36.4 (November 2026), the stock `steam://rungameid/220200` line failed in CKAN with *The system cannot find the file specified*, although the same URL started Steam through `Process.Start` with `UseShellExecute` from PowerShell; `Play-KSP.cmd` worked there. In the same session, a failed *Play* once crashed CKAN with `UnauthorizedAccessException` in `ConsolePal.WindowsConsoleStream.Write`: CKAN reported the error through its console user, whose console was already gone, instead of the GUI.

## ckan:// links

Links such as `ckan://ModName` open CKAN and select that mod. On its first start CKAN offers to register them: it writes `HKEY_CLASSES_ROOT\ckan`, which Windows stores in `HKLM\Software\Classes` (for all users), so it asks for admin rights (UAC) once. It registers the path it was started from, unquoted. If you decline, it does not ask again for that game instance. After `scoop update CKAN` it cannot update the path without admin rights; if the links stop working, run `ckan gui --asroot registerUrl` from an elevated shell.

`scoop uninstall CKAN` deletes the `ckan` key under `HKCU\Software\Classes` and `HKLM\Software\Classes` if its command points into this package's folder. Deleting the `HKLM` key needs an elevated shell; otherwise the uninstall warns and prints the `reg delete` command.

## Administrator rights

CKAN refuses to start when its process has administrator rights: it prints a warning and exits with code 1. That happens when it is started from an elevated shell (Windows Terminal shows a shield next to its tabs then) and for every program when UAC is turned off, because an administrator account then always runs elevated. `--asroot` skips the check, and the *CKAN (--asroot)* shortcut passes it; in a console, `ckan --asroot` opens the GUI too.

Upstream's reason for the check: files that an elevated CKAN writes into the game folder belong to Administrators, so CKAN or KSP started later without administrator rights may be unable to change or delete them. On a machine where everything runs elevated anyway (UAC off) this does not matter; otherwise prefer the plain shortcut from a non-elevated session.

## Data

| What | Where |
|---|---|
| Settings, the list of game instances, repositories, labels | `%LOCALAPPDATA%\CKAN` (`config.json` and others) |
| Download cache | `%LOCALAPPDATA%\CKAN\downloads` by default; it can grow to gigabytes. The folder and a size limit are in CKAN's settings |
| Installed mods and GUI settings of a game | the `CKAN` folder inside that game's folder (`registry.json`, `GUIConfig.json`, ...) |

None of it is in the app folder, so `persist` does not cover it and `scoop uninstall -p` deletes nothing. `CKAN_CONFIG_FILE` points CKAN to another `config.json`.

CKAN changes the game folder. Upstream's advice holds: mod a copy of the game outside `steamapps`, so that Steam's *Verify integrity of game files* cannot break the mod set; close KSP before changing mods, because Windows locks the DLLs of loaded mods.

## Other buckets

The [DEV-tools](https://github.com/anderlli0053/DEV-tools) bucket has two CKAN manifests, both for `ckan.exe`, not `ckan-windows.exe` (checked November 2026):

- [`ckan`](https://github.com/anderlli0053/DEV-tools/blob/master/bucket/ckan.json) (1.36.4, copied from okibcn/ScoopMaster) downloads through `ghproxy.com`, a third-party GitHub proxy, and its hash (`94176d68…`) does not match upstream's `ckan.exe` for 1.36.4 (`7748082c…`), so its install fails or installs something other than upstream's file. Its license field (`Software`) is not an SPDX identifier. Because Scoop is case-insensitive, it shares the app folder with this `CKAN`: run `scoop uninstall ckan` first.
- [`ksp-ckan`](https://github.com/anderlli0053/DEV-tools/blob/master/bucket/ksp-ckan.json) was at 1.36.2 and also adds the command `ckan`, so installing this package (or `CKAN-NetFx`) while it is installed stops, as with the other of the two: run `scoop uninstall ksp-ckan` first.

Neither is in Scoop's official buckets.

[All packages](../../README.md#packages)
