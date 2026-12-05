# mpv-chapterskip

| | |
|---|---|
| Manifest | [`bucket/mpv-chapterskip.json`](../../bucket/mpv-chapterskip.json) |
| Upstream | [po5/chapterskip](https://github.com/po5/chapterskip) (no license) |
| Install | `scoop install gesu/mpv-chapterskip` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=mpv-chapterskip) (`unigetui://package?manager=scoop&source=gesu&id=mpv-chapterskip`) |

[mpv](mpv.md) script that skips chapters by their title: when playback reaches a chapter whose title matches one of the categories listed in `skip`, it seeks to the next chapter that does not match (or to the next file of the playlist). Built-in categories cover anime-style openings, endings, prologues and previews; custom ones are Lua patterns. This package sets it up to skip the SponsorBlock chapters that [`yt-dlp`](yt-dlp.md) writes into downloaded videos with `--sponsorblock-mark` (`[SponsorBlock]: Sponsor`, `[SponsorBlock]: Intermission/Intro Animation` and so on).

## Build

The script is a single file, `chapterskip.lua`. The repository has no releases, no tags and no license file, and its newest commit is from September 2022. The package downloads the file from `raw.githubusercontent.com`, pinned to that commit; its version is the UTC time of the commit (`20220908.1730`), and `checkver` reads the newest commit on `master` from the GitHub API, as [`EDLClient-Loaders`](edlclient-loaders.md) does. Without a license, the package only downloads the file from upstream, and `license` says `Unknown`.

The name keeps the `mpv-` prefix so the script is found next to mpv in Scoop and UniGetUI.

## Dependencies

- **mpv** (`depends`): [`gesu/mpv`](mpv.md). `extras/mpv` works too: Scoop treats it as the same app, and it persists `portable_config` the same way. `pre_install` stops when `apps\mpv\current\portable_config` is missing (no mpv, or one that keeps its settings elsewhere), before anything is copied. A global install (`-g`) needs a global mpv.

## Commands and shortcuts

No command. *Scoop Apps* gets an **mpv chapterskip** shortcut to `mpv-chapterskip.cmd`, a micro-launcher written at install time that says what the script does, shows where it and its settings are, prints `chapterskip.conf` and waits for a key.

## Settings and data

- `post_install` copies `chapterskip.lua` into mpv's `portable_config\scripts` (`%USERPROFILE%\scoop\persist\mpv\portable_config\scripts`), where mpv loads it on the next start. The uninstaller removes it again; `scoop update` does both, so the copy always matches the package.
- On the first install it also writes `portable_config\script-opts\chapterskip.conf`:

  ```ini
  categories=sponsorblock>^%[SponsorBlock%]
  skip=sponsorblock
  ```

  `categories` defines a category `sponsorblock` for chapters whose title starts with `[SponsorBlock]`; `skip` lists the categories to skip, separated by `;` (add `opening;ending` and so on). The patterns are Lua patterns, so `[`, `]`, `(`, `)`, `.`, `%`, `-`, `+`, `*`, `?`, `^` and `$` are escaped with `%`, not `\`. With `skip_once=yes` (the default) each chapter is skipped only once per file, so seeking back into it plays it. Updates and uninstall leave the file alone; delete it to get the default back on the next install.
- To have yt-dlp mark the segments as chapters: `yt-dlp --sponsorblock-mark all --embed-chapters <URL>` (or put both options into `yt-dlp.conf`). `--sponsorblock-remove` cuts them out of the file instead, which needs no script.

[All packages](../../README.md#packages)
