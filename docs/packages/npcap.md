# Npcap

| | |
|---|---|
| Manifest | [`bucket/Npcap.json`](../../bucket/Npcap.json) |
| Upstream | [npcap.com](https://npcap.com) ([nmap/npcap](https://github.com/nmap/npcap), Npcap License, free edition) |
| Install | `scoop install -g gesu/Npcap` (global, from an elevated shell) |

The packet capture and injection driver for Windows from the Nmap project, WinPcap's successor. [Nmap](nmap.md) needs it for raw-packet scans and [Wireshark](wireshark.md) for capturing; many other capture tools use it too. Npcap is one driver for the whole system, so the package installs globally only.

The package downloads upstream's installer from npcap.com and runs it. The GitHub repository publishes only the source, not the installer. `checkver` reads npcap.com's front page. No mirror: npcap.com is the only official source of the installer. Upstream publishes no hashes for it; it is signed with Npcap's EV certificate.

## The installer window

The free edition of Npcap has no silent install: that is a feature of the paid Npcap OEM. So `scoop install -g gesu/Npcap` opens Npcap's installer, and you click through it (the defaults are fine; *WinPcap API-compatible mode* is needed only by old WinPcap programs). Scoop waits for it and stops if you cancel.

- **Update:** `scoop update -g Npcap` runs the newer installer the same way; it replaces the installed version itself.
- **Uninstall:** `scoop uninstall -g Npcap` opens Npcap's uninstaller. Nmap, Wireshark and the rest stop capturing until Npcap is installed again.

## License

The free edition's [license](https://github.com/nmap/npcap/blob/master/LICENSE) allows installing it on up to five systems for free, and forbids redistributing the installer (hence the download from npcap.com rather than a copy in this bucket). Using it more widely, or redistributing it, needs Npcap OEM. It has no SPDX identifier: `LicenseRef-Npcap`.

## Copies installed without Scoop

A fresh install stops if Npcap is already installed without Scoop (an Uninstall entry named `Npcap …`), for example by Nmap's or Wireshark's own installer. Nmap and Wireshark from this bucket use such a copy as it is, so you do not need this package. To let Scoop take it over anyway, run `$env:GESU_ALLOW_EXISTING = '1'` and install again ([Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)): the installer then upgrades or reinstalls it, and `scoop uninstall -g Npcap` removes it later. When the install stops, Scoop has already downloaded the installer: `scoop uninstall -g Npcap`, or the next `scoop install`, cleans that up.

[All packages](../../README.md#packages)
