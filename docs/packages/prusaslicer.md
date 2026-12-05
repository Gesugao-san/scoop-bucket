# PrusaSlicer

| | |
|---|---|
| Manifest | [`bucket/PrusaSlicer.json`](../../bucket/PrusaSlicer.json) |
| Upstream | [prusa3d.com/prusaslicer](https://www.prusa3d.com/prusaslicer/) ([prusa3d/PrusaSlicer](https://github.com/prusa3d/PrusaSlicer), AGPL-3.0) |
| Install | `scoop install gesu/PrusaSlicer` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=PrusaSlicer) (`unigetui://package?manager=scoop&source=gesu&id=PrusaSlicer`) |

Prusa Research's slicer for FDM and SLA 3D printers, with profiles for Prusa and many other brands, Prusa Connect and printables.com built in, and a standalone G-code viewer. It is based on Slic3r by Alessandro Ranellucci and is the upstream of [Bambu Studio](bambu-studio.md), which [OrcaSlicer](orcaslicer.md) forked in turn.

The package uses upstream's Windows zip (x64 only) from GitHub Releases, not the installer. `checkver` follows the latest release, so the 3.0 alphas and other pre-releases are skipped.

No mirror: upstream publishes the Windows zip only on GitHub; [prusa3d.com](https://www.prusa3d.com/prusaslicer/) links to the installer.

## Settings folder

Unlike Bambu Studio and OrcaSlicer, PrusaSlicer 2.9 has no portable folder of its own: it always uses `%APPDATA%\PrusaSlicer` unless started with `--datadir` ([source](https://github.com/prusa3d/PrusaSlicer/blob/450d70dd81c9b8990bc6bc8e690e31f82ddceb11/src/CLI/Setup.cpp#L331)). So the package passes it:

- The *PrusaSlicer* and *PrusaSlicer G-code Viewer* shortcuts in Scoop Apps and the `prusa-slicer` command start it with `--datadir "%USERPROFILE%\scoop\apps\PrusaSlicer\current\data"`, which is persisted as `%USERPROFILE%\scoop\persist\PrusaSlicer\data`.
- It holds `PrusaSlicer.ini`, your presets, the downloaded vendor profiles and logs. It survives `scoop update`; `scoop uninstall -p` deletes it.
- Started any other way, PrusaSlicer falls back to `%APPDATA%\PrusaSlicer`: `prusa-slicer.exe` opened from the app folder, file associations and the `prusaslicer://` links from printables.com that PrusaSlicer can register in its Preferences, and *Open G-code viewer* or a new instance started from PrusaSlicer itself if it does not pass `--datadir` on. If settings seem to go missing, that is the reason.

To carry over the settings of a copy installed with upstream's installer, close PrusaSlicer and copy its folder:

```cmd
robocopy "%APPDATA%\PrusaSlicer" "%USERPROFILE%\scoop\persist\PrusaSlicer\data" /E
```

```powershell
robocopy "$env:APPDATA\PrusaSlicer" "$env:USERPROFILE\scoop\persist\PrusaSlicer\data" /E
```

## What the installer would do

- **Runtime:** the zip includes the Visual C++ runtime DLLs. Prusa Connect and the printables.com browser need the [WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/), which Windows 10 and 11 normally have.
- **File associations:** Scoop does not register `.3mf`, `.stl` or `.gcode`. See above for what happens if PrusaSlicer does it from its Preferences.
- **Updates:** PrusaSlicer tells you about new versions on start; install them with `scoop update PrusaSlicer`.

## Copies installed without Scoop

A fresh install only warns if PrusaSlicer is also installed with upstream's installer: the copies have separate folders, and the Scoop copy has its own settings when started from its shortcuts.

The [Extras](https://github.com/ScoopInstaller/Extras) bucket's [`prusaslicer`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/prusaslicer.json) (2.9.7 as of November 2026) installs the same zip without `--datadir`, so it uses `%APPDATA%\PrusaSlicer`. It shares the app folder with `gesu/PrusaSlicer`: `scoop uninstall prusaslicer` first, then `scoop install gesu/PrusaSlicer`, and copy the settings over as shown above.

[All packages](../../README.md#packages)
