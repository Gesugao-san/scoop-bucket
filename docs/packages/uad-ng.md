# UAD-ng

| | |
|---|---|
| Manifest | [`bucket/UAD-ng.json`](../../bucket/UAD-ng.json) |
| Upstream | [Universal-Debloater-Alliance/universal-android-debloater-next-generation](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) (GPL-3.0) |
| Install | `scoop install gesu/UAD-ng` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=UAD-ng) (`unigetui://package?manager=scoop&source=gesu&id=UAD-ng`) |

Universal Android Debloater Next Generation (UAD-ng): removes or disables preinstalled apps on Android phones without root, over `adb` (`pm uninstall --user 0`, `pm disable-user`), and brings them back. Its community list rates each known package (*Recommended*, *Advanced*, *Expert*, *Unsafe*) and says what it does; the app downloads the newest list on every start, so list updates need no new release. It also backs up and restores the set of removed apps per phone. UAD-ng is the maintained fork of [0x192/universal-android-debloater](https://github.com/0x192/universal-android-debloater), whose last release is 0.5.1. Commands: `uad-ng` (GUI, written in Rust with iced) and `uad` (CLI, also with an interactive `uad repl`), both from the same release. Shortcuts in Scoop Apps: *Universal Android Debloater Next Generation* for the GUI, and *UAD-ng CLI*, a micro-launcher written at install time that prints `uad --help` with examples and waits for a key.

Downloads `uad-ng-windows.exe` and `uad-cli-windows.exe` from the GitHub release, renamed to `uad-ng.exe` and `uad.exe` (`#/` in the URL) so the commands are short. Upstream ships only x64 Windows builds; on ARM64 Windows they run emulated. The hashes match the release's `*.exe-checksum.txt` files, from which autoupdate takes them. Both are also on SourceForge's automatic copy of the releases (project `univ-android-debloater.mirror`, same SHA-256 for 1.3.1), listed in [`mirrors.psd1`](../../mirrors.psd1) for [`Use-Mirror.ps1`](../mirrors.md#installing-from-a-mirror).

**adb** is required: UAD-ng runs `adb` from the `PATH`, so the manifest depends on [`platform-tools`](platform-tools.md). The phone needs *USB debugging* in *Developer options*, and Windows needs a USB driver for adb (see that page). If UAD-ng finds no phone, check `adb devices` first.

**Self-update**: the GUI's *Update* button downloads the new `uad-ng-windows.exe` from GitHub and swaps it in for the running exe, here inside the Scoop app folder, behind Scoop's back (Scoop would still report the old version). Upstream builds a variant without it (`no-self-update`) only for Linux and macOS, so it cannot be turned off; the notes ask to update with `scoop update UAD-ng` instead.

Settings (`config.toml`) are kept in `%APPDATA%\uad`; the downloaded package list, logs (`uadng.log`) and backups of removed apps in `%LOCALAPPDATA%\uad`, and the CLI's history in `%LOCALAPPDATA%\uad\cli_history.txt`. Nothing is written next to the exe, so there is no `persist`; these folders survive updates, and `scoop uninstall` leaves them. A portable exe with no installer, so there is nothing installed outside Scoop to check for.

The [Extras](https://github.com/ScoopInstaller/Extras) bucket has `uad-ng` with the same GUI file and hash: no CLI, `uad-ng-windows.exe` kept under its own name and not on the `PATH`, and no dependency on `adb`. Scoop treats `gesu/UAD-ng` and `extras/uad-ng` as the same app, so only one of them can be installed. Extras also keeps `universal-android-debloater`, the abandoned original at 0.5.1.

[All packages](../../README.md#packages)
