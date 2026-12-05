# KSP-Retooled-Launcher

| | |
|---|---|
| Manifest | [`bucket/KSP-Retooled-Launcher.json`](../../bucket/KSP-Retooled-Launcher.json) |
| Upstream | [KSP1Retooled/launcher](https://github.com/KSP1Retooled/launcher) (MIT); game patches from [KSP1Retooled/retooled](https://github.com/KSP1Retooled/retooled) |
| Install | `scoop install gesu/KSP-Retooled-Launcher   # needs a stock KSP 1.12.5` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=KSP-Retooled-Launcher) (`unigetui://package?manager=scoop&source=gesu&id=KSP-Retooled-Launcher`) |

The launcher and patcher for [KSP Retooled](https://github.com/KSP1Retooled), a community continuation of Kerbal Space Program 1 (1.13.0 release candidates as of December 2026: performance work, fixes, TAA/DLSS/FSR/XeSS). Retooled is not a separate game: the launcher finds a stock KSP 1.12.5 install (Steam, other stores or a folder you pick), downloads the chosen Retooled release, patches the game folder in place and starts the game. Besides the default channel it offers debug patches, pull-request builds (`KSP1Retooled/experimental`) and channels you add; the default channel falls back to the GitCode copy (`gitcode.com/ksp1retooled/retooled`) when GitHub cannot be reached.

While the game is patched, its stock files are kept in the `.retooled` folder inside the game folder. **Uninstall** inside the launcher reverts the game from there and deletes that folder. Removing the launcher does not unpatch the game, so click *Uninstall* in it first. `scoop uninstall KSP-Retooled-Launcher` warns if the KSP install chosen in the launcher's settings still has a `.retooled` folder. Steam's *Verify integrity of game files* puts the stock files back but leaves the files Retooled added.

Mods built for 1.12 do not all work on Retooled yet; compatibility problems are tracked in the [issue tracker](https://github.com/KSP1Retooled/retooled/issues). How [`CKAN`](ckan.md) and [`CKAN-NetFx`](ckan-netfx.md) handle a patched game folder has not been checked.

## Portable, without the self-updater

Upstream builds the launcher with [Velopack](https://velopack.io) and ships, for Windows x64 only, an Inno Setup wizard (`-Setup.exe`, per user into `%LOCALAPPDATA%\Programs\KSP Retooled Launcher`) and a portable zip with the same files: Velopack's stub `KSP Retooled Launcher.exe`, its updater `Update.exe`, and the app (self-contained .NET) in `current\`. This package unpacks only `current\` (`extract_dir`), and the shortcut *KSP Retooled Launcher* in Scoop Apps points to `RetooledLauncher.exe` directly.

Without `Update.exe` next to it, Velopack should report the launcher as not installed (as for a copy started with `dotnet run`), so the launcher's own update check only shows that a newer launcher exists instead of downloading it and swapping `current\` on the next start (which it does on Windows when it can update itself). Update with `scoop update KSP-Retooled-Launcher`. Retooled releases (the game patches) are still downloaded and applied from inside the launcher; only the launcher itself is left to Scoop. Velopack's uninstall hook, which deletes the launcher's data, does not exist here either.

`checkver` follows the launcher's GitHub releases. Upstream publishes no hash for the zip, so autoupdate computes it from the download. Releases are not code-signed on Windows (only the macOS builds are signed and notarized).

## Mirror

Upstream's release workflow uploads every release to [GitCode](https://gitcode.com/ksp1retooled/launcher/releases) as well; its 0.2.7 and 0.2.8 zips have the same SHA-256 as the GitHub files. The download there redirects to `file-cdn.gitcode.com`. See [Installing from a mirror](../mirrors.md):

```powershell
.\bin\Use-Mirror.ps1 gesu/KSP-Retooled-Launcher gitcode
```

## Data

| What | Where |
|---|---|
| Settings (`settings.json`: game folder, channel, pre-releases, launch arguments), cached release metadata, downloaded patches | `%LOCALAPPDATA%\KSPRetooled\Launcher` |
| The game's stock files while it is patched, and the patch journal | `.retooled` inside the game folder |

Nothing is in the app folder, so the package has no `persist`; updates and `scoop uninstall -p` leave all of it alone. Delete `%LOCALAPPDATA%\KSPRetooled` by hand to remove the settings and the patch cache.

## Copies installed without Scoop

A fresh install stops if upstream's setup wizard (uninstall key `{68B3C8C6-2AEB-4B71-A36E-3222BD44649E}_is1` under `HKCU`) or the Velopack `Setup.exe` of earlier releases (key `KSPRetooled.Launcher`) has installed the launcher, and also while `RetooledLauncher.exe` runs (`scoop update` and `scoop uninstall` stop then too). That copy updates itself and shares the data folder with this package. Uninstall it in *Settings > Apps > Installed apps*, not with *Uninstall* inside the launcher, which unpatches the game. Its uninstaller deletes `%LOCALAPPDATA%\KSPRetooled\Launcher`: copy that folder aside first and put it back afterwards to keep the settings and the patch cache; the patched game keeps its stock files in `.retooled` either way.

`$env:GESU_ALLOW_EXISTING = '1'` (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)) only lets both copies exist side by side; Scoop does not take the other copy over. Both then read the same settings and see the same patched game.

No other bucket had a package for the launcher (checked Main, Extras and Games, December 2026).

[All packages](../../README.md#packages)
