# TODO

Packages planned for the bucket, not added yet. When one is added, remove it from here (its page in [`docs/packages/`](docs/packages/README.md) and the [README](README.md) take over).

## Hardware tools

- [ ] **Hard Disk Sentinel**: HDD/SSD health monitor ([hdsentinel.com](https://www.hdsentinel.com/), proprietary). All editions, one package each: Standard, Pro, Pro Portable and Trial. To decide: names (`Hard-Disk-Sentinel`, `-Pro`, `-Pro-Portable`, `-Trial`?), which editions are installers and which are archives, where the licence key and settings live (`persist`), whether they can be installed side by side.

## Android tools

- [ ] **QFIL**: Qualcomm Flash Image Loader (part of QPST, proprietary). Decided: built from the user's own copy of the file, with its signature checked. Waiting for that file. FLOSS alternatives already in the bucket: [`QDL`](docs/packages/qdl.md), [`EDLClient`](docs/packages/edlclient.md).
- [ ] **LibUsbDotNet**: .NET wrapper for libusb ([LibUsbDotNet/LibUsbDotNet](https://github.com/LibUsbDotNet/LibUsbDotNet)). Asked to look at next to [`libusb`](docs/packages/libusb.md) (already in the bucket). To decide: whether a package makes sense at all, since it is a library for developers (NuGet), not a program.

## Games

- [ ] **EasyAntiCheat_EOS**: Epic's anti-cheat service for games on Epic Online Services (proprietary). To check: where a standalone installer comes from (games normally ship and install it themselves), whether it can be installed and updated outside a game, global install (`-g`, it is a service).
- [ ] **`EVE-Console`**: portable build of [kernoeve/EveConsole](https://github.com/kernoeve/EveConsole) for EVE Online. Asked for despite security issues found while researching it: re-check them, and state them on the package page and in `notes`.

## Redistributables

- [ ] **`OpenAL-Soft-Git`**: OpenAL Soft built from master ([kcat/openal-soft](https://github.com/kcat/openal-soft)), next to [`OpenAL-Soft`](docs/packages/openal-soft.md). To check: whether upstream's CI publishes Windows builds as downloadable artifacts or a rolling release (Actions artifacts need a sign-in), how far releases lag behind master, and the same system-folder copy and conflict check as `OpenAL-Soft` (mutually exclusive with it). Put off on 4 Dec 2026.
- [ ] **DSOAL**: DirectSound to OpenAL wrapper ([kcat/dsoal](https://github.com/kcat/dsoal), LGPL), brings back EAX and DirectSound3D in old games through OpenAL Soft. To check: where Windows binaries come from, and how to deliver it, since `dsound.dll` must go next to each game's exe, not into System32 (a script that copies it into a chosen game folder?). Put off on 4 Dec 2026.
- [ ] **WebView2 Runtime**: Microsoft Edge WebView2 Evergreen Runtime ([developer.microsoft.com/microsoft-edge/webview2](https://developer.microsoft.com/microsoft-edge/webview2/), proprietary), which new Teams needs; built into Windows 11, missing on some Windows 10 machines. The Teams packages only check for it in `pre_install`. To check: the Evergreen standalone installer (per machine, global only, taking over the copy Windows already has); not the Fixed Version cab like `extras/webview2`, which overrides WebView2 for every app of the account. Put off on 4 Dec 2026.

## Communication

- [ ] **Zoom**: Zoom Workplace client ([zoom.us/download](https://zoom.us/download), proprietary). To check: per-user exe vs MSI, whether it can be unpacked instead of run, where settings live, its own updater. Put off on 4 Dec 2026.
- [ ] **Webex**: Cisco Webex App ([webex.com/downloads](https://www.webex.com/downloads.html), proprietary). To check: MSI only?, per-user vs per-machine, its own updater. Put off on 4 Dec 2026.
- [ ] **Jitsi Meet**: Jitsi Meet Electron ([jitsi/jitsi-meet-electron](https://github.com/jitsi/jitsi-meet-electron), Apache-2.0), open-source video meetings. To check: portable build in releases, settings folder for `persist`, auto-updater. Put off on 4 Dec 2026.

## Icons for UniGetUI

- [ ] **`Tweego`**: no logo upstream, so an own SVG (see [Icons and screenshots](docs/icons.md)). Put off on 4 Dec 2026.
- [ ] **`OpenAL-Soft`**: no logo upstream, so an own SVG. Put off on 4 Dec 2026.
- [ ] **`OpenAL`**: check whether `oalinst.exe` has a usable icon to extract; otherwise an own SVG. Put off on 4 Dec 2026.
- [ ] **`Microsoft-Teams`**, **`Microsoft-Teams-Provisioned`**: the Teams logo is a Microsoft trademark, so probably the original from the MSIX (`Images/TeamsForWorkNewAppList.targetsize-96_altform-unplated.png`, scaled to 192x192) rather than an own SVG; settle first, and check whether UniGetUI already has an icon for Teams. Put off on 4 Dec 2026.
