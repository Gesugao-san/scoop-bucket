# Samsung-USB-Driver

| | |
|---|---|
| Manifest | [`bucket/Samsung-USB-Driver.json`](../../bucket/Samsung-USB-Driver.json) |
| Upstream | Samsung (proprietary), from the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=SAMSUNG%20Electronics%20Co.,%20Ltd.%20USB%20Driver%20Update%20(2.21.4.0)) |
| Install | `scoop install -g gesu/Samsung-USB-Driver           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Samsung-USB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Samsung-USB-Driver`) |

The **Samsung USB Driver for mobile phones**, 2.21.4.0 (April 2026): Samsung's own driver set for its phones and tablets, which Samsung's [download page](https://developer.samsung.com/android-usb-driver) and Smart Switch install too. It covers the composite device (`ssudbus`), ADB (`ssudadb`), the modem and serial ports, among them the one **Odin** uses in download mode, MTP, RNDIS and NCM networking, and the camera interfaces. Google's [`Google-USB-Driver`](google-usb-driver.md) does not cover Samsung devices.

The download is the driver as Samsung submitted it to Windows Update: a cabinet from the Microsoft Update Catalog, WHQL-signed by Microsoft, with every INF and the binaries for x64, x86 and ARM64. The catalog lists the same package under many update IDs (one per device class and Windows version); they all point at the same file, whose SHA-256 is in the manifest. Samsung's own setup (an installer exe) adds the same INFs. Updates are not automatic: the catalog has no feed Excavator can read, so a new version is added by hand.

## Installing and removing

**Global install only** (`scoop install -g`, elevated shell): drivers are for the whole machine. The package adds its INF files to the Windows driver store with `pnputil /add-driver … /install`, which also installs them on connected devices that match. It remembers which `oem<N>.inf` packages appeared, with their catalog names, in `persist\published-inf.txt`; `scoop uninstall -g` removes exactly those (`pnputil /delete-driver … /uninstall`), and never a copy that was in the driver store before. An update adds the new version and keeps the old package, as Windows does. [`DriverStore-Explorer`](driverstore-explorer.md) shows and removes old copies; the bucket's duplicate finder is described in [`Android-Drivers-All`](android-drivers-all.md).

[All packages](../../README.md#packages)
