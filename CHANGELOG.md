# Changelog

Breaking changes in this bucket: packages renamed, removed or split, settings that move, rewrites of the bucket's history, and anything else that needs you to act. New packages and version updates are not listed here; they are in the [README](README.md#packages) and the commit history. Scoop does not show this file, so each entry is also noted on the affected package pages and in their manifests' `notes` (a history rewrite, in the README's install section).

Newest first. Each entry says what changed, whom it affects and what to do.

## 2026-12-05: Universal-ADB-Driver retired

`Universal-ADB-Driver` (added the same day) never installs on Windows 10 and 11: `pnputil` refuses its SHA-1 catalog from 2012 (*No signature was present in the subject*). It is gone from `bucket/` and from [`Android-Drivers-All`](docs/packages/android-drivers-all.md); its manifest is in [`deprecated/`](deprecated/README.md). A failed install leaves only Scoop's record: `scoop uninstall -g Universal-ADB-Driver` removes it. Use [`Google-USB-Driver`](docs/packages/google-usb-driver.md) and the vendors' drivers.

## 2026-12-05: Python is now Python-3

`Python` (added the same day) was renamed `Python-3`, next to `Python-2`; `Python` is now an [alias](docs/packages/python.md) that installs `Python-3`.

**If you installed `gesu/Python` before this change**: switch to `Python-3` and move the packages you installed with pip:

```cmd
scoop uninstall Python
robocopy "%USERPROFILE%\scoop\persist\Python" "%USERPROFILE%\scoop\persist\Python-3" /E /MOVE
scoop install gesu/Python-3
```

```powershell
scoop uninstall Python
robocopy "$env:USERPROFILE\scoop\persist\Python" "$env:USERPROFILE\scoop\persist\Python-3" /E /MOVE
scoop install gesu/Python-3
```

If you imported `install-pep-514.reg`, import it again from `apps\Python-3\current`.

## 2026-12-01: MTKClient is now the latest release

The two MTKClient packages swapped names, following the bucket's [release-channel rule](docs/conventions.md#release-channels): the name without a suffix is the stable releases, and a package built from the repository's current code takes `-Git`.

| Before | Now | What it is |
|---|---|---|
| `MTKClient` | [`MTKClient-Git`](docs/packages/mtkclient-git.md) | Built from upstream's current `main` |
| `MTKClient-Release` | [`MTKClient`](docs/packages/mtkclient.md) | Built from upstream's latest release (v2.1.4.1, March 2026) |

**If you installed `MTKClient` before this date** (upstream `main`): Scoop keeps it, but it no longer updates, because its version (`2.1.4.1-<date>`) counts as newer than the release in the renamed manifest. (With Scoop's `FORCE_UPDATE` setting on, `scoop update` would install the release over it instead.) To stay on `main`, switch to `MTKClient-Git`; the logs (per-device hwparam keys included) are in the old package's persist folder:

```cmd
robocopy "%USERPROFILE%\scoop\persist\MTKClient\logs" "%USERPROFILE%\scoop\persist\MTKClient-Git\logs" /E
scoop uninstall MTKClient
scoop install gesu/MTKClient-Git
```

```powershell
robocopy "$env:USERPROFILE\scoop\persist\MTKClient\logs" "$env:USERPROFILE\scoop\persist\MTKClient-Git\logs" /E
scoop uninstall MTKClient
scoop install gesu/MTKClient-Git
```

To move to the release instead: `scoop uninstall MTKClient`, then `scoop install gesu/MTKClient`; the logs stay where they are. Note that the release's `da seccfg unlock` can brick some devices; `main` has a safer one.

**If you installed `MTKClient-Release`:** its manifest moved to [`deprecated/`](deprecated), so `scoop status` reports it as *Deprecated* and `scoop info MTKClient-Release` shows what to do. It gets no more updates. Switch to `MTKClient`:

```cmd
robocopy "%USERPROFILE%\scoop\persist\MTKClient-Release\logs" "%USERPROFILE%\scoop\persist\MTKClient\logs" /E
scoop uninstall MTKClient-Release
scoop install gesu/MTKClient
```

```powershell
robocopy "$env:USERPROFILE\scoop\persist\MTKClient-Release\logs" "$env:USERPROFILE\scoop\persist\MTKClient\logs" /E
scoop uninstall MTKClient-Release
scoop install gesu/MTKClient
```

A fresh install of either package stops while the other, or an old `MTKClient-Release`, is installed: all of them add the same commands.

## 2026-11-28: History of `main` rewritten

The bucket's history was rewritten and force-pushed, to give that day's commits the title format of Scoop's Main bucket, one manifest per commit. No package changed; your copy of the bucket did.

**Affects:** everyone who added the bucket before 28 November 2026. `scoop update` may fail to pull it (a git error such as *divergent branches* or *Not possible to fast-forward*) or merge the old history back into your copy.

**What to do:** run [`bin/Repair-BucketHistory.ps1`](bin/Repair-BucketHistory.ps1). It finds every copy of this bucket in Scoop's buckets folder (by its GitHub address, whatever name you gave the bucket), saves the copy's current state as a branch `backup/<date>-<time>`, aborts a merge that a failed `scoop update` left half-done, and resets the copy to GitHub's `main`; a copy that is only behind is just fast-forwarded, one that already matches is left alone. It needs git; Scoop is optional (`-Path` repairs any clone). It stops on a copy with uncommitted changes unless you add `-Force`, which stashes them first. Your copy may be the broken one, so download the script first:

```powershell
$script = Join-Path $env:TEMP 'Repair-BucketHistory.ps1'
Invoke-WebRequest -UseBasicParsing 'https://raw.githubusercontent.com/Gesugao-san/scoop-bucket/main/bin/Repair-BucketHistory.ps1' -OutFile $script
powershell -NoProfile -ExecutionPolicy Bypass -File $script -WhatIf   # shows what it would do
powershell -NoProfile -ExecutionPolicy Bypass -File $script
```

Or by hand: reset your copy to GitHub's (use your own bucket name instead of `gesu` if you chose another):

```cmd
git -C "%USERPROFILE%\scoop\buckets\gesu" fetch origin
git -C "%USERPROFILE%\scoop\buckets\gesu" reset --hard origin/main
```

```powershell
git -C "$env:USERPROFILE\scoop\buckets\gesu" fetch origin
git -C "$env:USERPROFILE\scoop\buckets\gesu" reset --hard origin/main
```

Or remove the bucket and add it again (`scoop bucket rm gesu`, then the `scoop bucket add` line from the [README](README.md#usage)); installed packages stay installed. The README's install section carries the same warning, since the history may be rewritten again.
