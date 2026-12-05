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

## Android drivers

More drivers for [`Android-Drivers-All`](docs/packages/android-drivers-all.md), asked for on 5 Dec 2026 and put off because no official, signed source was found yet:

- [ ] **Unisoc (Spreadtrum) download driver** (SPRD/SCI USB, for ResearchDownload and Unisoc flashing): not in the Microsoft Update Catalog; only copies on firmware sites. To find: an official Unisoc or phone-vendor download.
- [ ] **Sony Xperia ADB and fastboot drivers**: the catalog has them per model (`Sony sa0115 ADB Interface Driver` and others); Sony's developer site had a fastboot driver zip. To decide: which ones, or a merged list of catalog cabs.
- [ ] **Huawei** (HiSuite's USB drivers) and **Oppo/Realme/OnePlus**: no catalog entries found; HiSuite bundles them. To check: standalone driver downloads from the vendors.
- [ ] **Xiaomi `android_winusb.inf`**: installed by MiFlash and Mi Unlock; a standalone package only if a device needs it without those tools.

## USB-serial drivers

Found while adding [`Enjoy-Block`](docs/packages/enjoy-block.md), whose archive carries old copies of both; put off on 5 Dec 2026. Official sources only, not the copies from that archive:

- [ ] **CH340/CH341** (WCH `CH341SER`, USB-serial chip of most cheap Arduino clones, Otto and ESP boards): [wch-ic.com](https://www.wch-ic.com/downloads/CH341SER_EXE.html). To check: the stable download link and a version to read for `checkver`, whether the `.inf` from the setup can be installed with `pnputil` (global, `-g`) instead of running `SETUP.EXE`, the signature, uninstall (`pnputil /delete-driver`), whether Windows Update installs it anyway.
- [ ] **CP210x** (Silicon Labs VCP driver, ESP32 DevKits and NodeMCU): [silabs.com](https://www.silabs.com/developer-tools/usb-to-uart-bridge-vcp-drivers). To check: the same, for the *Universal Windows Driver* zip (x64, x86, ARM64; `pnputil` or `CP210xVCPInstaller_x64.exe`), its license (`SLAB_License_Agreement_VCP_Windows.txt`), and a name for both (`CH341SER`, `CP210x-VCP`?).

## Upstream fixes

- [ ] **BCU icons for Scoop apps**: Bulk Crap Uninstaller takes a Scoop app's icon only from shortcut targets that are `.ico` or `.exe` (`source/UninstallTools/Factory/ScoopFactory.cs`), so the 66 packages here whose shortcut opens a `.cmd` micro-launcher get the console icon, and the fourth shortcut field (icon) is ignored. Suggest a small PR to [Klocman/Bulk-Crap-Uninstaller](https://github.com/Klocman/Bulk-Crap-Uninstaller): also try `x[3]` of each shortcut before its target. Show the diff and text before opening it. Put off on 4 Dec 2026.

## Redistributables

- [ ] **`NetFx-1.1`**: .NET Framework 1.1 (1.1.4322), the last runtime the user removed from Chocolatey (`dotnet1.1`) without a package. Researched on 5 Dec 2026, see [docs/research/netfx-1.1.md](docs/research/netfx-1.1.md): Microsoft no longer serves the files (only archive.org copies, signed by Microsoft) and does not support 1.1 on Windows 8 and later. The user decided not to make the package for now.

## Icons for UniGetUI

- [ ] **`Tweego`**: no logo upstream, so an own SVG (see [Icons and screenshots](docs/icons.md)). Put off on 4 Dec 2026.
- [ ] **`OpenAL-Soft`**: no logo upstream, so an own SVG. Put off on 4 Dec 2026.
- [ ] **`OpenAL`**: check whether `oalinst.exe` has a usable icon to extract; otherwise an own SVG. Put off on 4 Dec 2026.
- [ ] **`Microsoft-Teams`**, **`Microsoft-Teams-Provisioned`**: the Teams logo is a Microsoft trademark, so probably the original from the MSIX (`Images/TeamsForWorkNewAppList.targetsize-96_altform-unplated.png`, scaled to 192x192) rather than an own SVG; settle first, and check whether UniGetUI already has an icon for Teams. Put off on 4 Dec 2026.
