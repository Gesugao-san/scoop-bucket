# Changelog

Breaking changes in this bucket: packages renamed, removed or split, settings that move, rewrites of the bucket's history, and anything else that needs you to act. New packages and version updates are not listed here; they are in the [README](README.md#packages) and the commit history. Scoop does not show this file, so each entry is also noted on the affected package pages and in their manifests' `notes` (a history rewrite, in the README's install section).

Newest first. Each entry says what changed, whom it affects and what to do.

## 2026-12-12: Mi-Unlock split by version and language

[`Mi-Unlock`](docs/packages/mi-unlock.md) was the real package (7.6.727.43, English build). Mi Unlock is now one package per build, with the version in its name, and `Mi-Unlock` is an [alias](docs/conventions.md#aliases) of the newest English build:

| Package | Build |
|---|---|
| [`Mi-Unlock-7.6.727.43-EN`](docs/packages/mi-unlock-7.6.727.43-en.md) | what `Mi-Unlock` used to be |
| [`Mi-Unlock-7.6.727.43-CN`](docs/packages/mi-unlock-7.6.727.43-cn.md) | Chinese build, for China-market phones |
| [`Mi-Unlock-6.6.510.37-EN`](docs/packages/mi-unlock-6.6.510.37-en.md), [`-CN`](docs/packages/mi-unlock-6.6.510.37-cn.md) | last 6.x |
| [`Mi-Unlock-6.5.406.31-EN`](docs/packages/mi-unlock-6.5.406.31-en.md) | newest 6.5 |
| [`Mi-Unlock-5.5.224.55-EN`](docs/packages/mi-unlock-5.5.224.55-en.md) | newest 5.5 |

Aliases: `Mi-Unlock` → `Mi-Unlock-7` → `Mi-Unlock-7-EN`; `Mi-Unlock-7-CN`; `Mi-Unlock-6` → `Mi-Unlock-6-EN`; `Mi-Unlock-6-CN`; `Mi-Unlock-6.6` → `Mi-Unlock-6.6-EN`; `Mi-Unlock-6.5` → `Mi-Unlock-6.5-EN`; `Mi-Unlock-5.5` → `Mi-Unlock-5.5-EN`.

**If you installed `Mi-Unlock` before this change**: `scoop update` does not turn it into the alias (the alias's `1.0` is lower than `7.6.727.43`). Reinstall it; `Mi-Unlock-7.6.727.43-EN` imports `config.ini` and `history.ini` from the old persist folder (`%USERPROFILE%\scoop\persist\Mi-Unlock`) on install:

```powershell
scoop uninstall Mi-Unlock
scoop install gesu/Mi-Unlock
```

The *Mi Unlock* shortcut in Scoop Apps becomes *Mi Unlock 7.6.727.43 EN*. The pinned packages have no autoupdate; a new Mi Unlock version gets a package of its own, and moving the aliases to it will be listed here.

## 2026-12-11: OpenClaw split into OpenClaw, OpenClaw-Gateway and OpenClaw-Dashboard

[`OpenClaw`](docs/packages/openclaw.md) used to install the CLI and stand for the Gateway: onboarding with `--install-daemon` and refreshing the Gateway's Scheduled Task after updates. It is now split by role:

| Package | Role |
|---|---|
| `OpenClaw` | the CLI and the code, from npm; still stops and refreshes a running Gateway task around its own updates, since the task runs `node` from its folder |
| [`OpenClaw-Gateway`](docs/packages/openclaw-gateway.md) (new) | registers the Gateway as a Scheduled Task on install, removes it on uninstall, *OpenClaw Gateway* status shortcut |
| [`OpenClaw-Dashboard`](docs/packages/openclaw-dashboard.md) (new) | *OpenClaw Dashboard* shortcut to the Control UI |

**If you installed `OpenClaw` before this change and run the Gateway**: install the Gateway package, which takes the existing task over as it is (nothing is re-registered), so uninstalling it later removes the task cleanly:

```powershell
scoop update OpenClaw
scoop install gesu/OpenClaw-Gateway
scoop install gesu/OpenClaw-Dashboard   # optional
```

Data in `%USERPROFILE%\.openclaw` is not touched. Without `OpenClaw-Gateway`, the Gateway keeps running and updating as before; only `scoop uninstall OpenClaw` now points to `OpenClaw-Gateway` for removing the task.

## 2026-12-10: My nickname and scoop bucket name changed

| Old | New |
|---|---|
| [`Gesugao-san`](https://github.com/Gesugao-san) | [`ges4`](https://github.com/ges4)
| [`scoop-bucket`](https://github.com/Gesugao-san/scoop-bucket) | [`bucket`](https://github.com/ges4/bucket)

### Reason:
Short domain for username, [bucket](https://scoop.sh) and [open](https://github.com/ges4/open) repos and domains.

## 2026-12-07: zapret-discord-youtube-1 and -2

Flowseal released zapret-discord-youtube 2.0 as stable, on zapret2. The packages now carry the major version in their name, and the plain name is an [alias](docs/conventions.md#aliases) of the newest:

| Old package | Now the real package | The old name now installs |
|---|---|---|
| `zapret-discord-youtube` (1.x) | [`zapret-discord-youtube-1`](docs/packages/zapret-discord-youtube-1.md) | **`zapret-discord-youtube-2`**, the 2.x line |
| `zapret-discord-youtube-rc` (2.x release candidates) | [`zapret-discord-youtube-2`](docs/packages/zapret-discord-youtube-2.md), now following stable 2.x | `zapret-discord-youtube-2` |

The shortcuts in Scoop Apps are now *zapret-discord-youtube-1* and *-2*; the `zapret-discord-youtube` command stays.

**If you installed one of the old names before this change**: stop the bypass and switch, in an elevated shell. The new package copies your lists, the Game Filter setting (and for 2.x the YouTube WS setting) from the old persist folder on its first install:

```powershell
zapret-discord-youtube stop
scoop uninstall -g zapret-discord-youtube          # or zapret-discord-youtube-rc; removes its 'zapret' service
scoop install -g gesu/zapret-discord-youtube-1     # stay on 1.x
scoop install -g gesu/zapret-discord-youtube-2     # or move to 2.x (zapret2)
```

Then install the service again from the service manager (*Install Service*). The old persist folder stays; delete `%ProgramData%\scoop\persist\zapret-discord-youtube` (or `-rc`) when you no longer need it.

## 2026-12-07: DotNet-SDK is now DotNet-SDK-11

`DotNet-SDK` was renamed [`DotNet-SDK-11`](docs/packages/dotnet-sdk-11.md), following the [major-version naming](docs/conventions.md#aliases); `DotNet-SDK` is now an [alias](docs/packages/dotnet-sdk.md) of the newest SDK line and moves to the next one when it comes out. Its micro-launcher and shortcut are now `DotNet-SDK-11.cmd` and *.NET SDK 11*.

**If you installed `gesu/DotNet-SDK` before this change**: the SDK itself is installed machine-wide and stays where it is; only Scoop's record moves. In an elevated shell:

```powershell
scoop uninstall -g DotNet-SDK
scoop install -g gesu/DotNet-SDK-11
```

The second command finds the SDK already installed and only records the package.

## 2026-12-07: Major version names and aliases

Packages with several major versions now carry the major version in their name, and the plain name is an [alias](docs/conventions.md#aliases) of the newest one. Old names stay as aliases of the new ones.

| Old real package | Now the real package | The old name now installs |
|---|---|---|
| `Paint.NET` | [`Paint.NET-5`](docs/packages/paint.net-5.md) | `Paint.NET-5` |
| `Twine` | [`Twine-2`](docs/packages/twine-2.md) | `Twine-2` |
| `MiFlash` | [`MiFlash-2020`](docs/packages/miflash-2020.md) | **`MiFlash-2022`**, the newest build (not published by Xiaomi) |
| `VCRedist-2005` … `VCRedist-2013` | [`VCRedist-8`](docs/packages/vcredist-8.md) … [`VCRedist-12`](docs/packages/vcredist-12.md) (the runtime's own major version) | the same runtime |
| `VSTOR-2010` | [`VSTOR-4`](docs/packages/vstor-4.md) | `VSTOR-4` |
| `AspNet-4.8` | [`AspNet-4`](docs/packages/aspnet-4.md) | `AspNet-4` |

New aliases with no old package behind them: `VSTOR`, `AspNet`, `DotNet-Desktop`, `DotNet-Desktop-3`, `DotNet-Runtime`, `DotNet-Runtime-2`, `DotNet-AspNetCore-2`, `DotNet-AspNetCore-3`, `XNA-3`.

**If you installed one of the old names before this change**, Scoop keeps the old install as it is: the alias is version `1.0`, lower than yours, so `scoop update` does not replace it. Switch to the new name.

Paint.NET (settings and plugins in `persist`):

```cmd
scoop uninstall Paint.NET
robocopy "%USERPROFILE%\scoop\persist\Paint.NET" "%USERPROFILE%\scoop\persist\Paint.NET-5" /E /MOVE
scoop install gesu/Paint.NET-5
```

```powershell
scoop uninstall Paint.NET
robocopy "$env:USERPROFILE\scoop\persist\Paint.NET" "$env:USERPROFILE\scoop\persist\Paint.NET-5" /E /MOVE
scoop install gesu/Paint.NET-5
```

MiFlash: the same with `MiFlash` and `MiFlash-2020` (its `persist` holds only `log`). Twine keeps its stories in `Documents\Twine` and `%APPDATA%\Twine`, so `scoop uninstall Twine` and `scoop install gesu/Twine-2` are enough.

The runtimes (`VCRedist-*`, `VSTOR-2010`, `AspNet-4.8`) are global and keep nothing in `persist`: in an elevated shell, `scoop uninstall -g <old name>`, then `scoop install -g gesu/<new name>`. Uninstalling through Scoop does not remove the runtime from Windows, and the new package installs it only where Windows lacks it.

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
Invoke-WebRequest -UseBasicParsing 'https://raw.githubusercontent.com/ges4/bucket/main/bin/Repair-BucketHistory.ps1' -OutFile $script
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
