# FFmpeg-yt-dlp

| | |
|---|---|
| Manifest | [`bucket/FFmpeg-yt-dlp.json`](../../bucket/FFmpeg-yt-dlp.json) |
| Upstream | [yt-dlp/FFmpeg-Builds](https://github.com/yt-dlp/FFmpeg-Builds) (builds of [FFmpeg](https://ffmpeg.org) by the yt-dlp team; build scripts MIT, binaries GPL-3.0-or-later) |
| Install | `scoop install gesu/FFmpeg-yt-dlp` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=FFmpeg-yt-dlp) (`unigetui://package?manager=scoop&source=gesu&id=FFmpeg-yt-dlp`) |

FFmpeg's `ffmpeg`, `ffprobe` and `ffplay` (converting, cutting, merging, inspecting and playing video and audio), built by the yt-dlp team for use with [`yt-dlp`](yt-dlp.md), which suggests this package. yt-dlp needs ffmpeg to merge separate video and audio streams (the best formats on YouTube come that way), to extract and convert audio, and to embed subtitles, thumbnails and metadata; it finds `ffmpeg` and `ffprobe` on the `PATH`. The builds work as an ordinary FFmpeg too.

Upstream's README still mentions builds of FFmpeg's latest release branch, but its releases now carry only builds of FFmpeg's master branch (versions `N-<commit number>-g<hash>`), dated `autobuild-<date>-<time>` releases (about one a day) plus a rolling `latest` release with fixed file names; it says it no longer applies its own patches. The package follows the dated releases, so every version has fixed URLs and hashes; its version is `<date>-<commit number>-g<hash>`, as in Scoop's Versions bucket. These are development builds of FFmpeg: there is no stable channel to put next to them.

Downloads the GPL builds with shared libraries (`...-win64-gpl-shared.zip`, `win32`, `winarm64`): `ffmpeg.exe`, `ffprobe.exe` and `ffplay.exe` share one set of DLLs in `bin`, which takes about 237 MB unpacked (93 MB to download for x64) instead of about 530 MB (206 MB) for the static build, where each exe carries every library. The zips also have FFmpeg's headers and import libraries (`include`, `lib`) and its HTML documentation (`doc`). `checkver` reads the release list through the GitHub API (Excavator has a token) and takes the newest dated x64 shared build; autoupdate takes the hashes from the release's `checksums.sha256`. No mirror is known.

## Commands and shortcuts

- `ffmpeg`, `ffprobe`, `ffplay`: shims for the exes in `bin`; the DLLs next to them are found because the shims start the exes where they are.

*Scoop Apps* gets a **FFmpeg (yt-dlp builds)** shortcut. `ffmpeg.exe` without arguments prints a short usage line and exits, so the shortcut opens `FFmpeg-yt-dlp.cmd`, a micro-launcher written at install time that shows the version and common commands and waits for a key.

## Settings and data

None: FFmpeg keeps no settings, and the package persists nothing.

## Conflicts

Scoop has many FFmpeg packages with the same three commands: [`main/ffmpeg`](https://github.com/ScoopInstaller/Main/blob/master/bucket/ffmpeg.json) (Gyan's release builds), [`main/ffmpeg-shared`](https://github.com/ScoopInstaller/Main/blob/master/bucket/ffmpeg-shared.json), and in [Versions](https://github.com/ScoopInstaller/Versions) `ffmpeg-nightly`, `ffmpeg-gyan-nightly`, `ffmpeg-yt-dlp-nightly` (the same upstream, static build) and `ffmpeg-shared-yt-dlp-nightly` (the same files as this package). On a fresh install, `pre_install` runs [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1):

- If another Scoop app owns an `ffmpeg`, `ffprobe` or `ffplay` shim, the install stops: Scoop overwrites the shims with the app installed last, and uninstalling either one deletes them.
- An `ffmpeg.exe` (or `ffprobe.exe`, `ffplay.exe`) installed without Scoop and found on the `PATH` only gets a warning: both copies work, and whichever folder comes first on the `PATH` answers.

[All packages](../../README.md#packages)
