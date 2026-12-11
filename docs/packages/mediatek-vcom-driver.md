# MediaTek-VCOM-Driver

| | |
|---|---|
| Manifest | [`bucket/MediaTek-VCOM-Driver.json`](../../bucket/MediaTek-VCOM-Driver.json) |
| Upstream | MediaTek (proprietary), from the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=MediaTek%20PreLoader%20USB%20VCOM) |
| Install | `scoop install -g gesu/MediaTek-VCOM-Driver           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MediaTek-VCOM-Driver) (`unigetui://package?manager=scoop&source=gesu&id=MediaTek-VCOM-Driver`) |

MediaTek's **USB VCOM driver** (`cdc-acm.inf`, `usb2ser.sys`, 3.0.1504.0 of January 2015): it turns the USB serial interfaces of MediaTek phones into COM ports. Those are the ports of the **BootROM** (`VID_0E8D&PID_0003`), the **preloader** (`PID_2000`) and the download agent (`PID_2001`), which SP Flash Tool flashes through, and the AT, modem, ETS and ELT ports of a running phone. MediaTek publishes no download page of its own; vendors ship this driver in their tool bundles, and Windows Update has it.

The download is the cabinet from the Microsoft Update Catalog ("MediaTek PreLoader USB VCOM (Android)", Windows 10 and later), WHQL-signed, with x86 and x64 binaries; there is no ARM64 build. MediaTek has not updated it since, so the package has no autoupdate.

**mtkclient** ([`MTKClient`](mtkclient.md)) does not need it: it talks to BootROM and preloader through libusb, with [`UsbDk`](usbdk.md). With both installed, Windows gives the device this driver, and UsbDk still lets mtkclient reach it.

[`Penumbra`](penumbra.md) (`antumbra`) uses this driver for the preloader and BROM ports and suggests this package; for its `linecode` (Kamakiri2) exploit it needs WinUSB from [`Zadig`](zadig.md) instead.

## Installing and removing

**Global install only** (`scoop install -g`, elevated shell): drivers are for the whole machine. The package adds its INF files to the Windows driver store with `pnputil /add-driver … /install`, which also installs them on connected devices that match. It remembers which `oem<N>.inf` packages appeared, with their catalog names, in `persist\published-inf.txt`; `scoop uninstall -g` removes exactly those (`pnputil /delete-driver … /uninstall`), and never a copy that was in the driver store before. An update adds the new version and keeps the old package, as Windows does. [`DriverStore-Explorer`](driverstore-explorer.md) shows and removes old copies; the bucket's duplicate finder is described in [`Android-Drivers-All`](android-drivers-all.md).

[All packages](../../README.md#packages)
