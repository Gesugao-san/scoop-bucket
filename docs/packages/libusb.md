# libusb

| | |
|---|---|
| Manifest | [`bucket/libusb.json`](../../bucket/libusb.json) |
| Upstream | [libusb.info](https://libusb.info) ([libusb/libusb](https://github.com/libusb/libusb), LGPL-2.1-or-later) |
| Install | `scoop install gesu/libusb` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=libusb) (`unigetui://package?manager=scoop&source=gesu&id=libusb`) |

libusb, the C library that lets programs talk to USB devices from user mode (MTKClient, OpenOCD, fastboot tools and SDR software are built on it), as upstream's Windows binaries: the `libusb-<version>.7z` from the GitHub release, unpacked as it is.

**Tools.** The archive's example programs are useful on their own, so five of them are on the PATH:

- `listdevs [--verbose]`: every USB device with its VID:PID, bus, device number and port path; with `--verbose`, also the manufacturer, product and serial number, which 1.0.30 reads without opening the device.
- `testlibusb [-v]`: the descriptors of every device (configurations, interfaces, endpoints).
- `xusb [-i] [-k] [-w] [-d] vid:pid`: opens one device and runs the test that fits it (`-i` topology and speed, `-k` mass storage, `-w` WCID descriptors, `-d` debug output; `xusb -h` lists all).
- `hotplugtest [vid [pid [class]]]`: reports devices as they are plugged in and out.
- `fxload -t <an21|fx|fx2|fx2lp|fx3> -d vid:pid -i <firmware>`: loads firmware into a Cypress EZ-USB chip, for example a cheap FX2 logic analyser.

The rest (`dpfp`, `dpfp_threaded`, `sam3u_benchmark` for two specific devices, and libusb's own tests `init_context`, `set_option`, `stress`, `stress_mt`) stays in the app folder. The tools come from the Visual Studio 2025 *hotplug* build (`VS2025\MS64-hotplug`, `MS32-hotplug` or `ARM64-hotplug`, by architecture): Windows hotplug support is new in 1.0.30, and only those builds have it, so `hotplugtest` in the other builds reports that hotplug is not supported. All of them are linked statically and need no DLL. The *libusb* shortcut in Scoop Apps starts `libusb.cmd`, written at install time: it shows how to use the tools, lists the connected devices with `listdevs --verbose` and keeps the window open.

**Drivers.** On Windows, libusb can list every device, but it opens only devices that use WinUSB, libusbK or libusb0, which [`Zadig`](zadig.md) installs, or devices it reaches through [`UsbDk`](usbdk.md), which keeps the original driver. Both are suggested. So `listdevs` shows a device in any case, while `xusb` and `testlibusb` can open it only once the driver is right: a quick check after Zadig.

**Building your own programs.** `libusb.h` is in `%USERPROFILE%\scoop\apps\libusb\current\include`; `libusb-1.0.dll`, its import library and the static library are in `VS2013` to `VS2025` (`MS32`, `MS64`, for VS2025 also `ARM64` and the `*-hotplug` builds) and in `MinGW32` and `MinGW64`. Nothing is added to `INCLUDE`, `LIB` or the PATH for them; point your build at the folder you need, and ship the DLL next to your program. Upstream's `README.txt` in the app folder has the details.

There is nothing to check against an install outside Scoop: libusb has no installer. `checkver` reads the latest GitHub release; the archive's SHA256 was checked against the copy on [SourceForge](https://sourceforge.net/projects/libusb/files/libusb-1.0/) (same file for 1.0.30), which is in [`mirrors.psd1`](../../mirrors.psd1). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
