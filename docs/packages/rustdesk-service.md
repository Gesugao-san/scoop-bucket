# RustDesk-Service

| | |
|---|---|
| Manifest | [`bucket/RustDesk-Service.json`](../../bucket/RustDesk-Service.json) |
| Upstream | [rustdesk.com](https://rustdesk.com/) ([rustdesk/rustdesk](https://github.com/rustdesk/rustdesk), AGPL-3.0) |
| Install | `scoop install -g gesu/RustDesk-Service           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=RustDesk-Service) (`unigetui://package?manager=scoop&source=gesu&id=RustDesk-Service`) |

[RustDesk](rustdesk.md) with its Windows service, for **unattended access** to this PC: the service starts with Windows and runs as SYSTEM, so the person connecting can work at the sign-in screen, answer UAC prompts and reconnect after a restart. The RustDesk window and tray icon are included; only one of `RustDesk` and `RustDesk-Service` can be installed.

**Global install only** (`scoop install -g`, elevated shell): the service runs as SYSTEM, so its files must be where only administrators can change them (`%ProgramData%\scoop\apps`). Files as in `RustDesk`: upstream's MSI for x64 or ARM64, unpacked with lessmsi, not run. There is no 32-bit build: upstream's only 32-bit Windows build is the self-extracting Sciter `.exe`, which cannot run a service from Scoop's folder.

Set a permanent password (*Settings > Security > Password*) before you rely on unattended access, or use RustDesk's own approval settings there.

## What Scoop registers

Upstream's MSI runs custom actions for this; the package does the same itself in `post_install`, everything through the `current` junction (`%ProgramData%\scoop\apps\RustDesk-Service\current\RustDesk.exe`), so it keeps working after updates:

| What | Where | As upstream |
|---|---|---|
| Install location | `HKLM\SOFTWARE\RustDesk\InstallState\RustDesk`, value `InstallLocation` | RustDesk reads this key first to decide whether it is installed and where ([`get_valid_subkey`](https://github.com/rustdesk/rustdesk/blob/1.5.3/src/platform/windows.rs)); without the `WindowsInstaller` value it does not treat the copy as an MSI install |
| Service | `RustDesk` (*RustDesk Service*), `RustDesk.exe --service`, automatic start | the same command RustDesk's own *Start service* uses |
| Firewall | two rules *RustDesk Service* (in, out) for `RustDesk.exe` | the same name RustDesk uses |
| Links | `rustdesk://` in `HKLM\SOFTWARE\Classes` | as the MSI |
| Tray | *RustDesk Tray* (`RustDesk.exe --tray`) in the common Startup folder | as the MSI |

The service is created only on a fresh install. If you remove it with RustDesk's own *Stop service* (in the main window), an update leaves it removed; *Start service* there registers it again.

`scoop uninstall` (not `scoop update`) removes the service, the `InstallState` key, the `rustdesk://` links, the firewall rules and the tray entry, each only when it points into this package's folders.

There is no uninstall entry in *Settings > Apps* and no Start-menu folder of upstream's: the shortcut *RustDesk* is in *Scoop Apps*.

## Updating and uninstalling

Scoop refuses to update or uninstall a package while a program from its folder runs ([Workaround for #2952](https://github.com/ScoopInstaller/Scoop/blob/master/libexec/scoop-update.ps1)), and the service always runs. From an elevated shell, quit RustDesk in the tray, then:

```powershell
sc.exe stop RustDesk
scoop update -g RustDesk-Service       # or: scoop uninstall -g RustDesk-Service
```

An update starts the service again in `post_install`. Active remote sessions end when the service stops.

Do not update from inside RustDesk and do not enable its *Auto update* (off by default): RustDesk would write the new version into its install folder, which is Scoop's, behind Scoop's back. Scoop would keep the old version number and replace the files at its next update.

## Settings and data

RustDesk keeps its ID, password and settings in `%APPDATA%\RustDesk\config` for the window, and the service, which runs as SYSTEM, reads its own copy in the SYSTEM profile; RustDesk passes settings between the window and the service itself. Both are outside the Scoop folder and survive updates and `scoop uninstall`. A standalone copy uses the same places, so nothing needs to be copied when moving to this package.

## Programs installed outside Scoop

A fresh install stops (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop) and [Moving from a standalone install](../migrating.md)):

- when the portable `RustDesk` is installed;
- when a copy installed with upstream's MSI or RustDesk's own *Install* button is found (uninstall entry *RustDesk*), or a `RustDesk` service of another folder is registered. There is no override: that copy owns the same service name, keys and firewall rules, and Scoop cannot take it over. Uninstall it in *Settings > Apps* first; the settings stay where they are.

## Updates

As for [`RustDesk`](rustdesk.md): `checkver` follows the latest GitHub release, hashes come from downloading the MSIs. The UniGetUI ID of this package is `rustdesk-service`, which has no icon in UniGetUI's database yet.

[All packages](../../README.md#packages)
