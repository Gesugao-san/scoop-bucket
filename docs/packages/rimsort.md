# RimSort

| | |
|---|---|
| Manifest | [`bucket/RimSort.json`](../../bucket/RimSort.json) |
| Upstream | [RimSort/RimSort](https://github.com/RimSort/RimSort) (GPL-3.0-or-later) |
| Install | `scoop install gesu/RimSort` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=RimSort) (`unigetui://package?manager=scoop&source=gesu&id=RimSort`) |

RimSort: a mod manager for RimWorld. It sorts the load order from the mods' declared dependencies and community rules, warns about missing dependencies and incompatibilities, keeps named mod lists, downloads and updates Steam Workshop mods without Steam through SteamCMD, and can compress textures with the bundled [todds](https://github.com/todds-encoder/todds). *Scoop Apps* gets **RimSort**. x64 only.

Downloads the Windows zip from the GitHub release; upstream publishes no hash.

## Settings and data

RimSort keeps everything it writes in `%LOCALAPPDATA%\RimSort` (settings, mod lists, databases, backups, the browser profile of its Workshop browser, and its SteamCMD with the Workshop mods it downloaded, which can grow to gigabytes), outside Scoop: nothing to persist, and it survives updates and uninstall. Logs are in `%LOCALAPPDATA%\RimSort\Logs`.

Scoop's Games bucket persists a `User Files` folder next to the exe, which older RimSort versions used; current versions do not write there, so the leftover folder of `games/rimsort` (`%USERPROFILE%\scoop\persist\rimsort`) can be deleted after checking that it holds nothing you need.

## Updates

RimSort can update itself, which would write into Scoop's app folder; update with `scoop update RimSort` instead, and turn off the update check in its settings if it keeps asking. `scoop update` stops while RimSort runs.

[All packages](../../README.md#packages)
