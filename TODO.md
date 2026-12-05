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

Goal: Edge and the WebView2 Runtime kept current by Scoop instead of MicrosoftEdgeUpdate, each as an original and a debloated package (the two not installable together). Debloat by Microsoft's own policies where they exist; delete files only where none does, from a list in `scripts/<app>/debloat.psd1`, documented on the package page. Steps 1 and 2 are `WebView2-Runtime` and `WebView2-Runtime-Debloated`, added on 4 Dec 2026 (see their pages and [Moving from the Evergreen WebView2 Runtime](docs/migrating.md#moving-from-the-evergreen-webview2-runtime)). Order: 1, then 2, both tested on Windows (Teams, Office, widgets and Windows Search, apps from this bucket that use WebView2, reboot, `scoop update`, whether Windows Update brings Evergreen, Edge or EdgeUpdate back), then 3 and 4, then 5. Planned on 4 Dec 2026.

- [ ] **Test 1 and 2 on Windows** (added on 4 Dec 2026, untested): close WebView2 apps, `scoop uninstall webview2` (extras), `scoop install -g gesu/WebView2-Runtime-Debloated`, then the *WebView2 Runtime Debloated* shortcut (machine policy shows `current` and a version); Teams, Office, widgets, Windows Search; a 32-bit WebView2 app on x64; reboot and `scoop update -g` (policy and AppContainer rights still there); Evergreen's `SetupMetrics` gone; `scoop uninstall -g` removes the policy. If something breaks with Debloated, try `WebView2-Runtime`, then bisect `debloat.psd1` group by group. Also `Microsoft-Teams` and `Microsoft-Teams-Provisioned` themselves (install, Scoop Apps shortcut, update, uninstall) and their WebView2 check with the Scoop runtime.
- [ ] **3. `Microsoft-Edge`**: own copy of Edge through Scoop (chosen over policies on top of the system Edge). Source to settle: the Edge for Business MSI (installs into Program Files and brings EdgeUpdate: can it be avoided?) or Edge unpacked into Scoop and run with `--user-data-dir` in persist (unofficial; no default-browser registration or `microsoft-edge:` links; does Windows repair the system Edge back?). Edge is a system component and cannot be removed officially outside the EEA. Automatic updates off by policy; Scoop updates it.
- [ ] **4. `Microsoft-Edge-Debloated`**: as 3, plus policies in `HKLM\SOFTWARE\Policies\Microsoft\Edge`: Copilot and sidebar (`HubsSidebarEnabled`), shopping, recommendations, telemetry, news on the new tab page, Startup boost, running in the background; removed on uninstall. Check every policy name against Microsoft's current list first. Whenever an installer runs (Edge's or EdgeUpdate's), delete the `SetupMetrics` folder it leaves (installer metrics, `*.pma`) afterwards, as `WebView2-Runtime-Debloated` does for Evergreen's; the same rule for every later debloated package.
- [ ] **5. `Disable-EdgeUpdate`** (name to settle): global, reversible. Services `edgeupdate` and `edgeupdatem` disabled, tasks `MicrosoftEdgeUpdateTask*` disabled, policies in `HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate` (`UpdateDefault = 0`, per-GUID update policies for Edge and WebView2 `{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}`); the previous state saved in persist and restored on uninstall. Files are not deleted: Office, Teams and Windows installers bring EdgeUpdate back, disabling survives that better (check).

## Communication

- [ ] **Zoom**: Zoom Workplace client ([zoom.us/download](https://zoom.us/download), proprietary). To check: per-user exe vs MSI, whether it can be unpacked instead of run, where settings live, its own updater. Put off on 4 Dec 2026.
- [ ] **Webex**: Cisco Webex App ([webex.com/downloads](https://www.webex.com/downloads.html), proprietary). To check: MSI only?, per-user vs per-machine, its own updater. Put off on 4 Dec 2026.
- [ ] **Jitsi Meet**: Jitsi Meet Electron ([jitsi/jitsi-meet-electron](https://github.com/jitsi/jitsi-meet-electron), Apache-2.0), open-source video meetings. To check: portable build in releases, settings folder for `persist`, auto-updater. Put off on 4 Dec 2026.

## Development

- [ ] **opencode**: AI coding agent for the terminal ([sst/opencode](https://github.com/sst/opencode), MIT). Asked for on 5 Dec 2026, next after the package managers. To check: Windows builds in the releases, its self-updater, where config and sessions live.
- [ ] **OpenClaw**: personal AI assistant ([openclaw/openclaw](https://github.com/openclaw/openclaw)). Asked for on 5 Dec 2026, next after opencode. To check: the upstream repository and license, whether there is a Windows build or only npm (then it depends on `gesu/NodeJS`), its gateway service and where its data lives.

## AI

- [ ] **From [Lists of open-source artificial intelligence software](https://enwp.org/Lists_of_open-source_artificial_intelligence_software)**: asked for on 5 Dec 2026; go through the list and pick the programs that make sense as Windows packages. Libraries, frameworks (PyTorch, TensorFlow, scikit-learn, LangChain…), model weights and hosted services (Colab) are not packages here. Candidates seen on the page:
  - coding agents: Codex CLI, Cline (CLI), goose (desktop and CLI), Kilo Code (CLI), Hermes Agent, Pi, Oh My Pi, OpenHands; OpenCode is already above under *Development*;
  - editor: Zed;
  - local inference: llama.cpp, Ollama, OpenVINO (runtime/tools?);
  - data mining and ML workbenches: KNIME, Orange, Weka, ELKI;
  - other: Tesseract (OCR), KataGo (Go engine), Apertium (machine translation; Windows builds?).
  To check for each: upstream, license, Windows builds (portable vs installer), self-updater, where settings and models live (`persist`; models can be large), GPU variants (CUDA/Vulkan/CPU as separate packages?), and which are already in Main/Extras. Settle with the user which ones to add and in what order.

## Upstream fixes

- [ ] **BCU icons for Scoop apps**: Bulk Crap Uninstaller takes a Scoop app's icon only from shortcut targets that are `.ico` or `.exe` (`source/UninstallTools/Factory/ScoopFactory.cs`), so the 66 packages here whose shortcut opens a `.cmd` micro-launcher get the console icon, and the fourth shortcut field (icon) is ignored. Suggest a small PR to [Klocman/Bulk-Crap-Uninstaller](https://github.com/Klocman/Bulk-Crap-Uninstaller): also try `x[3]` of each shortcut before its target. Show the diff and text before opening it. Put off on 4 Dec 2026.

## Redistributables

- [ ] **`NetFx-1.1`**: .NET Framework 1.1 (1.1.4322), the last runtime the user removed from Chocolatey (`dotnet1.1`) without a package. Researched on 5 Dec 2026, see [docs/research/netfx-1.1.md](docs/research/netfx-1.1.md): Microsoft no longer serves the files (only archive.org copies, signed by Microsoft) and does not support 1.1 on Windows 8 and later. The user decided not to make the package for now.

## Icons for UniGetUI

- [ ] **`Tweego`**: no logo upstream, so an own SVG (see [Icons and screenshots](docs/icons.md)). Put off on 4 Dec 2026.
- [ ] **`OpenAL-Soft`**: no logo upstream, so an own SVG. Put off on 4 Dec 2026.
- [ ] **`OpenAL`**: check whether `oalinst.exe` has a usable icon to extract; otherwise an own SVG. Put off on 4 Dec 2026.
- [ ] **`Microsoft-Teams`**, **`Microsoft-Teams-Provisioned`**: the Teams logo is a Microsoft trademark, so probably the original from the MSIX (`Images/TeamsForWorkNewAppList.targetsize-96_altform-unplated.png`, scaled to 192x192) rather than an own SVG; settle first, and check whether UniGetUI already has an icon for Teams. Put off on 4 Dec 2026.
