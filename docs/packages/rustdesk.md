# RustDesk

| | |
|---|---|
| Manifest | [`bucket/RustDesk.json`](../../bucket/RustDesk.json) |
| Upstream | [rustdesk.com](https://rustdesk.com/) ([rustdesk/rustdesk](https://github.com/rustdesk/rustdesk), AGPL-3.0) |
| Install | `scoop install gesu/RustDesk` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=RustDesk) (`unigetui://package?manager=scoop&source=gesu&id=RustDesk`) |

Open-source remote desktop: control another PC by its RustDesk ID, or let someone control yours, with end-to-end encryption, file transfer, clipboard sync and TCP tunnels. By default it finds peers through RustDesk's public ID and relay servers; with [`RustDesk-Server`](rustdesk-server.md) it can use your own.

This package is the **portable** RustDesk, without a service: for connecting to other PCs, and for letting someone in while you sit at this one. For unattended access to this PC (at the sign-in screen, through UAC prompts, after a restart) install [`RustDesk-Service`](rustdesk-service.md) instead. Only one of the two can be installed.

## What is installed

| Windows | Build |
|---|---|
| x64 | upstream's MSI (`rustdesk-<version>-x86_64.msi`), unpacked with lessmsi, not run: the Flutter RustDesk with its `data`, `drivers` and plugin DLLs |
| ARM64 | the same from `rustdesk-<version>-aarch64.msi` |
| 32-bit | `rustdesk-<version>-x86-sciter.exe`, upstream's only 32-bit build: the older Sciter interface, a self-extracting single file |

Extras' [`rustdesk`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/rustdesk.json) installs the self-extracting `.exe` on every architecture, which unpacks itself into a temporary folder at every start; the files from the MSI start directly.

The shortcut *RustDesk* is in *Scoop Apps*. There is no command on the `PATH`: RustDesk's command-line options (`--get-id`, `--option`, `--password`) work only for an installed copy with administrator rights, that is with `RustDesk-Service`.

## Without a service

- Incoming connections work only while RustDesk is open (also minimised to the tray).
- Windows shows UAC prompts on the secure desktop, which a RustDesk without a service cannot capture, so the person connecting sees a black screen until someone at the PC answers the prompt (upstream: [Portable elevation](https://rustdesk.com/docs/en/client/windows-portable-elevation/)).
- RustDesk offers to install itself (*Install* in the main window). Do not use it: it installs a second copy into `%ProgramFiles%\RustDesk` with its own service, which Scoop does not know about. Use `RustDesk-Service` for that.
- Update with `scoop update RustDesk`, not from inside RustDesk.

## Settings and data

RustDesk keeps its ID, permanent password, settings, address book and recent sessions in `%APPDATA%\RustDesk\config` (`RustDesk.toml`, `RustDesk2.toml`, `peers\`), in your profile and outside the Scoop folder. A standalone copy uses the same folder, so nothing needs to be copied when moving to this package. Updates and `scoop uninstall` leave it alone; to remove it too, delete that folder.

## Programs installed outside Scoop

A fresh install stops (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop) and [Moving from a standalone install](../migrating.md)):

- when `RustDesk-Service` is installed;
- when a copy installed with upstream's MSI or with RustDesk's own *Install* button is found (uninstall entry *RustDesk*): this portable copy would then act as the window of that copy's service. `$env:GESU_ALLOW_EXISTING = '1'` only lets both copies exist side by side; it does not take the other copy over. To move, uninstall it in *Settings > Apps*; the settings stay where they are;
- when RustDesk runs from anywhere ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)).

## Updates

`checkver` follows upstream's latest GitHub release (the rolling `nightly` tag is a prerelease and is skipped). Upstream publishes no hashes; they come from downloading the files. No mirror.

The UniGetUI icon already exists under the ID `rustdesk` (upstream's `res/icon.png`).

[All packages](../../README.md#packages)
