# SiLabs-CP210x-Driver

| | |
|---|---|
| Manifest | [`bucket/SiLabs-CP210x-Driver.json`](../../bucket/SiLabs-CP210x-Driver.json) |
| Upstream | Silicon Labs (proprietary), from the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=Silicon%20Laboratories%20Inc.%20Ports%20Driver%20Update%2011.5.0.417); vendor page [silabs.com](https://www.silabs.com/developer-tools/usb-to-uart-bridge-vcp-drivers) |
| Install | `scoop install -g gesu/SiLabs-CP210x-Driver   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=SiLabs-CP210x-Driver) (`unigetui://package?manager=scoop&source=gesu&id=SiLabs-CP210x-Driver`) |

Silicon Labs' **CP210x Universal Windows Driver** (`silabser.inf`, 11.5.0.417 of December 2025): it turns the CP210x USB-serial bridges into COM ports. Those chips are on Espressif's ESP32 DevKits, many NodeMCU boards, LoRa and Meshtastic boards and USB-UART adapters. It covers `USB\VID_10C4&PID_EA60` (CP2102, CP2102N, CP2104 and others), `EA63`, `EA70` (CP2105, two ports), `EA71` (CP2108, four ports), `EA7A` and `EA7B`, on x86, x64, ARM and ARM64, for Windows 10 1803 and later. Boards that ship their own USB IDs need Silicon Labs' customised driver instead.

**Source.** The WHQL-signed cabinet from the Microsoft Update Catalog (*Silicon Laboratories Inc. Ports Driver Update (11.5.0.417)*), the same driver as Silicon Labs' *CP210x Universal Windows Driver* download, without its `CP210xVCPInstaller` (a DPInst wrapper the package does not need). Windows Update often installs it by itself when a board is plugged in; this package is for machines without Windows Update or before the first plug-in. The catalog has no feed to watch, so the package has no autoupdate: newer builds are taken by hand.

## Installing and removing

**Global install only** (`scoop install -g`, elevated shell): drivers are for the whole machine. The package adds its INF file to the Windows driver store with `pnputil /add-driver … /install`, which also installs it on connected devices that match. It remembers which `oem<N>.inf` packages appeared, with their catalog names, in `persist\published-inf.txt`; `scoop uninstall -g` removes exactly those (`pnputil /delete-driver … /uninstall`), and never a copy that was in the driver store before. An update adds the new version and keeps the old package, as Windows does. [`DriverStore-Explorer`](driverstore-explorer.md) shows and removes old copies.

[All packages](../../README.md#packages)
