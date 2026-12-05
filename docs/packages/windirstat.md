# WinDirStat

| | |
|---|---|
| Manifest | [`bucket/WinDirStat.json`](../../bucket/WinDirStat.json) |
| Upstream | [windirstat/windirstat](https://github.com/windirstat/windirstat) (GPL-2.0) |
| Install | `scoop install gesu/WinDirStat` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=WinDirStat) (`unigetui://package?manager=scoop&source=gesu&id=WinDirStat`) |

WinDirStat shows where disk space goes: a directory tree, a list of file types and a treemap of every file, with duplicate, large-file and old-file search and cleanup actions. Version 2.x is a maintained rewrite of the classic tool (releases every few weeks in 2026). The release's `WinDirStat.7z` holds `x64`, `x86` and `arm64` builds; Scoop takes the one for the machine. Upstream also publishes MSI and MSIX packages, which are not used.

## Settings

WinDirStat runs in portable mode when `WinDirStat.ini` exists next to the exe (*Options > General > Portable mode* creates or deletes it); otherwise it uses `HKCU\Software\WinDirStat`. The manifest persists `WinDirStat.ini`, so the settings live in `%USERPROFILE%\scoop\persist\WinDirStat` and survive updates. On the first install, `pre_install` creates the file empty, which WinDirStat reads as all defaults; it is UTF-16 with a BOM, so that Windows keeps writing it as Unicode (WinDirStat writes it with `WritePrivateProfileStringW`, in place, so Scoop's hardlink holds). Turning portable mode off in the options deletes the file, and with it the hardlink: the next `scoop update` creates it again. Settings of a copy from the MSI or the Store stay in the registry and are not read.

A copy installed from the MSI or the Store is reported by `pre_install` but not in the way: both copies run side by side.

## Context menu

*Options > General > Add to Explorer context menu* writes `Software\Classes\Drive\shell\WinDirStat` and `...\Directory\shell\WinDirStat` (in HKCU, or HKLM when WinDirStat runs elevated), pointing at the exe it ran from, `current` from the shortcut. On `scoop uninstall`, the uninstaller removes those entries if they point into this package ([`Remove-AppHooks.ps1`](../../scripts/common/Remove-AppHooks.ps1)); the HKLM ones need an elevated shell, otherwise it warns and prints the `reg delete` command.

## Updates

`checkver` reads the version from the latest release page (tags look like `release/v2.9.3`; betas are tagged `beta/...` and are skipped); the hash comes from upstream's `WinDirStat-Hashes.txt`. Scoop's Extras has `windirstat` with the same zip, but without persisted settings or the cleanup.

[All packages](../../README.md#packages)
