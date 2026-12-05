# yt-dlp-nightly

| | |
|---|---|
| Manifest | [`bucket/yt-dlp-nightly.json`](../../bucket/yt-dlp-nightly.json) |
| Upstream | [yt-dlp/yt-dlp-nightly-builds](https://github.com/yt-dlp/yt-dlp-nightly-builds) (daily builds of [yt-dlp](https://github.com/yt-dlp/yt-dlp), Unlicense) |
| Install | `scoop install gesu/yt-dlp-nightly # nightly; install one of the two` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=yt-dlp-nightly) (`unigetui://package?manager=scoop&source=gesu&id=yt-dlp-nightly`) |

[`yt-dlp`](yt-dlp.md) on upstream's nightly channel: a build of the master branch, published on days with changes (versions `<date>.<time>`, such as 2026.12.02.154008), so fixes for YouTube and other sites arrive days or weeks before a stable release. Upstream recommends the nightly channel to regular users for that reason. Its other pre-release channel, master builds after every push ([yt-dlp-master-builds](https://github.com/yt-dlp/yt-dlp-master-builds)), has no package here; Scoop's Versions bucket has it as `yt-dlp-master`.

Everything else is as in [`yt-dlp`](yt-dlp.md): the same unpacked zips (`yt-dlp_win.zip`, `yt-dlp_win_arm64.zip`) that do not update themselves, no 32-bit build, [`Deno`](deno.md) in `depends`, [`FFmpeg-yt-dlp`](ffmpeg-yt-dlp.md) in `suggest`, hashes from the release's `SHA2-256SUMS`. `checkver` follows the releases of yt-dlp-nightly-builds. No mirror is known.

Scoop's Versions bucket has [`yt-dlp-nightly`](https://github.com/ScoopInstaller/Versions/blob/master/bucket/yt-dlp-nightly.json) too, with the single-file exe; on 2026-12-03 it was at 2026.11.24.232653 while upstream had published 2026.12.02.154008, and its manifest gives the license as `Freeware` instead of upstream's Unlicense.

## Commands and shortcuts

- `yt-dlp`: the downloader, as in the stable package.

*Scoop Apps* gets a **yt-dlp nightly** shortcut to `yt-dlp-nightly.cmd`, the micro-launcher written at install time (version, common commands, waits for a key).

## Settings and data

As in [`yt-dlp`](yt-dlp.md#settings-and-data), but persisted in `%USERPROFILE%\scoop\persist\yt-dlp-nightly`. To move the settings between the two packages, copy `yt-dlp.conf` and `yt-dlp-plugins` from one persist folder to the other:

```cmd
copy "%USERPROFILE%\scoop\persist\yt-dlp\yt-dlp.conf" "%USERPROFILE%\scoop\persist\yt-dlp-nightly\"
```

```powershell
Copy-Item "$env:USERPROFILE\scoop\persist\yt-dlp\yt-dlp.conf" "$env:USERPROFILE\scoop\persist\yt-dlp-nightly\"
```

The cache (`%USERPROFILE%\.cache\yt-dlp`) is shared with any other copy of yt-dlp.

## Conflicts

`yt-dlp-nightly` and `yt-dlp` add the same `yt-dlp` command, so each `pre_install` stops a fresh install while another Scoop app owns the `yt-dlp` shim (the other package, or `yt-dlp-master` from Versions); `versions/yt-dlp-nightly` has the same name as this package, so Scoop treats the two as the same app. A `yt-dlp` installed without Scoop only gets a warning. See [`yt-dlp`](yt-dlp.md#conflicts).

[All packages](../../README.md#packages)
