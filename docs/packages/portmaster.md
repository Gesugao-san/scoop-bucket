# Portmaster

| | |
|---|---|
| Manifest | [`bucket/Portmaster.json`](../../bucket/Portmaster.json) |
| Upstream | [safing.io](https://safing.io/) ([safing/portmaster](https://github.com/safing/portmaster), GPL-3.0) |
| Install | `scoop install -g gesu/Portmaster` (elevated shell) |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Portmaster) (`unigetui://package?manager=scoop&source=gesu&id=Portmaster`) |

Portmaster is an application firewall with network monitoring: it shows every connection by program, allows or blocks them by rules per program or globally, blocks trackers and ads system-wide with filter lists, and sends every app's DNS through DNS-over-HTTPS or DNS-over-TLS. The firewall is free; Safing's SPN (its multi-hop network) and *Plus* features need a paid subscription.

## Not portable

The manifest runs upstream's NSIS installer (built with Tauri) silently into `%ProgramFiles%\Portmaster`, like Scoop's [Nonportable](https://github.com/ScoopInstaller/Nonportable) `portmaster-np` and [`Radmin-VPN`](radmin-vpn.md) here. The installer adds the kernel driver `portmaster-kext.sys`, the service `PortmasterCore` and a logon autostart for its window (HKLM `Run` value `Portmaster`). It installs only globally (`-g`) and from an elevated shell. Restart Windows after the first install.

- Scoop links the install folder as `Portmaster` inside its app folder and puts the *Portmaster* shortcut in *Scoop Apps* through it ([Shortcuts to programs outside the app folder](../conventions.md#shortcuts-to-programs-outside-the-app-folder)).
- `scoop update` runs the new installer over the existing copy: it stops `PortmasterCore` itself and upgrades in place.
- `scoop uninstall -g Portmaster` runs upstream's uninstaller silently: it removes the service, the program, logs, history and cached data, and keeps the settings (`config.json` and databases in `%ProgramData%\Portmaster`).
- A fresh install stops if Portmaster is already installed without Scoop. `$env:GESU_ALLOW_EXISTING = '1'` lets Scoop install over that copy and manage it ([Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)).

## Updates

`checkver` reads the latest GitHub release; the installer itself is downloaded from `updates.safing.io`, and its hash comes from upstream's [safing/checksums](https://github.com/safing/checksums) (`sha256_installers.txt`). For 2.2.9 that hash matches winget's and `portmaster-np`'s. Portmaster can also update itself; Scoop then keeps listing the version it installed until its next update.

## Other firewalls

A fresh install warns (it does not stop) when simplewall, Fort Firewall or TinyWall is found ([`Find-OtherFirewall.ps1`](../../scripts/common/Find-OtherFirewall.ps1)): their rules stack up. Keep one.

[All packages](../../README.md#packages)
