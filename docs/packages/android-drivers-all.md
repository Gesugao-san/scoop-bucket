# Android-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/Android-Drivers-All.json`](../../bucket/Android-Drivers-All.json) |
| Upstream | several vendors (see the table) |
| Install | `scoop install -g gesu/Android-Drivers-All           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Android-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=Android-Drivers-All`) |

Every Android USB driver of this bucket at once: a package with nothing of its own that `depends` on the driver packages. One merged driver is not possible: each vendor's INF is signed through its catalog, and changing it breaks the signature, so the drivers stay separate packages and Windows picks the best match for each device.

| Package | Driver | For |
|---|---|---|
| [`Google-USB-Driver`](google-usb-driver.md) | Google's WinUSB `android_winusb.inf` | ADB and fastboot on Pixel and Nexus, and on many phones that use Google's IDs |
| [`Samsung-USB-Driver`](samsung-usb-driver.md) | Samsung USB Driver 2.21.4.0, WHQL | Samsung phones: ADB, Odin download mode, modem, MTP |
| [`Qualcomm-QDLoader-Driver`](qualcomm-qdloader-driver.md) | Qualcomm `qcser.inf`, WHQL | EDL mode (QDLoader 9008), diagnostic and modem ports |
| [`MediaTek-VCOM-Driver`](mediatek-vcom-driver.md) | MediaTek `cdc-acm.inf`, WHQL | BootROM, preloader and DA ports for SP Flash Tool |

Not included, on purpose:

- [`Universal-ADB-Driver`](universal-adb-driver.md): retired on 5 December 2026, because Windows 10 and 11 refuse its SHA-1 signature.
- [`UsbDk`](usbdk.md): a USB filter driver that sits under every USB device; [`MTKClient`](mtkclient.md) needs it and installs it, nothing else does.
- [`Zadig`](zadig.md): not a driver but a tool that replaces the driver of one device (with WinUSB or libusbK), for EDL and fastboot tools that need it.
- Xiaomi's driver: MiFlash and Mi Unlock ([`MiFlash-2020`](miflash-2020.md), [`Mi-Unlock`](mi-unlock.md)) install their copy of `android_winusb.inf` themselves.
- Unisoc (Spreadtrum), Huawei, Sony and other vendors: see [`TODO.md`](../../TODO.md) for why they are not packaged yet.

**Duplicates.** Several vendors' `android_winusb.inf` are Google's file with their own device IDs added and their own signature, so the Driver Store collects many copies of the same driver. To find them, list the third-party packages grouped by their original INF name, from an elevated Windows PowerShell (the DISM module fails in PowerShell 7 on some systems):

```powershell
Get-WindowsDriver -Online | Group-Object { Split-Path -Leaf $_.OriginalFileName } | Where-Object Count -gt 1 | ForEach-Object Group | Format-Table Driver, OriginalFileName, ProviderName, Version, Date
```

Remove a copy no device uses with [`DriverStore-Explorer`](driverstore-explorer.md) (without *Force Deletion*) or `pnputil /delete-driver oem<N>.inf`, which refuses a package a device uses.

**Global install only** (`scoop install -g`, elevated shell). Like the other meta packages, its only download is the bucket's `LICENSE`, pinned to a commit. `scoop uninstall Android-Drivers-All` removes only the meta package; uninstall each driver package to remove its driver.

[All packages](../../README.md#packages)
