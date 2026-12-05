# Qualcomm-QDLoader-Driver

| | |
|---|---|
| Manifest | [`bucket/Qualcomm-QDLoader-Driver.json`](../../bucket/Qualcomm-QDLoader-Driver.json) |
| Upstream | Qualcomm (proprietary), through the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=Qualcomm%20Incorporated%20Ports%202.1.2.2) |
| Install | `scoop install -g gesu/Qualcomm-QDLoader-Driver   # driver, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Qualcomm-QDLoader-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Qualcomm-QDLoader-Driver`) |

Qualcomm's USB serial driver, `qcusbser.sys`. With it, a phone in EDL mode (Emergency Download, `USB\VID_05C6&PID_9008`) shows up under *Ports* as *Qualcomm HS-USB QDLoader 9008 (COMn)*, which is what QFIL, MiFlash's EDL flashing and [`QDL`](qdl.md)'s `qud` backend talk to. The same INF also covers the diagnostic, NMEA and modem-serial ports of Qualcomm devices (314 hardware IDs, all `VID_05C6`). Windows Update often installs this driver by itself when a device in EDL mode is plugged in; this package is for machines where it does not (offline, updates for drivers turned off) or to have it ready in advance.

## Where it comes from

Qualcomm does not publish the driver openly: it ships in QPST and QUD, behind a Qualcomm account. The copies found on phone-flashing sites are of unknown origin. The Microsoft Update Catalog has Qualcomm's own driver packages that passed Microsoft's hardware certification (WHQL), the same ones Windows Update installs; this package takes one from there.

- **Entry:** *Qualcomm Incorporated - Ports - 3/25/2016 12:00:00 AM - 2.1.2.2*, 12.1 MB, the newest general Qualcomm serial package in the catalog. The catalog marks it for Windows XP to 8.1, but its signed catalog `qcser.cat` also lists Windows 10 (`2:10.0`, `_v100_RS1`, `_v100_X64_RS1`).
- **Signature:** `qcser.cat` is signed by *Microsoft Windows Hardware Compatibility Publisher*, so Windows installs it without asking whether to trust the publisher.
- **Download:** a fixed `.cab` on `catalog.s.download.windowsupdate.com`; its SHA-1 is in the file name (`fba473728483260906ba044af3c063e309e6259d`) and matches the download. The SHA-256 in the manifest comes from that download.
- **Builds:** `x86` and `x64` (`serial\i386`, `serial\amd64`). There is no ARM64 build; the catalog's other entry, *Qualcomm HS-USB QDLoader 9008* 2.1.1.0 of 2014, is older and has 32-bit ARM, not ARM64. Newer WDF-based Qualcomm serial drivers (`qcwdfser`, 1.0.x) are in the catalog only from device makers (Telit, Lenovo, Foxconn and others) and were not checked for `PID_9008`.
- **No `checkver`:** the catalog has no stable address for the latest version, and this package has not changed since 2016.

The cab also holds Qualcomm's network (`qcnet`, `qcwwan`), modem (`qcmdm`), filter and QDSS drivers, RNDIS INFs and an old copy of Google's WinUSB driver. `pre_install` deletes all of that and keeps only `qcser.inf`, `qcser.cat` and `serial\`. For Google's driver use [`Google-USB-Driver`](google-usb-driver.md).

## Install and uninstall

**Not portable**, like [`Google-USB-Driver`](google-usb-driver.md): `pnputil /add-driver qcser.inf /install` adds the package to the Windows driver store and installs it on connected devices that match. Global install only, from an elevated shell. Windows keeps the published copy as `%windir%\INF\oem<N>.inf`. Many device makers' Qualcomm drivers also name their catalog `qcser.cat`, so this package's copies are found by that name together with `DriverVer = 03/25/2016,2.1.2.2`. The names this install added go into `published-inf.txt` in the persist folder (`%ProgramData%\scoop\persist\Qualcomm-QDLoader-Driver`). `scoop uninstall -g` deletes only those, and only if the file is still this package, since Windows reuses `oem<N>.inf` names; devices that used it fall back to another driver or to none. If the same package was already in the driver store, nothing is recorded and uninstall leaves it.

## WinUSB instead

[`EDLClient`](edlclient.md) and QDL's `usb` backend need WinUSB on the EDL device, not this driver. [`Zadig`](zadig.md) binds WinUSB to that one device and replaces this driver there; to go back, pick *Qualcomm HS-USB QDLoader 9008* in Device Manager (*Update driver* → *Browse my computer* → *Let me pick*), or uninstall that device with *Delete the driver* unchecked and plug it in again.

No Qualcomm driver package was found in Scoop's Extras and Nonportable buckets (searched by name: `qualcomm-usb-driver`, `qpst`); the search on scoop.sh across all buckets was not run.

[All packages](../../README.md#packages)
