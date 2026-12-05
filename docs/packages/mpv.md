# mpv

| | |
|---|---|
| Manifest | [`bucket/mpv.json`](../../bucket/mpv.json) |
| Upstream | [mpv-player/mpv](https://github.com/mpv-player/mpv) ([mpv.io](https://mpv.io), GPL-2.0-or-later for these builds) |
| Install | `scoop install gesu/mpv` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=mpv) (`unigetui://package?manager=scoop&source=gesu&id=mpv`) |

Free and open-source media player, a fork of MPlayer and mplayer2: plays nearly every audio and video format through FFmpeg, renders with libplacebo (GPU shaders, HDR tone mapping, interpolation), has a minimal on-screen controller instead of menus and is driven by the keyboard, `mpv.conf` and `input.conf`. It is scriptable in Lua and JavaScript, and plays URLs of YouTube and other sites through [`yt-dlp`](yt-dlp.md).

## Build

mpv publishes official Windows builds in its GitHub releases; older guides point to third-party builds such as shinchiro's. The package takes the MinGW builds: `x86_64-w64-mingw32-full` for x64 and `aarch64-w64-mingw32-full` for ARM64, single static executables (`mpv.exe` and the console wrapper `mpv.com`) plus the libbluray Java files, and `i686-w64-mingw32` for 32-bit Windows, which has no `-full` build and ships its libraries as DLLs. The *full* builds are linked with GPL components, so their license is GPL-2.0-or-later (`LICENSE.GPL` in the zip), not mpv's LGPL-2.1 option. Upstream also publishes MSVC builds and `libmpv` zips, which this package does not use.

The releases carry no checksums for the player zips, so Excavator computes the hashes. Autoupdate follows the release tags (`v0.42.0`). Mirror: SourceForge's copy of the GitHub releases (project `mpv.mirror`, not run by the developers) has the same files, listed in [`mirrors.psd1`](../../mirrors.psd1): `.\bin\Use-Mirror.ps1 gesu/mpv sourceforge` (see [Installing from a mirror](../mirrors.md)). Its zips were not compared with GitHub's: the download did not finish in time.

## Dependencies

- **yt-dlp** (`suggest`): mpv plays URLs (`mpv https://www.youtube.com/watch?v=...`) through its `ytdl_hook`, which runs `yt-dlp` from the `PATH`. Scoop suggests [`gesu/yt-dlp`](yt-dlp.md).
- **chapterskip** (`suggest`): [`gesu/mpv-chapterskip`](mpv-chapterskip.md) skips chapters by their title, among them the SponsorBlock chapters that `yt-dlp --sponsorblock-mark` writes into downloaded files.

## Commands and shortcuts

- `mpv`: the player; the shim runs `mpv.com`, which keeps mpv's terminal output in the console.

*Scoop Apps* gets an **mpv** shortcut to `mpv.exe`, which opens an empty window that plays files dropped on it.

## Settings and data

- `portable_config` next to `mpv.exe` is mpv's [portable configuration](https://mpv.io/manual/stable/#files-on-windows): `mpv.conf`, `input.conf`, `scripts`, `script-opts`, `fonts`, `watch_later` and the rest. Once that folder exists, mpv reads only it and ignores `%APPDATA%\mpv`. The package persists it, in `%USERPROFILE%\scoop\persist\mpv\portable_config`.
- On the first install, when `%APPDATA%\mpv` exists, `pre_install` copies it into `portable_config`, so a standalone copy's settings, scripts and saved positions carry over. `%APPDATA%\mpv` itself stays; delete it when you no longer need it.
- File associations and AutoPlay handlers are left to upstream's `mpv-register.bat` (run as administrator), which writes them for the `current` folder, so they survive updates. Run `mpv-unregister.bat` before uninstalling:

```cmd
"%USERPROFILE%\scoop\apps\mpv\current\mpv-register.bat"
```

```powershell
& "$env:USERPROFILE\scoop\apps\mpv\current\mpv-register.bat"
```

## Conflicts

- `extras/mpv` has the same name: Scoop treats it and `gesu/mpv` as the same app, so it never stands next to this package. Run `scoop uninstall mpv` first, then install the other one; both persist `portable_config` under the same name, so the settings stay.
- Another Scoop app that owns an `mpv` shim stops a fresh install (checked with [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1)): Scoop overwrites the shim with the app installed last, and uninstalling either one deletes it. Apps that put their folder on the `PATH` instead of a shim (as `extras/mpv` does) are not detected; with both installed, whichever comes first on the `PATH` answers `mpv`.
- An `mpv` installed without Scoop and found on the `PATH` only gets a warning: both copies work, and whichever comes first on the `PATH` answers `mpv`.

[All packages](../../README.md#packages)
