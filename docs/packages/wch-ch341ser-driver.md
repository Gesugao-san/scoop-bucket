# WCH-CH341SER-Driver

| | |
|---|---|
| Manifest | [`bucket/WCH-CH341SER-Driver.json`](../../bucket/WCH-CH341SER-Driver.json) |
| Upstream | WCH (Nanjing Qinheng Microelectronics, proprietary), from the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=wch.cn%20Ports%203.9.2024.9); vendor page [wch-ic.com](https://www.wch-ic.com/downloads/CH341SER_ZIP.html) |
| Install | `scoop install -g gesu/WCH-CH341SER-Driver   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=WCH-CH341SER-Driver) (`unigetui://package?manager=scoop&source=gesu&id=WCH-CH341SER-Driver`) |

WCH's **CH341SER** driver (`CH341SER.INF`, 3.9.2024.9 of September 2024): it turns the CH340 and CH341 USB-serial chips into COM ports. Those chips are on most Arduino Uno and Nano clones, many ESP8266 and ESP32 boards (NodeMCU v3, Wemos D1 mini), robotics kits such as Otto and [Enjoy Robotics](enjoy-block.md)', and cheap USB-UART, RS232 and RS485 adapters. It covers `USB\VID_1A86&PID_7523` (CH340), `PID_5523` (CH341 in serial mode), `PID_7522` (CH340K), `PID_E523` (CH330) and the old `VID_4348&PID_5523`, on x86, x64 and ARM64. The newer CH343, CH9102 and CH342/CH344 chips (`PID_55D3`, `55D4` and others) need WCH's other drivers, CH343SER and CH9344SER.

**Source.** WCH's own site lists the driver (*CH341SER.ZIP*, version 4.0 there, uploaded on 26 Jun 2026), but hands the file out only to a browser session, so Scoop cannot download it from there. The package takes the WHQL-signed cabinet from the Microsoft Update Catalog instead (*wch.cn - Ports - 3.9.2024.9*, Windows 10 and later and Windows Server), the newest CH341SER build there; the catalog also lists newer `wch.cn - Ports` entries (1.7, 2.0, 2.1), which are WCH's drivers for the other chip families, not CH341SER. Windows Update often installs the same driver by itself when a board is plugged in; this package is for machines without Windows Update or before the first plug-in. The catalog has no feed to watch, so the package has no autoupdate: newer builds are taken by hand.

## Installing and removing

**Global install only** (`scoop install -g`, elevated shell): drivers are for the whole machine. The package adds its INF file to the Windows driver store with `pnputil /add-driver … /install`, which also installs it on connected devices that match. It remembers which `oem<N>.inf` packages appeared, with their catalog names, in `persist\published-inf.txt`; `scoop uninstall -g` removes exactly those (`pnputil /delete-driver … /uninstall`), and never a copy that was in the driver store before. An update adds the new version and keeps the old package, as Windows does. [`DriverStore-Explorer`](driverstore-explorer.md) shows and removes old copies.

[All packages](../../README.md#packages)
