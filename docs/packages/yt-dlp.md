# yt-dlp

| | |
|---|---|
| Manifest | [`bucket/yt-dlp.json`](../../bucket/yt-dlp.json) |
| Upstream | [yt-dlp/yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense) |
| Install | `scoop install gesu/yt-dlp` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=yt-dlp) (`unigetui://package?manager=scoop&source=gesu&id=yt-dlp`) |

Command-line downloader of video and audio from YouTube and [thousands of other sites](https://github.com/yt-dlp/yt-dlp/blob/HEAD/supportedsites.md), a fork of youtube-dl that has long since replaced it: format selection and sorting, playlists and channels, subtitles, chapters, SponsorBlock, cookies from browsers, post-processing with ffmpeg, plugins. This package follows stable releases; [`yt-dlp-nightly`](yt-dlp-nightly.md) follows upstream's daily builds.

## Build

Upstream publishes two kinds of Windows build, both made with PyInstaller. The single-file `yt-dlp.exe` (used by Scoop's Main bucket) unpacks its Python runtime into a temporary folder on every start and can replace itself with `yt-dlp -U`. The package takes the other kind, the unpacked zips `yt-dlp_win.zip` (x64) and `yt-dlp_win_arm64.zip`: `yt-dlp.exe` with an `_internal` folder next to it. It starts faster, since nothing is unpacked, and does not update itself (`yt-dlp -U` answers that auto-update is not supported for unpackaged executables), so only Scoop changes the files. The zip carries the optional Python packages too, among them `yt-dlp-ejs` (the scripts for YouTube's JavaScript challenges) and `curl_cffi` (browser impersonation, `--impersonate`).

There is no 32-bit package: [`Deno`](deno.md), which it depends on, has no 32-bit Windows build, and upstream's 32-bit build lacks `curl_cffi`. Main's [`yt-dlp`](https://github.com/ScoopInstaller/Main/blob/master/bucket/yt-dlp.json) still has one.

Autoupdate takes the hashes from the release's `SHA2-256SUMS`. Mirror: SourceForge's copy of the GitHub releases (project `yt-dlp.mirror`, not run by the developers) has the same x64 zip (same SHA-256 for 2026.11.23), listed in [`mirrors.psd1`](../../mirrors.psd1): `.\bin\Use-Mirror.ps1 gesu/yt-dlp sourceforge` (see [Installing from a mirror](../mirrors.md)). The ARM64 zip there was not checked: the download did not finish in time.

## Dependencies

- **Deno** (`depends`): YouTube hides the URLs of its formats behind JavaScript challenges (signature and `n` parameter), which yt-dlp solves with its [EJS](https://github.com/yt-dlp/yt-dlp/wiki/EJS) scripts in an external JavaScript runtime. Without one, YouTube gives few formats or none. yt-dlp supports Deno, Node.js, Bun and QuickJS, but only enables Deno by default, which runs the scripts in its sandbox; it finds `deno` on the `PATH`. `main/deno` satisfies the dependency as well as [`gesu/Deno`](deno.md).
- **ffmpeg** (`suggest`): needed to merge separate video and audio streams (YouTube's best formats come that way; without ffmpeg yt-dlp falls back to the best single file, often 360p), to extract and convert audio (`-x`), and to embed subtitles, thumbnails and metadata. Scoop suggests [`gesu/FFmpeg-yt-dlp`](ffmpeg-yt-dlp.md), the yt-dlp team's builds; any ffmpeg on the `PATH` works.

## Commands and shortcuts

- `yt-dlp`: the downloader.

*Scoop Apps* gets a **yt-dlp** shortcut. `yt-dlp.exe` without a URL prints a usage line and exits, so the shortcut opens `yt-dlp.cmd`, a micro-launcher written at install time that shows the version and common commands and waits for a key.

## Settings and data

- `yt-dlp.conf` next to `yt-dlp.exe` is yt-dlp's *portable configuration*, read before the user's own (`%APPDATA%\yt-dlp\config` and the other places listed in [Configuration](https://github.com/yt-dlp/yt-dlp#configuration)). The package persists it, in `%USERPROFILE%\scoop\persist\yt-dlp`, and on the first install writes a template with a few commented examples (Scoop would otherwise make a folder of that name). One option per line, as on the command line; paths may use `~` and environment variables.
- `yt-dlp-plugins` next to `yt-dlp.exe` holds [plugins](https://github.com/yt-dlp/yt-dlp#plugins) for this copy (`yt-dlp-plugins\<package>\yt_dlp_plugins\...`); persisted too.
- The cache (YouTube's player code, solved challenges and the like) goes to `%USERPROFILE%\.cache\yt-dlp` (or `%XDG_CACHE_HOME%\yt-dlp`, or `--cache-dir`), outside the Scoop folder; `yt-dlp --rm-cache-dir` empties it.

From a standalone copy, copy its `yt-dlp.conf` (next to the old exe, or keep using `%APPDATA%\yt-dlp\config`, which this package also reads) and its `yt-dlp-plugins` folder into the persist folder:

```cmd
copy "<old folder>\yt-dlp.conf" "%USERPROFILE%\scoop\persist\yt-dlp\"
```

```powershell
Copy-Item '<old folder>\yt-dlp.conf' "$env:USERPROFILE\scoop\persist\yt-dlp\"
```

## Conflicts

- `main/yt-dlp` has the same name: Scoop treats it and `gesu/yt-dlp` as the same app. Run `scoop uninstall yt-dlp` first, then install the other one; its persist folder has the same name, so `yt-dlp.conf` stays.
- [`yt-dlp-nightly`](yt-dlp-nightly.md) (this bucket or Versions) and Versions' `yt-dlp-master` add the same `yt-dlp` command. On a fresh install, `pre_install` runs [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) and stops while another Scoop app owns the `yt-dlp` shim: Scoop overwrites the shim with the app installed last, and uninstalling either one deletes it.
- A `yt-dlp` installed without Scoop and found on the `PATH` (pip, winget, an exe dropped in a folder on the `PATH`) only gets a warning: both copies work, and whichever comes first on the `PATH` answers `yt-dlp`.

[All packages](../../README.md#packages)
