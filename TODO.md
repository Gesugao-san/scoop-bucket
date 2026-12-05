# TODO

Packages planned for the bucket, not added yet. When one is added, remove it from here (its page in [`docs/packages/`](docs/packages/README.md) and the [README](README.md) take over).

## Hardware tools

- [ ] **Attack-Shark-Software**: configuration software for Attack Shark mice and keyboards (Guangzhou Junxingcheng Electronic Technology, proprietary), 1.1 on the user's PC (Inno Setup, x86, `%ProgramFiles(x86)%\Attack Shark Software`), publisher site `freewolfgaming.com.cn`. Asked for on 5 Dec 2026. To check: the official download (attackshark.com?) and whether it is one program for every device or one per model, whether the Inno Setup unpacks (`innosetup`), drivers or services it installs, where settings live; VirusTotal, since it is an unsigned vendor tool.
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

## AI

- [ ] **From [Lists of open-source artificial intelligence software](https://enwp.org/Lists_of_open-source_artificial_intelligence_software)**: asked for on 5 Dec 2026; go through the list and pick the programs that make sense as Windows packages. Libraries, frameworks (PyTorch, TensorFlow, scikit-learn, LangChain…), model weights and hosted services (Colab) are not packages here. Candidates seen on the page:
  - coding agents: Codex CLI, Cline (CLI), goose (desktop and CLI), Kilo Code (CLI), Hermes Agent, Pi, Oh My Pi, OpenHands; OpenCode is in the bucket (`opencode`, 5 Dec 2026);
  - editor: Zed;
  - local inference: llama.cpp, OpenVINO (runtime/tools?); Ollama is in the bucket (`Ollama`, `Ollama-ROCm`, `Ollama-App`, 5 Dec 2026);
  - data mining and ML workbenches: KNIME, Orange, Weka, ELKI;
  - other: Tesseract (OCR), KataGo (Go engine), Apertium (machine translation; Windows builds?).
  To check for each: upstream, license, Windows builds (portable vs installer), self-updater, where settings and models live (`persist`; models can be large), GPU variants (CUDA/Vulkan/CPU as separate packages?), and which are already in Main/Extras. Settle with the user which ones to add and in what order.

## Queue (5 Dec 2026)

Asked for on 5 Dec 2026, in this order:

- [ ] **Lua-Source** (name to decide): Lua 5.5.1 built from lua.org's sources, since LuaBinaries has no Windows build of it yet; [`Lua`](docs/packages/lua.md) (LuaBinaries 5.5.0) is in the bucket. Asked for on 5 Dec 2026. Plan: a workflow in this bucket builds the tarball (SHA-256 from lua.org) with MinGW-w64 for x64/x86/ARM64 and publishes the zip in the bucket's GitHub Releases; the manifest downloads it from there. Same mechanism as the planned Git and 7zip mirror copies.
- [ ] **BusyBox**: [frippery.org/busybox](https://frippery.org/busybox/) (GPL-2.0). From the user's PC (main/busybox). Its `sh`, `bash` and other shims collide with `gesu/Git`: decide which applets get shims.
- [ ] **Windows-App-Runtime**: Microsoft's Windows App SDK runtime (the *Windows App Runtime DDLM* entries on the user's PC are its parts), as a redistributable like the other runtimes. To check: the official `WindowsAppRuntimeInstall-<arch>.exe` per 1.x line, silent install (`--quiet`), detection of installed versions, one package per line (1.6, 1.7, 1.8) and an `-All`.
- [ ] **Cascadia Nerd Fonts**: CascadiaCode-NF, CascadiaMono-NF and their `-Mono`/`-Propo` variants ([ryanoasis/nerd-fonts](https://github.com/ryanoasis/nerd-fonts), OFL-1.1), from the user's PC (nerd-fonts bucket, 3.5.1). To check: how fonts are installed per user without admin (Scoop's nerd-fonts bucket scripts), and whether the bucket wants a *Fonts* category.
- Not packages: *Microsoft Visual Studio Setup WMI Provider* and *Setup Configuration* are parts of the Visual Studio Installer, installed with Visual Studio or its Build Tools.
- [ ] **copyparty**: portable file server (HTTP/WebDAV/FTP/TFTP/SMB, uploads, media thumbnails) ([9001/copyparty](https://github.com/9001/copyparty), MIT). Asked for on 5 Dec 2026, put off the same day. Found: v1.20.29; release assets `copyparty.exe` (Windows 8+, SHA-256 `8f8b1d1b5a7a85d7b0621749e0acd9bce1578ae92c6e595bf8d17f95ae522d8b`), `copyparty32.exe` (Windows 7+, old Python 3.7.9: upstream says never expose it to the internet) and `copyparty-sfx.py` (upstream's recommendation, runs on the system Python; `2adc153759cd50f83e0a5ffb4d027122271aa2a52bc0e930a339821fd1cd17d2`). Not in Main or Extras. To decide: exe or sfx with `depends` on [`Python-3`](docs/packages/python-3.md) (or both), config file (`-c copyparty.conf`) in persist, ffmpeg suggestion ([`FFmpeg-yt-dlp`](docs/packages/ffmpeg-yt-dlp.md)) for thumbnails, firewall note, a micro-launcher shortcut.
- [ ] **HxD**: waiting for mh-nexus.de, which answered 502 on 5 Dec 2026.
- Not packages: *Windows Package Manager Source (winget-font)* comes with [`WinGet`](docs/packages/winget.md) (App Installer); *Sysinternals Suite* is [`Sysinternals`](docs/packages/sysinternals.md); *App Installer* is [`WinGet`](docs/packages/winget.md).

## From the user's PC (5 Dec 2026, second list)

From the user's BCU export of 5 Dec 2026, asked for on 5 Dec 2026. For each: upstream, license, portable vs installer, self-updater, where settings live (`persist`), the copy installed now (Chocolatey, WinGet, Scoop's Main/Extras or a setup: migrate with [`docs/migrating.md`](docs/migrating.md)), and which are already in Main/Extras.

- [ ] **qBittorrent**: [qbittorrent/qBittorrent](https://github.com/qbittorrent/qBittorrent) (GPL-2.0-or-later), 5.3.1 installed with its NSIS setup. Portable mode with a `profile` folder next to the exe; the user's [rulesets](https://github.com/Gesugao-san/rulesets) have lists for qBittorrent (Enhanced): also an Enhanced Edition package?
- [ ] **DB-Browser-for-SQLite**: [sqlitebrowser/sqlitebrowser](https://github.com/sqlitebrowser/sqlitebrowser) (MPL-2.0 / GPL-3.0), 3.13.1 from WinGet; official portable zip. Category *Databases*.
- [ ] **OONI-Probe**: OONI Probe Desktop ([ooni/probe-desktop](https://github.com/ooni/probe-desktop), BSD-3-Clause), 3.10.0; Electron with its own updater. Also the CLI (`ooniprobe`)?
- [ ] **OOSU10**: O&O ShutUp10++ ([oo-software.com](https://www.oo-software.com/en/shutup10), freeware), single portable exe; settings exported as `.cfg`.
- [ ] **Reset-Windows-Update-Tool**: [wureset.com](https://wureset.com/) (Manuel Gil), 11.1.0 from Chocolatey. To check: the official download, needs administrator rights.
- [ ] **HD-Tune**: HD Tune 2.55 ([hdtune.com](https://www.hdtune.com/), EFD Software, freeware; Pro is paid). Inno Setup; *Hardware tools*.
- [ ] **NET-Version-Detector**: ASoft .NET Version Detector ([asoft.be](https://www.asoft.be/prod_netver.html), freeware), from Chocolatey.
- [ ] **dotNetInstaller**: [dblock/dotnetinstaller](https://github.com/dblock/dotnetinstaller) (MIT), 3.2.115, bootstrapper builder; abandoned? check the last release.
- [ ] **Steam-ROM-Manager**: [SteamGridDB/steam-rom-manager](https://github.com/SteamGridDB/steam-rom-manager) (GPL-3.0), 2.6.3; portable build in releases.
- [ ] **Yarn**: Yarn 1 classic ([yarnpkg/yarn](https://github.com/yarnpkg/yarn), BSD-2-Clause), 1.22.22, installed twice (Scoop's Main and Chocolatey's MSI): the package should say to remove one. Yarn 2+ comes through Corepack in [`NodeJS`](docs/packages/nodejs.md).
- [ ] **sudo**: from the user's PC (`main/sudo`, psutils, 2020). Windows 11 24H2+ has its own `sudo`; gsudo is the maintained alternative: decide which to package, conflict with Windows' own `sudo.exe`.
- [ ] **Mono**: [mono-project.com](https://www.mono-project.com/) (MIT), 6.12.0.206 MSI, installed twice (an MSI and a leftover folder); WineHQ took over Mono in 2024: check where current Windows builds come from.
- [ ] **DNS-Jumper**: [sordum.org/dns-jumper](https://www.sordum.org/dns-jumper/) (freeware), 2.3 from Scoop's Extras; portable, settings in its ini.
- [ ] **UCRT**: Universal CRT redistributable (10.0.26624 on the user's PC, from the Windows SDK), as a redistributable for Windows 7/8.1 (KB2999226); on Windows 10+ it is part of the system.
- [ ] **VB6-Runtime**: *Microsoft Visual Basic/C++ Runtime (x86)* 1.1.0 (VB6 runtime with common controls), as a redistributable.
- [ ] **VS-Build-Tools-CPP** (name to decide): Visual Studio Build Tools with the C++ workload (MSVC compiler, Windows SDK; the *Visual C++ build tools workload for Visual Studio 2026 Build Tools* and *Visual C++ 2022 Debug Runtime* entries on the user's PC), asked for on 5 Dec 2026. Microsoft's bootstrapper (`vs_BuildTools.exe`) cannot be portable: the package would run it with `--quiet --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended`, global only, and the uninstaller would call the Visual Studio Installer. To check: how to detect an existing install (`vswhere`), how updates work (the installer updates itself and the workload), size (several GB), and whether `main/vs_buildtools` or similar exists. Rustup's msvc toolchain needs it (see [`Rustup`](docs/packages/rustup.md)).
- [ ] **The-Powder-Toy** and **OpenTTD**: installed through Steam on the user's PC, but both are open source with standalone builds ([powdertoy.co.uk](https://powdertoy.co.uk/), GPL-3.0; [openttd.org](https://www.openttd.org/), GPL-2.0): standalone packages, or Steam-launcher packages like [`PlanetSide-2`](docs/packages/planetside-2.md)? *Prosperous Universe* is a Steam game.
- [ ] **RPG Maker**: asked for "if possible". Proprietary and paid (Gotcha Gotcha Games / Kadokawa). To check: whether the official free trial of RPG Maker MZ (rpgmakerweb.com) can be packaged, the old free RTP packages (RPG Maker 2000/2003/XP/VX/VX Ace RTP, needed to play games made with them: likely the best fit), and the Steam versions as launcher packages.
- Not packages: ASUS ROG Live Service, ROGLSLoader, AsusROGLSLService, ASUS Update Helper, ASUS Framework Service, AsIO3 Driver, Armoury Crate Service and `{6EE02C78-…}` are parts of Armoury Crate, which installs and updates them itself; *Easy eSports client* comes with Steam games; EasyAntiCheat_EOS is under *Games*; VSTOR 2010 is [`VSTOR-2010`](docs/packages/vstor-2010.md).

## From Gena's PC

Programs a friend uses, listed on 5 Dec 2026, to bring into the bucket. His OS is still unclear (Windows Vista SP2 or a Windows 10/Server): Scoop does not run on Vista, so settle that first. For each: upstream, license, portable vs installer, where settings live (`persist`), and which are already in Main/Extras.

- [ ] **HxD**: hex editor ([mh-nexus.de](https://mh-nexus.de/en/hxd/), freeware), portable zip.
- [ ] **Mixcraft**: Acoustica's DAW (proprietary, paid, serial number). Researched on 5 Dec 2026: current is Mixcraft 10.6 (Recording Studio and Pro Studio); the download page offers a fully working two-week trial ([acoustica.com/mixcraft/download](https://acoustica.com/mixcraft/download)) that installs next to an older Mixcraft instead of over it. Needs 64-bit Windows 7 SP1 or later, so it does not run on Vista; Mixcraft 9 is no longer offered. To decide: whether a package for a paid trial makes sense (a `Mixcraft` package that installs the trial, the licence entered in the app); to check once `acoustica.com` is reachable: the installer type, whether it unpacks, where the serial and settings live, its own updater.
- [ ] **Macromedia Flash 8**: researched on 5 Dec 2026. Proprietary and paid; Adobe no longer offers it for download, and Adobe's community experts say only licence holders may download it, so sites that offer it for free are not an option. Possible: a package built from the user's own installer with its hash checked, as decided for QFIL (Windows 2000/XP officially, runs on later Windows). For playing SWF files, [`Ruffle`](docs/packages/ruffle.md) is in the bucket (5 Dec 2026). Adobe Animate, Flash's successor, was discontinued on 1 March 2026.

## From the laptop's Chocolatey

From the laptop's BCU export of 5 Dec 2026: installed with Chocolatey there, not in the bucket yet. Asked for on 5 Dec 2026. For each: upstream, license, portable vs installer, self-updater, where settings live (`persist`), conflict with the Chocolatey copy (migrate with [`docs/migrating.md`](docs/migrating.md)), and which are already in Main/Extras.

### Apps

- [ ] **AnyDesk**: remote desktop (proprietary; Chocolatey had `anydesk.install` and `anydesk.portable`). To decide: portable only or also the service for unattended access, like `RustDesk` and `RustDesk-Service`.
- [ ] **AutoHotkey**: scripting for hotkeys and automation (GPL-2.0; Chocolatey had the portable build). To check: v2 and v1 (legacy scripts) as two packages?
- [ ] **Google Chrome**: browser (proprietary). To check: whether a Scoop package makes sense next to Google's own updater (like the Edge plan above); enterprise MSI vs the standalone installer.
- [ ] **Java Decompiler GUI** (JD-GUI, GPL-3.0): needs a Java runtime (`temurin*-jre` are on the laptop). To check: upstream activity, jar vs exe wrapper.
- [ ] **KDE Connect**: phone integration (GPL-2.0+, KDE). To check: Windows builds from KDE's binary factory or the Microsoft Store, installer vs portable.
- [ ] **PSPad**: text editor (freeware). To check: portable zip, settings in `PSPad.ini`.
- [ ] **Steam**: game client (proprietary). To check: whether it makes sense in Scoop at all (it updates and lives in its own folder; the bucket's games already detect Steam); Main/Extras have one?
- [ ] **Telegram**: Telegram Desktop (GPL-3.0). To check: portable zip with `tdata` in persist, its own updater (turn off), conflicts with the installed copy.
- [ ] **Thunderbird**: mail client (MPL-2.0). To check: portable profile (`-profile` into persist) vs the regular profile in %APPDATA%, its updater (policy `DisableAppUpdate`), language packs.
- [ ] **VLC**: media player (GPL-2.0). To check: the 7z/zip build, `vlcrc` portable mode, 3.0 vs 4.0 nightly.
- [ ] **Windows Terminal**: (MIT). To check: portable zip vs MSIX (Microsoft.UI.Xaml and VCLibs dependencies, see below); settings path in portable mode.

### Development

- [ ] **Visual Studio Code**: (proprietary build of MIT code). To check: portable mode (`data` folder in persist, extensions and settings move there), its updater; VSCodium as an alternative. VS Code extensions are installed from VS Code itself, not by Scoop.
- [ ] **Visual Studio 2019 Build Tools** with the C++ workload (`visualstudio2019buildtools`, `visualstudio2019-workload-vctools`). To check: a bootstrapper package like the runtimes (installs, does not uninstall), 2019 vs 2022/2026 Build Tools, which workloads; Rustup and Python's C extensions need them.
- [ ] **Mono**: (MIT). To check: still maintained (WineHQ took it over), MSI vs zip.
- [ ] **Yarn** and **pnpm**: Node.js package managers. To check: Corepack (shipped with Node.js) vs own packages, standalone pnpm exe.
- [ ] **jq**: JSON processor (MIT). Single exe; Main has it.
- [ ] **GLFW 3**: library (zlib). To check: whether a library-only package makes sense (like `libusb`).
- [ ] **Nerd Fonts CascadiaCode**: font (OFL-1.1). To check: how fonts are installed per user or machine-wide (Scoop's nerd-fonts bucket does it), and uninstall.

### Dependencies

- [ ] **Microsoft.UI.Xaml 2.7** and **Microsoft.VCLibs** (`microsoft-ui-xaml-2-7`, `microsoft-vclibs-140-00`): MSIX framework packages that Chocolatey's winget and Windows Terminal needed. To check: whether anything still needs them once those move to the bucket (WinGet brings its own dependencies); likely records only.

### Outdated

- [ ] **Microsoft Web Services Enhancements (WSE) 3.0** (`MicrosoftWSE`): 2005 add-on for .NET 2.0 ASMX services (WS-Security, MTOM), replaced by WCF in .NET 3.0, unsupported. Only old programs that reference `Microsoft.Web.Services3.dll` need it. First check on the laptop whether anything uses it (`WHERE /R "%ProgramFiles%" Microsoft.Web.Services3.dll`, also `%ProgramFiles(x86)%`); a package only if something does, like the runtime packages (installs, does not uninstall).
- [ ] **.NET Framework 4.5.1 and 4.5.2 Developer Packs** (`netfx-4.5.1-devpack`, `netfx-4.5.2-devpack`): reference assemblies for building projects that target 4.5.1/4.5.2 (out of support since April 2022); not needed to run programs. Only for building such projects with VS 2019 Build Tools; the NuGet packages `Microsoft.NETFramework.ReferenceAssemblies.net451`/`net452` do the same per project. Probably no package; decide with the user.

## From Kirill's PC (6 Dec 2026)

Programs on Kirill's (the user's friend's) PC, from his installed-apps list of 6 Dec 2026, gone through line by line. Already in the bucket: 7-Zip, Apple Mobile Device Support, Git, Node.js, Notepad++, OpenAL, Paint.NET, PhysX (legacy and system software), Python 3 and its launcher, Radmin VPN, Steam, Windows Terminal, opencode, Visual C++ 2005 to v14, .NET Desktop Runtime 6 and 10, XNA 4.0 Refresh, VSTO 2010 runtime, Microsoft Teams, WinGet (App Installer), Claude Desktop. Already listed above: .NET Framework 1.1 (`NetFx-1.1`), HxD, qBittorrent, Telegram, Microsoft Edge, Windows App Runtime.

### Apps

- [ ] **AmneziaVPN**: VPN client for AmneziaWG and XRay ([amnezia-vpn/amnezia-client](https://github.com/amnezia-vpn/amnezia-client), GPL-3.0), 5.0.3.0 on his PC. To check: Qt installer framework (`maintenancetool.exe`), its service and TAP/Wintun driver (global only), whether a portable layout works.
- [ ] **Audacity**: audio editor ([audacity/audacity](https://github.com/audacity/audacity), GPL-3.0), 3.6.1 on his PC. To check: the portable zip in releases, settings in a `Portable Settings` folder for `persist`.
- [ ] **balenaEtcher**: writes images to USB sticks and SD cards ([balena-io/etcher](https://github.com/balena-io/etcher), Apache-2.0), 2.1.4. To check: the portable build in releases (Squirrel installer on his PC), admin rights for raw disk writes.
- [ ] **Blender**: 3D suite ([blender.org](https://www.blender.org/download/), GPL-2.0-or-later); his copy is the Steam one (app 365670). To check: the official portable zip, `portable` config folder for `persist`, LTS vs. latest as two packages.
- [ ] **Chatbox**: desktop client for LLM APIs and local models ([chatboxai/chatbox](https://github.com/chatboxai/chatbox), GPL-3.0 for the community edition), 1.21.1. To check: which builds are open source vs. the closed Pro app, electron-builder NSIS setup to unpack, data folder; fits next to `Ollama`.
- [ ] **CMake**: build system ([Kitware/CMake](https://github.com/Kitware/CMake), BSD-3-Clause), 4.3.1. Official zip in releases; Main has `cmake` (compare in `docs/compared.md`).
- [ ] **CrazyBump**: normal/displacement map generator (proprietary freeware, old free version). To check: an official download of the last free version, license.
- [ ] **Creepify Launcher**: launcher by CREEPIFY, 0.96.12. To check: what it is (game launcher?), official site and download, license; VirusTotal first.
- [ ] **Discord**: chat client (proprietary). Squirrel per-user installer that updates itself. To check: whether a Scoop package can work at all (Update.exe, the `app-<version>` folders), or a portable layout; Extras has `discord`?
- [ ] **Epic Games Launcher**: (proprietary) MSI, machine-wide, updates itself. To check: package that runs the MSI with `uninstaller`, or only a detection/shortcut package.
- [ ] **Firefox**: browser ([mozilla.org](https://www.mozilla.org/firefox/), MPL-2.0), 161.0 ru on his PC. To check: the official setup unpacked with 7-Zip into a portable layout with the profile in `persist` (as `LibreWolf`), language packs, the Maintenance Service left out; Extras has `firefox`.
- [ ] **GitHub Desktop**: ([desktop/desktop](https://github.com/desktop/desktop), MIT), 3.7.1. Squirrel per-user installer. To check: unpacking the Squirrel `.nupkg` into a portable layout, its self-updater, data in `%APPDATA%\GitHub Desktop`.
- [ ] **Happ**: proxy client ("Happ - Proxy Utility", FlyFrogLLC), 4.8.3. To check: official site and source, license, what core it uses (Xray?), Inno Setup to unpack, service/TUN driver; VirusTotal.
- [ ] **HoYoPlay**: HoYoverse's game launcher (proprietary), 1.18.0. To check: the official installer, whether it can live in Scoop (it installs games into its own folder and updates itself).
- [ ] **IDA Free**: instead of IDA Professional (paid, see below): Hex-Rays' free edition ([hex-rays.com/ida-free](https://hex-rays.com/ida-free)). To check: download without sign-in, license terms for repackaging, installer type.
- [ ] **iTunes**: (Apple, proprietary) 12.13.12.3. The bucket already unpacks `iTunes64Setup.exe` for `Apple-Mobile-Device-Support`; a full iTunes package from the same file: MSIs inside, global install.
- [ ] **J.A.C.K.**: level editor for GoldSrc and Source ([jack.hlfx.ru](https://jack.hlfx.ru/), freeware), 1.1. To check: the official download, Inno Setup to unpack, config and game profiles for `persist`.
- [ ] **LLVM**: compilers and tools ([llvm/llvm-project](https://github.com/llvm/llvm-project), Apache-2.0 with LLVM exception), 23.1.0. To check: the Windows tarball in releases (or the NSIS setup unpacked), size; Main has `llvm`.
- [ ] **MicroSIP**: SIP softphone ([microsip.org](https://www.microsip.org/), GPL-2.0), 3.22.12. Official portable zip; `microsip.ini` for `persist`; Extras has `microsip`.
- [ ] **MPC-HC**: video player ([clsid2/mpc-hc](https://github.com/clsid2/mpc-hc), GPL-3.0), 2.8.5. Portable zip in releases (`mpc-hc64.ini` for `persist`); Extras has `mpc-hc-fork`.
- [ ] **Mumble**: voice chat ([mumble-voip/mumble](https://github.com/mumble-voip/mumble), BSD-3-Clause), 1.5.857. To check: MSI/Burn installer, a portable layout, settings in `%APPDATA%\Mumble`; Extras has `mumble`.
- [ ] **OBS Studio**: recording and streaming ([obsproject/obs-studio](https://github.com/obsproject/obs-studio), GPL-2.0), 32.0.4. Portable zip in releases, portable mode by a `portable_mode` file with settings in `config` for `persist`; virtual camera needs a global registration; Extras has `obs-studio`.
- [ ] **Open-Shell**: classic Start menu ([Open-Shell/Open-Shell-Menu](https://github.com/Open-Shell/Open-Shell-Menu), MIT), 4.4.198. To check: the setup's MSIs, Explorer shell extension registration (global, restart Explorer), uninstall cleanly; Nonportable has one?
- [ ] **OneDrive**: (Microsoft, proprietary) per-user `OneDriveSetup.exe`. To check: whether a package that runs Microsoft's installer makes sense (it is preinstalled on Windows 11 and updates itself), or only a removal/restore helper.
- [ ] **Power Automate Desktop**: (Microsoft, proprietary) Store app on his PC; Microsoft also ships an MSI installer. To check: that MSI, machine-wide.
- [ ] **Rockstar Games Launcher**: (proprietary) installer from rockstargames.com, updates itself. To check: as Epic Games Launcher.
- [ ] **Slik Subversion**: command-line SVN client ([sliksvn.com](https://sliksvn.com/download/), Apache-2.0), 1.14.5. MSI: unpack with lessmsi into a portable layout.
- [ ] **Ubisoft Connect**: (proprietary) launcher, updates itself. To check: as Epic Games Launcher.
- [ ] **Unity Hub** and **Unity Editor**: (Unity, proprietary, free Personal licence), Hub 3.18.3, Editor 6000.3.11f1. To check: Hub's electron-builder setup unpacked; editors are better installed by the Hub (one package per editor version is impractical).
- [ ] **Vulkan SDK**: (LunarG, mixed open-source licences), 1.4.350.0. To check: the Qt installer framework installer, `VULKAN_SDK` and PATH variables, size; global.
- [ ] **WinMerge**: diff and merge ([WinMerge/winmerge](https://github.com/WinMerge/winmerge), GPL-2.0), 2.16.56.2. Portable zip in releases; Extras has `winmerge`.
- [ ] **Armoury Crate**: ASUS's hardware app (Store app plus services on his PC). Only on ASUS hardware, installs its own services and drivers. To check: ASUS's installer, uninstall tool, whether a package adds anything (see the Armoury Crate note under *From the user's PC*).

### Development and redistributables

- [ ] **DotNet-SDK-9**: .NET SDK 9 (his comes with Visual Studio). The bucket has `DotNet-SDK` (newest line); versioned SDK packages, like `DotNet-Desktop-<n>`?
- [ ] **Python-3.9**: Python 3.9.13 (end of life since Oct 2025), next to `Python-3`, for old projects. Like `Python-2`: official installer unpacked, `python3.9` only.
- [ ] **Windows SDK**: 10.0.19041 and 10.0.26100 on his PC (`winsdksetup.exe`). To check: machine-wide only, features to pick (`/features`), size; versioned packages.
- [ ] **Microsoft GameInput**: redistributable MSI (10.1.26100). To check: official download (NuGet package `Microsoft.GameInput` or the redist MSI), global.
- [ ] **Visual J# 1.1 redistributable**: next to `NetFx-1.1`, for old .NET 1.1 apps. To check: Microsoft download, works on Windows 11?
- [ ] **SQL Server 2008 R2 Feature Pack components**: Shared Management Objects (x86, x64), System CLR Types (x86, x64), Data-Tier Application Framework, Transact-SQL Language Service. To check: the Feature Pack MSIs still on Microsoft's download center, one package or one per MSI.
- [ ] **SQL Server System CLR Types 2019**: redistributable MSI (15.0.2000.5) from the SQL Server 2019 Feature Pack.
- [ ] **SQL Server Compact 3.5 SP2**: redistributable (x86 and x64 MSIs). Microsoft download center.
- [ ] **Microsoft Sync Framework 1.0 SP1**: runtime, services, SDK and Sync Services for ADO.NET 2.0 (x86/x64 MSIs). To check: still on Microsoft's download center.
- [ ] **TFS 2010 Object Model**: standalone redistributable MSI (10.0.30319). To check: download availability.
- [ ] **Windows Media Video 9 VCM**: Microsoft's WMV9 codec for Video for Windows (`wmv9vcm.inf`). To check: Microsoft download (`WMV9VCMsetup.exe`), 64-bit?
- [ ] **NVIDIA Cg Toolkit**: Cg compiler (1.4 on his PC; last is 3.1, 2012), needed by old games and tools. To check: NVIDIA's download page, licence.
- [ ] **Autodesk FBX SDK**: 2020.3.7 on his PC. Free download from Autodesk (licence accepted on the site). To check: a direct link, whether the licence allows unattended install by a package manager, versioned packages.
- [ ] **X-Ray CoP SDK 0.7**: S.T.A.L.K.E.R.: Call of Pripyat SDK, released free by GSC Game World. To check: an official or authoritative download (GSC's site is gone), licence.
- [ ] **NVIDIA App** and the **NVIDIA graphics driver**: (proprietary) NVIDIA App 11.0.5 and driver 581.80 on his PC. To check: driver from NVIDIA's servers unpacked and installed with `pnputil` (like the catalog drivers), or NVIDIA's installer with `-s`; NVIDIA App's installer.

### Games outside Steam

- [ ] **INCorporated TechDemo (2005-10-04)**: Galahan Games' free tech demo. To check: an official or archived download, licence, whether it still runs.
- [ ] **Chaser**: *Chaser World Studio 2000* is the level editor that comes with Chaser on Steam (in its `steamapps\common\Chaser` folder). To check: Chaser's Steam app id; then a Steam-launcher package for the game, with the editor's shortcut.

### Steam games

Steam-launcher packages like [`PlanetSide-2`](docs/packages/planetside-2.md) and [`Spacewar`](docs/packages/spacewar.md) (the game is installed and updated by Steam; the package gives a Scoop Apps shortcut). For each: check SteamDB and PCGamingWiki (launch options, where settings and saves live), whether it is free, and whether it is worth a package. Blender is above, as a standalone package.

- [ ] **Alien Swarm**: [Steam app 630](https://steamdb.info/app/630/).
- [ ] **Alien Swarm: Reactive Drop**: [Steam app 563560](https://steamdb.info/app/563560/).
- [ ] **BABBDI**: [Steam app 2240530](https://steamdb.info/app/2240530/).
- [ ] **Braid, Anniversary Edition**: [Steam app 499180](https://steamdb.info/app/499180/).
- [ ] **Counter-Strike: Source**: [Steam app 240](https://steamdb.info/app/240/).
- [ ] **Creepy Support**: [Steam app 3685900](https://steamdb.info/app/3685900/).
- [ ] **DARK SOULS: REMASTERED**: [Steam app 570940](https://steamdb.info/app/570940/).
- [ ] **Darwinia**: [Steam app 1500](https://steamdb.info/app/1500/).
- [ ] **Deep Rock Galactic**: [Steam app 548430](https://steamdb.info/app/548430/).
- [ ] **DOOM 3**: [Steam app 9050](https://steamdb.info/app/9050/).
- [ ] **F.E.A.R.**: [Steam app 21090](https://steamdb.info/app/21090/).
- [ ] **F.E.A.R. 2: Project Origin**: [Steam app 16450](https://steamdb.info/app/16450/).
- [ ] **Grand Theft Auto: Vice City**: [Steam app 12110](https://steamdb.info/app/12110/).
- [ ] **Gretel & Hansel Demo**: [Steam app 4111940](https://steamdb.info/app/4111940/).
- [ ] **GTFO**: [Steam app 493520](https://steamdb.info/app/493520/).
- [ ] **Hidden & Dangerous 2: Courage Under Fire**: [Steam app 703320](https://steamdb.info/app/703320/).
- [ ] **Higurashi When They Cry Hou - Ch.1 Onikakushi**: [Steam app 310360](https://steamdb.info/app/310360/).
- [ ] **INFRA**: [Steam app 251110](https://steamdb.info/app/251110/).
- [ ] **Military Conflict: Vietnam**: [Steam app 1012110](https://steamdb.info/app/1012110/).
- [ ] **Mosa Lina**: [Steam app 2477090](https://steamdb.info/app/2477090/).
- [ ] **NecroVisioN: Lost Company**: [Steam app 46250](https://steamdb.info/app/46250/).
- [ ] **Neuro Hunter**: [Steam app 4899790](https://steamdb.info/app/4899790/).
- [ ] **Painkiller: Black Edition**: [Steam app 39530](https://steamdb.info/app/39530/).
- [ ] **Penumbra: Overture**: [Steam app 22180](https://steamdb.info/app/22180/).
- [ ] **RetroSpace Demo**: [Steam app 2783450](https://steamdb.info/app/2783450/).
- [ ] **Selaco**: [Steam app 1592280](https://steamdb.info/app/1592280/).
- [ ] **Super Meat Boy**: [Steam app 40800](https://steamdb.info/app/40800/).
- [ ] **Team Fortress 2**: [Steam app 440](https://steamdb.info/app/440/).
- [ ] **Terraria**: [Steam app 105600](https://steamdb.info/app/105600/).
- [ ] **THE DEEPEST CASTLE**: [Steam app 4702000](https://steamdb.info/app/4702000/).
- [ ] **The New Flesh**: [Steam app 3692660](https://steamdb.info/app/3692660/).
- [ ] **Thief: The Dark Project Remastered**: [Steam app 4200960](https://steamdb.info/app/4200960/).
- [ ] **tModLoader**: [Steam app 1281930](https://steamdb.info/app/1281930/).
- [ ] **Touhou Koumakyou: New Classic - The Embodiment of Scarlet Devil**: [Steam app 4659620](https://steamdb.info/app/4659620/).
- [ ] **ULTRAKILL**: [Steam app 1229490](https://steamdb.info/app/1229490/).
- [ ] **Umamusume: Pretty Derby**: [Steam app 3224770](https://steamdb.info/app/3224770/).
- [ ] **Warhammer: End Times - Vermintide**: [Steam app 235540](https://steamdb.info/app/235540/).
- [ ] **White Knuckle**: [Steam app 3195790](https://steamdb.info/app/3195790/).
- [ ] **World of Goo**: [Steam app 22000](https://steamdb.info/app/22000/).
- [ ] **You Are Empty: Absolute Edition**: [Steam app 4760480](https://steamdb.info/app/4760480/).
- [ ] **Zortch**: [Steam app 2443360](https://steamdb.info/app/2443360/).
- [ ] **Eastern Front: The Unknown War (Ubersoldier)**: [Steam app 2905090](https://steamdb.info/app/2905090/).
- [ ] **Patriot: DemocratiZation**: [Steam app 275270](https://steamdb.info/app/275270/).
- [ ] **Touhou Kanjuden ~ Legacy of Lunatic Kingdom**: [Steam app 937580](https://steamdb.info/app/937580/).

### Not packages

- Paid or licensed, cannot be redistributed or downloaded without a licence: IDA Professional 9.3 (see IDA Free above), IncrediBuild and Incredibuild Manager, Visual Studio .NET 2003, Visual Studio 2010 Ultimate and its parts (ADO.NET Entity Framework Tools, IntelliTrace Collection, Visual C++ 2010 Designtime, Macro Tools, Help Viewer 1.0, Prerequisites, Tools for SQL Server Compact, Database Publishing Wizard 1.4), Microsoft System CLR Types for SQL Server vNext CTP1.6 (an old preview).
- Visual Studio Community 2017 and 2022, the Visual Studio Installer and `vs_CoreEditorFonts`: free, but the installer manages itself and its workloads; `VS-Build-Tools-CPP` above covers the build tools.
- Game copies without an official source: Half-Life 2 2002 Edition (a fan rebuild of the 2003 leak), Pariah, The Operative: No One Lives Forever (GOTY, Russian), Tony Hawk's Underground 2 (retail discs or repacks; none is sold any more).
- Installed by other programs: Epic Online Services (by Epic Games Launcher and games), Ubisoft Anti-Cheat (by Ubisoft games), Rockstar Games SDK (Social Club, by the launcher and games), Mozilla Maintenance Service (by Firefox), NVIDIA FrameView SDK and the NVIDIA HD audio driver (by the NVIDIA driver), Python Launcher (with Python), Windows SDK AddOn (with the Windows SDK), Microsoft Teams Meeting Add-in (by Teams), OneDrive Photos and OneDrive Sync (by OneDrive), the *Photos* OneDrive entry, Zenless Zone Zero (by HoYoPlay).
- Part of Windows, or Microsoft Store only: the OS entry, Microsoft Update Health Tools, update KB5001716, the local Application Compatibility Fix Database, Copilot, Clipchamp, Skype (discontinued), Mail and Calendar (discontinued), Paint 3D (discontinued), 3D Viewer, Mixed Reality Portal, Microsoft Family, Quick Assist, Widgets (WebExperience, WidgetsPlatformRuntime), Phone Link and Cross Device, Office Hub, Outlook (new), Solitaire, Sticky Notes, People, To Do, Maps, Alarms, Calculator, Camera, Feedback Hub, Notepad, Sound Recorder, Microsoft Store and Store Purchase App, Start Experiences, Photos, Paint, Snipping Tool, Windows Security UI, Get Help, Bing News, Search and Weather, Xbox apps and overlays, Gaming App and Edge Game Assist, Media Player and Movies & TV, handwriting and the Russian language pack, Application Compatibility Enhancements, the AV1, AVC encoder, HEIF, MPEG-2, Raw, VP9, Web Media and WebP extensions, the NVIDIA Control Panel (Store-only with DCH drivers) and LG Monitor App.
- Not a program: the *You Are Empty* soundtrack (Steam app 5080090).

## Android drivers

More drivers for [`Android-Drivers-All`](docs/packages/android-drivers-all.md), asked for on 5 Dec 2026 and put off because no official, signed source was found yet:

- [ ] **Unisoc (Spreadtrum) download driver** (SPRD/SCI USB, for ResearchDownload and Unisoc flashing): not in the Microsoft Update Catalog; only copies on firmware sites. To find: an official Unisoc or phone-vendor download.
- [ ] **Sony Xperia ADB and fastboot drivers**: the catalog has them per model (`Sony sa0115 ADB Interface Driver` and others); Sony's developer site had a fastboot driver zip. To decide: which ones, or a merged list of catalog cabs.
- [ ] **Huawei** (HiSuite's USB drivers) and **Oppo/Realme/OnePlus**: no catalog entries found; HiSuite bundles them. To check: standalone driver downloads from the vendors.
- [ ] **Xiaomi `android_winusb.inf`**: installed by MiFlash and Mi Unlock; a standalone package only if a device needs it without those tools.

## Upstream fixes

- [ ] **BCU icons for Scoop apps**: Bulk Crap Uninstaller takes a Scoop app's icon only from shortcut targets that are `.ico` or `.exe` (`source/UninstallTools/Factory/ScoopFactory.cs`), so the 66 packages here whose shortcut opens a `.cmd` micro-launcher get the console icon, and the fourth shortcut field (icon) is ignored. Suggest a small PR to [Klocman/Bulk-Crap-Uninstaller](https://github.com/Klocman/Bulk-Crap-Uninstaller): also try `x[3]` of each shortcut before its target. Show the diff and text before opening it. Put off on 4 Dec 2026.

## Redistributables

- [ ] **`NetFx-1.1`**: .NET Framework 1.1 (1.1.4322), the last runtime the user removed from Chocolatey (`dotnet1.1`) without a package. Researched on 5 Dec 2026, see [docs/research/netfx-1.1.md](docs/research/netfx-1.1.md): Microsoft no longer serves the files (only archive.org copies, signed by Microsoft) and does not support 1.1 on Windows 8 and later. The user decided not to make the package for now.

## Icons for UniGetUI

- [ ] **`Tweego`**: no logo upstream, so an own SVG (see [Icons and screenshots](docs/icons.md)). Put off on 4 Dec 2026.
- [ ] **`OpenAL-Soft`**: no logo upstream, so an own SVG. Put off on 4 Dec 2026.
- [ ] **`OpenAL`**: check whether `oalinst.exe` has a usable icon to extract; otherwise an own SVG. Put off on 4 Dec 2026.
- [ ] **`Microsoft-Teams`**, **`Microsoft-Teams-Provisioned`**: the Teams logo is a Microsoft trademark, so probably the original from the MSIX (`Images/TeamsForWorkNewAppList.targetsize-96_altform-unplated.png`, scaled to 192x192) rather than an own SVG; settle first, and check whether UniGetUI already has an icon for Teams. Put off on 4 Dec 2026.
