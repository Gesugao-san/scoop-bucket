# Fort-Firewall

| | |
|---|---|
| Manifest | [`bucket/Fort-Firewall.json`](../../bucket/Fort-Firewall.json) |
| Upstream | [tnodir/fort](https://github.com/tnodir/fort) (Nodir Temirkhodjaev, GPL-3.0) |
| Install | `scoop install -g gesu/Fort-Firewall` (elevated shell) |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Fort-Firewall) (`unigetui://package?manager=scoop&source=gesu&id=Fort-Firewall`) |

Fort Firewall filters with its own kernel driver, independently of Windows Defender Firewall. It has rules per program (by path, wildcard, parent process or service name), per address, port and protocol, groups of programs switchable from the tray or by time, filter modes from *Auto-Learn* to *Ask to Connect*, per-program speed limits, blocklists (*Zones*) updated from URLs, a DNS forwarder with DNS-over-HTTPS, a connection log and traffic statistics.

## Not portable

The manifest runs upstream's Inno Setup installer silently into `%ProgramFiles%\Fort Firewall`, like the `-np` packages in Scoop's [Nonportable](https://github.com/ScoopInstaller/Nonportable) bucket and [`Radmin-VPN`](radmin-vpn.md) here. The installer copies the driver `fortfw.sys` to `System32\drivers`, creates its driver service `fortfw` and the service `FortFirewallSvc`, and starts Fort's window at logon. It installs only globally (`-g`) and from an elevated shell.

- `/TASKS=service` selects the Windows service and leaves out the desktop shortcut and the Explorer context menu; `/LANG=en` installs in English (the interface language can be changed in Fort).
- Scoop links the install folder as `FortFirewall` inside its app folder and puts the *Fort Firewall* shortcut in *Scoop Apps* through it ([Shortcuts to programs outside the app folder](../conventions.md#shortcuts-to-programs-outside-the-app-folder)).
- `scoop update` runs the new installer over the existing copy: it stops the service itself and upgrades in place.
- `scoop uninstall -g Fort-Firewall` runs upstream's uninstaller, which stops the service and removes the driver, then asks *Delete config & data files?* (the default, *No*, keeps them).
- If Fort's password protection is on, the installer asks for the password on update too. The manifest does not pass `/NOCANCEL`, which Fort's own auto-update uses to skip that check.
- A fresh install stops if Fort Firewall is already installed without Scoop. `$env:GESU_ALLOW_EXISTING = '1'` lets Scoop install over that copy and manage it ([Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)).

Upstream also offers a portable mode (`/UNPACK=<folder>`, then `FortFirewall.exe -i portable`), but the driver still has to be installed into Windows; the regular install is the one upstream supports for a service.

## Memory Integrity (HVCI)

Upstream's [requirements](https://github.com/tnodir/fort/wiki/Fort-Firewall-User-Guide#hvci--memory-integrity): the driver does not load while Memory Integrity (Windows Security > Device security > Core isolation) is on. `post_install` warns when it is on. Turning it off lowers protection against malicious drivers; decide for yourself.

## Settings and updates

Settings, rules and statistics of the service live in `%ProgramData%\Fort Firewall` and survive updates and, if you keep them, uninstalls. Fort has its own auto-update (Options); turn it off so that Scoop stays in charge, or Scoop will keep listing the version it installed.

## Builds

Upstream ships `windows10-x86_64` and `windows10-arm64` installers (Windows 10 1809 or newer) and a separate `x86` build for Windows 7; the manifest uses the first two. Upstream publishes no hashes; Excavator computes them. Fort is not in Scoop's Main, Extras or Nonportable buckets.

## Other firewalls

A fresh install warns (it does not stop) when simplewall, TinyWall or Portmaster is found ([`Find-OtherFirewall.ps1`](../../scripts/common/Find-OtherFirewall.ps1)): their rules stack up. Keep one.

[All packages](../../README.md#packages)
