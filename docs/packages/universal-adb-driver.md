# Universal-ADB-Driver

| | |
|---|---|
| Manifest | [`deprecated/Universal-ADB-Driver.json`](../../deprecated/Universal-ADB-Driver.json) (retired) |
| Upstream | [koush/UniversalAdbDriver](https://github.com/koush/UniversalAdbDriver) (Koushik Dutta / ClockworkMod, Apache-2.0) |
| Install | `scoop install -g gesu/Universal-ADB-Driver           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Universal-ADB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Universal-ADB-Driver`) |

> **Retired on 5 December 2026.** On Windows 10 and 11, `pnputil` refuses the driver: *No signature was present in the subject* (`0x800B0100`); the SHA-1 catalog of 2012 is no longer accepted. Use [`Google-USB-Driver`](google-usb-driver.md) and the vendors' drivers in [`Android-Drivers-All`](android-drivers-all.md). The text below describes the package as it was.

The **Universal ADB Driver** by Koushik Dutta (ClockworkMod, of ClockworkMod Recovery): Google's `android_winusb.inf` with more than 1,400 device IDs of many vendors added (Motorola, Sony, LG, HTC, Lenovo, ZTE, Huawei and others), signed by ClockworkMod, so that one driver serves the ADB and fastboot interfaces of most Android phones. It is the same WinUSB driver as [`Google-USB-Driver`](google-usb-driver.md), with a longer device list.

The driver is from August 2012 (`7.0.0000.00004`) and its last installer from 2013. Its catalog is signed with SHA-1, which current Windows may refuse to install, depending on Secure Boot and the build; if `pnputil` reports a signature error, use the vendor's driver ([`Samsung-USB-Driver`](samsung-usb-driver.md), [`Google-USB-Driver`](google-usb-driver.md)) instead. Phones released after 2013 are not in its list, but many of them use Google's IDs, which it has.

Koush's download page (`adb.clockworkmod.com`) no longer serves a usable download; Chocolatey's [`universal-adb-drivers`](https://community.chocolatey.org/packages/universal-adb-drivers) package (1.0.4, 2019) carries his MSI, and its `VERIFICATION.txt` gives the SHA-256 of Koush's original file, which matches the MSI inside. The package unpacks that MSI and adds only the driver (`usb_driver\android_winusb.inf` and its two catalogs); the MSI's own installer (DPInst) is not run. x86 and x64 only.

Both this driver and Google's use the catalog names `androidwinusb86.cat` and `androidwinusba64.cat`; the packages tell their copies apart by the published INF they recorded.

## Installing and removing

**Global install only** (`scoop install -g`, elevated shell): drivers are for the whole machine. The package adds its INF files to the Windows driver store with `pnputil /add-driver … /install`, which also installs them on connected devices that match. It remembers which `oem<N>.inf` packages appeared, with their catalog names, in `persist\published-inf.txt`; `scoop uninstall -g` removes exactly those (`pnputil /delete-driver … /uninstall`), and never a copy that was in the driver store before. An update adds the new version and keeps the old package, as Windows does. [`DriverStore-Explorer`](driverstore-explorer.md) shows and removes old copies; the bucket's duplicate finder is described in [`Android-Drivers-All`](android-drivers-all.md).

[All packages](../../README.md#packages)
