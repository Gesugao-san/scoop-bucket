# Bambu Studio

| | |
|---|---|
| Manifest | [`bucket/Bambu-Studio.json`](../../bucket/Bambu-Studio.json) |
| Upstream | [bambulab/BambuStudio](https://github.com/bambulab/BambuStudio) (AGPL-3.0) |
| Install | `scoop install gesu/Bambu-Studio` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Bambu-Studio) (`unigetui://package?manager=scoop&source=gesu&id=Bambu-Studio`) |

Bambu Lab's slicer for its own and other FDM 3D printers: projects with several plates, AMS multi-material painting, and printer control over the LAN or Bambu's cloud. It is a fork of [PrusaSlicer](prusaslicer.md), which comes from Slic3r; [OrcaSlicer](orcaslicer.md) is in turn a fork of Bambu Studio. Bambu Studio has been drifting away from PrusaSlicer for years and only picks up some of its changes.

The package uses upstream's Windows zip (x64 only, no ARM64 build) from GitHub Releases, not the installer. `checkver` reads the latest release through GitHub's API, so public betas (marked as pre-releases) are skipped. The version keeps upstream's tag format (`02.09.02.62`), because the download's file name carries a build time stamp that only the release can tell; Scoop compares such versions correctly.

No mirror: upstream publishes the Windows zip only on GitHub. [bambulab.com](https://bambulab.com/en/download/studio) links to the installer.

## Portable mode

Bambu Studio checks for a folder named `configuration` next to `bambu-studio.exe` and, if it is there, keeps everything in it instead of `%APPDATA%\BambuStudio` ([source](https://github.com/bambulab/BambuStudio/blob/23a33758933e712c6041e1f8f135f7d6b50004aa/src/BambuStudio.cpp#L9466-L9471)). The package creates it and persists it:

- `%USERPROFILE%\scoop\persist\Bambu-Studio\configuration` holds `BambuStudio.conf`, your printer, filament and process presets, the downloaded system profiles, logs and the Bambu networking plugin.
- It survives `scoop update`; `scoop uninstall -p` deletes it.
- Unlike the default location, this works the same for every way of starting Bambu Studio, because the check runs in the program itself.

To carry over the settings of a copy installed with upstream's installer, close Bambu Studio and copy its folder:

```cmd
robocopy "%APPDATA%\BambuStudio" "%USERPROFILE%\scoop\persist\Bambu-Studio\configuration" /E /XD log
```

```powershell
robocopy "$env:APPDATA\BambuStudio" "$env:USERPROFILE\scoop\persist\Bambu-Studio\configuration" /E /XD log
```

Some caches (WebView2 data for the built-in home page and MakerWorld) may still go to `%LOCALAPPDATA%`; `persist` does not cover them.

## Networking plugin

Printing over the network, the camera and the Bambu cloud need Bambu's proprietary networking plugin, which Bambu Studio offers to download on its first start. It goes into the persisted folder, so it is downloaded once, not after every update. Without it you can still slice and print from an SD card.

## What the installer would do

- **Runtime:** Bambu Studio needs the Microsoft Visual C++ 2015–2022 x64 runtime (`MSVCP140.dll`, `VCRUNTIME140.dll`, `CONCRT140.dll`), which the zip does not include. Most PCs already have it; otherwise `scoop install extras/vcredist2022` (suggested by the manifest). It also needs the [WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/), which Windows 10 and 11 normally have.
- **File associations and links:** Scoop does not register `.3mf`, `.stl` or `.step`, or the links that "Open in Bambu Studio" on MakerWorld uses. If you let Bambu Studio associate files in its Preferences, the entries point to the version folder (`apps\Bambu-Studio\<version>`), not to `current`, so do it again after `scoop update` and before `scoop cleanup`.

## Copies installed without Scoop

A fresh install only warns if Bambu Studio is also installed with upstream's installer: the two copies have separate folders and separate settings, so nothing conflicts. The warning points to the commands above for copying the settings.

The [Extras](https://github.com/ScoopInstaller/Extras) bucket's [`bambu-studio`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/bambu-studio.json) (02.09.02.62 as of November 2026) installs the same zip without portable mode, so it uses `%APPDATA%\BambuStudio`. Scoop is case-insensitive, so `extras/bambu-studio` and `gesu/Bambu-Studio` share the app folder: `scoop uninstall bambu-studio` first, then `scoop install gesu/Bambu-Studio`, and copy the settings over as shown above.

[All packages](../../README.md#packages)
