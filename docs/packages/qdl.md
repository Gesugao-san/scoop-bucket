# QDL

| | |
|---|---|
| Manifest | [`bucket/QDL.json`](../../bucket/QDL.json) |
| Upstream | [qualcomm/qdl](https://github.com/qualcomm/qdl) (Qualcomm, formerly linux-msm/qdl, BSD-3-Clause) |
| Install | `scoop install gesu/QDL` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=QDL) (`unigetui://package?manager=scoop&source=gesu&id=QDL`) |

QDL (Qualcomm Download) is Qualcomm's own open-source flasher for devices in EDL mode (Emergency Download, USB `05c6:9008`): it speaks Sahara to upload a Firehose programmer, then flashes the images listed in `rawprogram*.xml` and `patch*.xml`, or a whole installer package (`qdl flash`). It is a FLOSS alternative to QFIL for flat builds. `qdl list`, `qdl chipinfo` and `qdl reset` work without a programmer. The command is `qdl`; the *QDL* shortcut in Scoop Apps opens a micro-launcher (`QDL.cmd`, written by `post_install`) that explains it with examples and waits for a key.

## USB access

QDL reaches the device through one of two backends (`--backend`, default `auto`, whichever answers first):

- `qud`: the COM port of Qualcomm's own QDLoader 9008 driver; no driver change needed. Windows Update often installs that driver by itself; otherwise [`Qualcomm-QDLoader-Driver`](qualcomm-qdloader-driver.md) (suggested) adds it.
- `usb`: libusb (bundled), which needs WinUSB bound to the EDL device, e.g. with [`Zadig`](zadig.md) (suggested). That replaces the Qualcomm driver for that device.

## Builds

The release zip for Windows holds `qdl.exe` and its MinGW DLLs (libusb, libxml2, libzip and their dependencies). Upstream's `qdl-binary-windows-arm64` zip holds an x64 build as well (its CI builds both with the x86_64 MinGW toolchain), so the manifest has only `64bit` and ARM64 machines take it through Scoop's fallback (runs emulated). `checkver` follows GitHub releases. Not in Scoop's official buckets.

Writing to a device can brick it: back up first, and use `--dry-run` to check XML files without a device.

[All packages](../../README.md#packages)
