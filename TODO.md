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

## Microsoft Edge without EdgeUpdate

Goal: Edge and the WebView2 Runtime kept current by Scoop instead of MicrosoftEdgeUpdate, each as an original and a debloated package (the two not installable together). Debloat by Microsoft's own policies where they exist; delete files only where none does, from a list in `scripts/<app>/debloat.psd1`, documented on the package page. Order: 1, then 2, both tested on Windows (Teams, Office, widgets and Windows Search, apps from this bucket that use WebView2, reboot, `scoop update`, whether Windows Update brings Evergreen, Edge or EdgeUpdate back), then 3 and 4, then 5. Planned on 4 Dec 2026.

- [ ] **1. `WebView2-Runtime`**: Fixed Version cabs from `msedge.sf.dl.delivery.mp.microsoft.com`, x64 and x86 side by side (chosen: 32-bit apps need a 32-bit runtime), arm64 on ARM. Global only. One machine-wide `WEBVIEW2_BROWSER_EXECUTABLE_FOLDER` cannot serve both architectures: check the `BrowserExecutableFolder` policy (`HKLM\SOFTWARE\Policies\Microsoft\Edge\WebView2`, per app exe name or AUMID, maybe `*`) and its precedence over the variable. Read and execute for `ALL APPLICATION PACKAGES` and `ALL RESTRICTED APPLICATION PACKAGES` (icacls), so AppContainer apps (Teams' `MSTeamsRemoteModuleContainer`) can load it; check Microsoft's docs, and that the rights survive the `current` junction changing on update. Evergreen, if present, is left alone and overridden, with a warning. Uninstall removes the variable or policy. Then widen the WebView2 check in `pre_install` of `Microsoft-Teams(*)` to accept it.
- [ ] **2. `WebView2-Runtime-Debloated`**: as 1, minus `mscopilot.exe`, `copilotapp.exe`, `Copilot.dat`, `copilot_overlay_*.pak`; maybe `edge_feedback\`, `PdfPreview\`, `Trust Protection Lists\`, `notification_helper.exe`, each tested on its own. Never `msedge.dll`, `msedge.dll.sig`, `msedgewebview2.exe` or the engine's `.pak` files.
- [ ] **3. `Microsoft-Edge`**: own copy of Edge through Scoop (chosen over policies on top of the system Edge). Source to settle: the Edge for Business MSI (installs into Program Files and brings EdgeUpdate: can it be avoided?) or Edge unpacked into Scoop and run with `--user-data-dir` in persist (unofficial; no default-browser registration or `microsoft-edge:` links; does Windows repair the system Edge back?). Edge is a system component and cannot be removed officially outside the EEA. Automatic updates off by policy; Scoop updates it.
- [ ] **4. `Microsoft-Edge-Debloated`**: as 3, plus policies in `HKLM\SOFTWARE\Policies\Microsoft\Edge`: Copilot and sidebar (`HubsSidebarEnabled`), shopping, recommendations, telemetry, news on the new tab page, Startup boost, running in the background; removed on uninstall. Check every policy name against Microsoft's current list first.
- [ ] **5. `Disable-EdgeUpdate`** (name to settle): global, reversible. Services `edgeupdate` and `edgeupdatem` disabled, tasks `MicrosoftEdgeUpdateTask*` disabled, policies in `HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate` (`UpdateDefault = 0`, per-GUID update policies for Edge and WebView2 `{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}`); the previous state saved in persist and restored on uninstall. Files are not deleted: Office, Teams and Windows installers bring EdgeUpdate back, disabling survives that better (check).

## Communication

- [ ] **Zoom**: Zoom Workplace client ([zoom.us/download](https://zoom.us/download), proprietary). To check: per-user exe vs MSI, whether it can be unpacked instead of run, where settings live, its own updater. Put off on 4 Dec 2026.
- [ ] **Webex**: Cisco Webex App ([webex.com/downloads](https://www.webex.com/downloads.html), proprietary). To check: MSI only?, per-user vs per-machine, its own updater. Put off on 4 Dec 2026.
- [ ] **Jitsi Meet**: Jitsi Meet Electron ([jitsi/jitsi-meet-electron](https://github.com/jitsi/jitsi-meet-electron), Apache-2.0), open-source video meetings. To check: portable build in releases, settings folder for `persist`, auto-updater. Put off on 4 Dec 2026.

## Icons for UniGetUI

- [ ] **`Tweego`**: no logo upstream, so an own SVG (see [Icons and screenshots](docs/icons.md)). Put off on 4 Dec 2026.
- [ ] **`OpenAL-Soft`**: no logo upstream, so an own SVG. Put off on 4 Dec 2026.
- [ ] **`OpenAL`**: check whether `oalinst.exe` has a usable icon to extract; otherwise an own SVG. Put off on 4 Dec 2026.
- [ ] **`Microsoft-Teams`**, **`Microsoft-Teams-Provisioned`**: the Teams logo is a Microsoft trademark, so probably the original from the MSIX (`Images/TeamsForWorkNewAppList.targetsize-96_altform-unplated.png`, scaled to 192x192) rather than an own SVG; settle first, and check whether UniGetUI already has an icon for Teams. Put off on 4 Dec 2026.
