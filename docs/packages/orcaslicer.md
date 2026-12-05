# OrcaSlicer

| | |
|---|---|
| Manifest | [`bucket/OrcaSlicer.json`](../../bucket/OrcaSlicer.json) |
| Upstream | [orcaslicer.com](https://www.orcaslicer.com) ([OrcaSlicer/OrcaSlicer](https://github.com/OrcaSlicer/OrcaSlicer), AGPL-3.0) |
| Install | `scoop install gesu/OrcaSlicer` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=OrcaSlicer) (`unigetui://package?manager=scoop&source=gesu&id=OrcaSlicer`) |

A community slicer for FDM 3D printers of many brands (Bambu Lab, Prusa, Voron, Creality, Qidi and more), with built-in calibration tests (flow rate, pressure advance, temperature, retraction). It started as a fork of [Bambu Studio](bambu-studio.md), which comes from [PrusaSlicer](prusaslicer.md); vendors such as Flashforge base their own slicers on it in turn. The repository moved from `SoftFever/OrcaSlicer` to the `OrcaSlicer` organisation; GitHub redirects the old address.

The package uses upstream's portable zips from GitHub Releases, for x64 and ARM64, not the installers. `checkver` follows the latest release, so alphas, betas and release candidates are skipped.

No mirror: upstream publishes the Windows zips only on GitHub.

## Portable mode

On Windows, OrcaSlicer uses a folder named `data_dir` next to `orca-slicer.exe` instead of `%APPDATA%\OrcaSlicer` if that folder exists ([source](https://github.com/OrcaSlicer/OrcaSlicer/blob/f92a7c065c5718b8ef1baac1cd704df2911238f4/src/slic3r/GUI/GUI_App.cpp#L2774-L2776)); upstream's portable zips are meant to be used this way. The package creates it and persists it:

- `%USERPROFILE%\scoop\persist\OrcaSlicer\data_dir` holds `OrcaSlicer.conf`, your presets, the system profiles, logs and the optional Bambu networking plugin.
- It survives `scoop update`; `scoop uninstall -p` deletes it.

To carry over the settings of a copy installed with upstream's installer, close OrcaSlicer and copy its folder:

```cmd
robocopy "%APPDATA%\OrcaSlicer" "%USERPROFILE%\scoop\persist\OrcaSlicer\data_dir" /E /XD log
```

```powershell
robocopy "$env:APPDATA\OrcaSlicer" "$env:USERPROFILE\scoop\persist\OrcaSlicer\data_dir" /E /XD log
```

## What the installer would do

- **Runtime:** the zips include the Visual C++ runtime DLLs. OrcaSlicer needs the [WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/), which Windows 10 and 11 normally have.
- **File associations and links:** Scoop does not register `.3mf`, `.stl` or `.step`, or the links behind "Open in OrcaSlicer" on model sites. If you let OrcaSlicer associate files in its Preferences, the entries point to the version folder, not to `current`, so do it again after `scoop update` and before `scoop cleanup`.

## Copies installed without Scoop

A fresh install only warns if OrcaSlicer is also installed with upstream's installer: the copies have separate folders and settings.

The [Extras](https://github.com/ScoopInstaller/Extras) bucket's [`orcaslicer`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/orcaslicer.json) (2.5.2 as of November 2026) installs the same zips without a `data_dir` folder, so it uses `%APPDATA%\OrcaSlicer`. It shares the app folder with `gesu/OrcaSlicer`: `scoop uninstall orcaslicer` first, then `scoop install gesu/OrcaSlicer`, and copy the settings over as shown above.

[All packages](../../README.md#packages)
