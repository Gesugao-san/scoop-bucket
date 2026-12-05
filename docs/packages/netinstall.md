# Netinstall

| | |
|---|---|
| Manifest | [`bucket/Netinstall.json`](../../bucket/Netinstall.json) |
| Upstream | [mikrotik.com](https://mikrotik.com/download) (MikroTik, proprietary; [guide](https://help.mikrotik.com/docs/spaces/ROS/pages/24805390/Netinstall)) |
| Install | `scoop install gesu/Netinstall` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Netinstall) (`unigetui://package?manager=scoop&source=gesu&id=Netinstall`) |

MikroTik Netinstall: reinstalls RouterOS on a MikroTik router or switch over Ethernet. The device boots from the network (Etherboot), Netinstall answers its BOOTP request and sends it the RouterOS packages you picked, with or without the old configuration. It is the way back for a device that no longer boots, has a broken RouterOS or a lost password. *Scoop Apps* gets **Netinstall**.

Downloads the Windows zip from `download.mikrotik.com` (x64 `netinstall64` or x86 `netinstall`; `pre_install` names both `netinstall.exe`). The version follows RouterOS's stable channel: `checkver` reads `upgrade.mikrotik.com/routeros/NEWESTa7.stable`, the file RouterOS itself checks for updates. MikroTik publishes no checksums for these zips.

## Using it

- Run it **as administrator** and allow it through Windows Firewall: it answers BOOTP and serves files over TFTP on the network card you choose.
- Give that network card a static address in the device's subnet, connect it straight to the device's boot port (usually `ether1`), then start the device in Etherboot mode (reset button held at power-on, or `system/routerboard/settings` in RouterOS).
- The RouterOS packages (`.npk`, the right architecture for the device: arm, arm64, mipsbe, mmips, tile, x86 …) are a separate download from [mikrotik.com/download](https://mikrotik.com/download); a newer Netinstall can install older RouterOS.
- Netinstall can wipe the configuration and the license is kept; read [MikroTik's guide](https://help.mikrotik.com/docs/spaces/ROS/pages/24805390/Netinstall) before the first use.

Other programs that use BOOTP/DHCP or TFTP on the same card (such as [`Tftpd64`](tftpd64.md)) must be stopped meanwhile. Where Netinstall keeps its few settings has not been checked; nothing is persisted. `scoop update` stops while it runs.

[All packages](../../README.md#packages)
