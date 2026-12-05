# MTKClient-Git

| | |
|---|---|
| Manifest | [`bucket/MTKClient-Git.json`](../../bucket/MTKClient-Git.json) |
| Upstream | [bkerler/mtkclient](https://github.com/bkerler/mtkclient) |
| Install | `scoop install gesu/MTKClient-Git            # upstream main; builds with uv, needs internet` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=MTKClient-Git) (`unigetui://package?manager=scoop&source=gesu&id=MTKClient-Git`) |

[`MTKClient`](mtkclient.md) built from upstream's current `main` instead of the latest release. Same commands, build, USB drivers and logs as `MTKClient` (see its page); the shortcut is *MTKClient (Git)*.

## Renamed on 2026-12-01

This package was `MTKClient`. The name without a suffix now holds the latest release, by the bucket's [release-channel rule](../conventions.md#release-channels); `-Git` marks a package built from the repository's current code, and it takes the case of the base name. What to do is in the [CHANGELOG](../../CHANGELOG.md#2026-12-01-mtkclient-is-now-the-latest-release).

## Tracks `main`

The last release, v2.1.4.1, is from 18 March 2026; `main` has since gained a safer `seccfg` unlock (the old one bricked some devices; `--critical` brings it back) and Windows USB fixes (bundled libusb, fallback to UsbDk on *Access denied*). The version is the last release tag plus the UTC time of the newest commit on `main` (`2.1.4.1-20261125.1722`), and the URL is pinned to that commit; `checkver` asks the GitHub API for both. `uv sync` installs the dependency versions pinned in that commit's `uv.lock`.

Only one of `MTKClient-Git` and `MTKClient` can be installed: both add the same commands, so each manifest's `pre_install` stops if the other (or an old `MTKClient-Release`) is installed. `logs` is persisted in `%USERPROFILE%\scoop\persist\MTKClient-Git\logs`.

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
