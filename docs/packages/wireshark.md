# Wireshark

| | |
|---|---|
| Manifest | [`bucket/Wireshark.json`](../../bucket/Wireshark.json) |
| Upstream | [wireshark.org](https://www.wireshark.org) ([GitLab](https://gitlab.com/wireshark/wireshark), GPL-2.0-or-later) |
| Install | `scoop install gesu/Wireshark` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Wireshark) (`unigetui://package?manager=scoop&source=gesu&id=Wireshark`) |

The network protocol analyzer: captures packets and decodes thousands of protocols, with the command-line tools that come with it (TShark, dumpcap, editcap, mergecap, capinfos, text2pcap, reordercap, rawshark, randpkt).

The package unpacks upstream's Windows installer (`Wireshark-<version>-x64.exe` or `-arm64.exe`, NSIS) with 7-Zip instead of running it. Hashes come from upstream's `SIGNATURES-<version>.txt`, which autoupdate also reads; `checkver` reads Wireshark's own update feed, so development releases are skipped. Upstream has [download mirrors](https://www.wireshark.org/download.html), but they change over time; the manifest uses www.wireshark.org, which redirects to them.

## Capturing needs Npcap

Wireshark captures through [Npcap](npcap.md), which is a separate, global package: `scoop install -g gesu/Npcap` from an elevated shell. The manifest suggests it, and after installing Wireshark warns while the `npcap` service is missing. Without Npcap, Wireshark still opens, analyses and converts saved captures.

The installer's bundled Npcap and USBPcap installers, the Visual C++ runtime installer and its own uninstaller are removed. USB capture (USBPcap) is therefore not available; Wireshark needs the Visual C++ 2015–2022 runtime, which most PCs have (`extras/vcredist2022` is suggested).

## Settings

The package sets the user environment variable `WIRESHARK_CONFIG_DIR` to `%USERPROFILE%\scoop\apps\Wireshark\current\Data`, persisted as `%USERPROFILE%\scoop\persist\Wireshark\Data`: profiles, preferences, colouring rules, display filter macros and recent files go there instead of `%APPDATA%\Wireshark`. They survive updates; `scoop uninstall -p` deletes them. Scoop removes the variable on uninstall.

On the first install the package writes `gui.update.enabled: FALSE` into the default profile's `preferences`, so Wireshark does not offer its own updates: update with `scoop update Wireshark`.

To carry over the settings of a copy installed with upstream's installer, close Wireshark and copy its folder:

```cmd
robocopy "%APPDATA%\Wireshark" "%USERPROFILE%\scoop\persist\Wireshark\Data" /E
```

```powershell
robocopy "$env:APPDATA\Wireshark" "$env:USERPROFILE\scoop\persist\Wireshark\Data" /E
```

## Copies installed without Scoop

A fresh install stops if Wireshark is also installed with upstream's installer (an Uninstall entry named `Wireshark …`): `WIRESHARK_CONFIG_DIR` applies to every Wireshark started by your user, so that copy would switch to this package's settings. Uninstall it first in Settings > Apps and keep Npcap, which this package uses too; its settings in `%APPDATA%\Wireshark` stay and can be copied over as shown above. To keep both copies anyway, sharing this package's settings, run `$env:GESU_ALLOW_EXISTING = '1'` and install again ([Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)). When the install stops, Scoop has already downloaded and unpacked Wireshark: `scoop uninstall Wireshark`, or the next `scoop install`, cleans that up.

The [Extras](https://github.com/ScoopInstaller/Extras) bucket's [`wireshark`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/wireshark.json) (4.6.10 as of November 2026) unpacks the same installer and also sets `WIRESHARK_DATA_DIR` to the settings folder. That variable is meant for Wireshark's global data files (which live next to `Wireshark.exe`), so this package does not set it. Both use the app folder `wireshark`: `scoop uninstall wireshark` first, then `scoop install gesu/Wireshark`.

[All packages](../../README.md#packages)
