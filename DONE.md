# Done

Entries moved out of [`TODO.md`](TODO.md): packages that were added, and entries that were dropped or replaced, newest first, each with what became of it.

## 12 Dec 2026

- [x] **BabelMap**: added as [`BabelMap`](docs/packages/babelmap.md) 16.0.0.6.
- [x] **Reset-Windows-Update-Tool**: [wureset.com](https://wureset.com/) (Manuel Gil). To check: the official download, needs administrator rights.
  Added as [`Reset-Windows-Update-Tool-11`](docs/packages/reset-windows-update-tool-11.md) 11.1.0 (compiled, `Portable.zip`; upstream archived) and [`Reset-Windows-Update-Tool-10`](docs/packages/reset-windows-update-tool-10.md) 10.5.5 (the batch edition from wureset-tools/script-wureset), with the plain name as an alias of `-11`. Both need administrator rights at run time.

## 11 Dec 2026

- [x] **`Samsung-Magician` does not update** (reported 11 Dec 2026; stuck at 9.0.2.500). Cause found: Samsung renamed the file, `Samsung_Magician_installer_Official_9.1.0.230.exe` (lower-case *installer*, uploaded 10 Dec 2026 under `SW/202612/20261210160815011/`), and the `checkver` regex matches only `Installer`. Fix: make the regex case-insensitive and take the file name into the URL (`$matchName`) instead of rebuilding it in `autoupdate`; then check that the 9.1 installer still unpacks the same way.
  Fixed in `Samsung-Magician` 9.1.0.230: the `checkver` regex is case-insensitive and captures the whole file name (`Installer` or `Setup`, any suffix, optional `v`), and autoupdate uses it as found (`$matchFile`).

## 8 Dec 2026

- [x] **Ahwoo Neutrino**: the Ahwoo desktop client ([neutrino.ahwoo.com](https://neutrino.ahwoo.com/), by RocketWerkz; store and launcher for Kitten Space Agency and others), beta, 2026.12.41.1788 (6 Dec 2026). Signed `AhwooInstaller.exe` for win-x64 (57.9 MB) from `https://neutrino.ahwoo.com/download`; also Linux tar.gz. To check: licence, installer type (Velopack/Squirrel? unpackable?), its own updater (a self-updating client: Scoop only installs, `checkver` against the download redirect?), where it keeps settings and games (games stay on uninstall, says the page), name (`Ahwoo-Neutrino` or `Ahwoo`).
  Added as [`Ahwoo`](docs/packages/ahwoo.md) 2026.12.41.1788: Inno Setup 6.7, which nothing unpacks yet, so the official installer runs; the client updates itself.
- [x] **Vulkan SDK**: (LunarG, mixed open-source licences), 1.4.350.0. To check: the Qt installer framework installer, `VULKAN_SDK` and PATH variables, size; global.
  Added as [`Vulkan-SDK`](docs/packages/vulkan-sdk.md) 1.4.363.1: unpacked with `copy_only=1`, per user or global, layers registered under `ExplicitLayers`.

## 6 Dec 2026

- [x] **Ventoy**: multiboot USB: copy ISO, WIM, IMG and VHD files onto the stick and pick one at boot ([ventoy/Ventoy](https://github.com/ventoy/Ventoy), GPL-3.0). Windows zip in releases (`Ventoy2Disk.exe`, also VentoyPlugson for the plugin config); Extras has `ventoy`. To check: x64/x86/arm64 exes in the zip, admin rights (it writes to disks), where it keeps its language and log files (next to the exe: `persist`?), and the shortcuts (Ventoy2Disk, VentoyPlugson, VentoyVlnk).
  Added as [`Ventoy`](docs/packages/ventoy.md) 1.1.19, with the native x64/ARM64 builds copied next to `Ventoy2Disk.exe`.
- [x] **gsudo**: sudo for Windows ([gerardog/gsudo](https://github.com/gerardog/gsudo), MIT): elevates a command or the current shell in the same console, with an optional credentials cache. Portable zip in releases (x64, x86, arm64); Main has `gsudo`. To check: its `sudo` alias vs. Windows 11's own `sudo.exe` (shim only `gsudo`, or also `sudo`?), where `gsudo config` keeps its settings (registry?), and whether it replaces the `sudo` entry above.
  Added as [`gsudo`](docs/packages/gsudo.md) 2.6.1: the command is `gsudo` only, no `sudo` alias.
- [x] **sudo**: (`main/sudo`, psutils, 2020). Windows 11 24H2+ has its own `sudo`; gsudo is the maintained alternative: decide which to package, conflict with Windows' own `sudo.exe`.
  Replaced by [`gsudo`](docs/packages/gsudo.md): psutils' `sudo` is unmaintained since 2020, and Windows 11 24H2+ has its own `sudo.exe`. No package.
