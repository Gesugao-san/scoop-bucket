# TODO

Packages planned for the bucket, not added yet, by category as in the [README](README.md#packages). When one is added, or dropped or replaced, move it to [`DONE.md`](DONE.md); what will not become a package, with the reason, is in [`NOT-PLANNED.md`](NOT-PLANNED.md) (an added package's page in [`docs/packages/`](docs/packages/README.md) and the README take over). For each: upstream, licence, portable vs installer, self-updater, where settings live (`persist`), and which are already in Main/Extras.

## Games

### Steam games

Steam-launcher packages like [`PlanetSide-2`](docs/packages/planetside-2.md) and [`Spacewar`](docs/packages/spacewar.md): Steam installs and updates the game, the package gives a Scoop Apps shortcut. For each: SteamDB and PCGamingWiki (launch options, where settings and saves live), whether it is free, and whether a package is worth it. Where a game is also sold elsewhere, the entry says so (checked on 6 Dec 2026 in GOG's catalog and on itch.io): a GOG copy could become a package built from the installer the user downloads from their GOG account (GOG offline installers need a sign-in), like `STM32CubeIDE`; a free itch.io build could be downloaded directly.

- [ ] **Alien Swarm**: [Steam app 630](https://steamdb.info/app/630/).
- [ ] **Alien Swarm: Reactive Drop**: [Steam app 563560](https://steamdb.info/app/563560/).
- [ ] **Braid, Anniversary Edition**: [Steam app 499180](https://steamdb.info/app/499180/).
- [ ] **Counter-Strike: Source**: [Steam app 240](https://steamdb.info/app/240/).
- [ ] **DARK SOULS: REMASTERED**: [Steam app 570940](https://steamdb.info/app/570940/).
- [ ] **Darwinia**: [Steam app 1500](https://steamdb.info/app/1500/); also GOG: *Darwinia - 10000th Anniversary Edition*.
- [ ] **Deep Rock Galactic**: [Steam app 548430](https://steamdb.info/app/548430/).
- [ ] **DOOM 3**: [Steam app 9050](https://steamdb.info/app/9050/); also GOG: *DOOM 3*; open-source engine [dhewm3](https://github.com/dhewm/dhewm3) (needs the game's data).
- [ ] **F.E.A.R.**: [Steam app 21090](https://steamdb.info/app/21090/).
- [ ] **F.E.A.R. 2: Project Origin**: [Steam app 16450](https://steamdb.info/app/16450/).
- [ ] **Grand Theft Auto: Vice City**: [Steam app 12110](https://steamdb.info/app/12110/).
- [ ] **Hidden & Dangerous 2: Courage Under Fire**: [Steam app 703320](https://steamdb.info/app/703320/); also GOG.
- [ ] **Higurashi When They Cry Hou - Ch.1 Onikakushi**: [Steam app 310360](https://steamdb.info/app/310360/); also GOG; DRM-free from the publisher MangaGamer (not checked).
- [ ] **INFRA**: [Steam app 251110](https://steamdb.info/app/251110/).
- [ ] **Painkiller: Black Edition**: [Steam app 39530](https://steamdb.info/app/39530/); also GOG: *Painkiller Black Edition*.
- [ ] **Penumbra: Overture**: [Steam app 22180](https://steamdb.info/app/22180/); also GOG: *The Penumbra Collection*; Frictional published the HPL1 engine's source (needs the game's data).
- [ ] **Super Meat Boy**: [Steam app 40800](https://steamdb.info/app/40800/).
- [ ] **Team Fortress 2**: [Steam app 440](https://steamdb.info/app/440/).
- [ ] **Terraria**: [Steam app 105600](https://steamdb.info/app/105600/); also GOG.
- [ ] **Thief: The Dark Project Remastered**: [Steam app 4200960](https://steamdb.info/app/4200960/); also GOG.
- [ ] **tModLoader**: [Steam app 1281930](https://steamdb.info/app/1281930/); also standalone builds on GitHub ([tModLoader/tModLoader](https://github.com/tModLoader/tModLoader)); needs Terraria.
- [ ] **Touhou Koumakyou: New Classic - The Embodiment of Scarlet Devil**: [Steam app 4659620](https://steamdb.info/app/4659620/).
- [ ] **ULTRAKILL**: [Steam app 1229490](https://steamdb.info/app/1229490/); also GOG; the free *ULTRAKILL Prelude* on itch.io (hakita).
- [ ] **World of Goo**: [Steam app 22000](https://steamdb.info/app/22000/).
- [ ] **Touhou Kanjuden ~ Legacy of Lunatic Kingdom**: [Steam app 937580](https://steamdb.info/app/937580/).

### Other games

- [ ] **The-Powder-Toy** and **OpenTTD**: both are open source with standalone builds ([powdertoy.co.uk](https://powdertoy.co.uk/), GPL-3.0; [openttd.org](https://www.openttd.org/), GPL-2.0): standalone packages, or Steam-launcher packages like [`PlanetSide-2`](docs/packages/planetside-2.md)?
- [ ] **RPG Maker**: Proprietary and paid (Gotcha Gotcha Games / Kadokawa). To check: whether the official free trial of RPG Maker MZ (rpgmakerweb.com) can be packaged, the old free RTP packages (RPG Maker 2000/2003/XP/VX/VX Ace RTP, needed to play games made with them: likely the best fit), and the Steam versions as launcher packages.
- [ ] **INCorporated TechDemo (2005-10-04)**: Galahan Games' free tech demo. To check: an official or archived download, licence, whether it still runs.
- [ ] **Chaser**: *Chaser World Studio 2000* is the level editor that comes with Chaser on Steam (in its `steamapps\common\Chaser` folder). To check: Chaser's Steam app id; then a Steam-launcher package for the game, with the editor's shortcut.
- [ ] **Sinking-Simulator**: 2D soft-body physics sandbox about sinking and breaking ships (Wicpar, publisher Pac0master; Steam app 1164850, on Steam since 23 Oct 2019, free there until July 2022, now $0.99, plus Support Pack 1 DLC; Windows, macOS, Linux; English only; Steam Workshop; last Steam build July 2024; needs OpenGL 3.2, 64-bit Windows 7+). Outside Steam it was on Game Jolt and IndieDB/ModDB, where the developers posted free Windows builds they say match Steam (*Sinking Simulator 4.2*, Graphics & GUI update; *Alpha 4.1*; moddb.com/games/sinking-simulator/downloads). Checked 7 Dec 2026: no PCGamingWiki page; ModDB refused the request from here. To check: whether 4.2 is still the newest free build or Steam moved on, the license for downloading it (the paid Steam version next to a free official build), a direct URL (ModDB serves files through a mirror page; Game Jolt needs its API), where saves and ships are kept, Workshop ships outside Steam, the older first game (Greenlight era).

### Launchers and tools

- [ ] **Epic Games Launcher**: (proprietary) MSI, machine-wide, updates itself. To check: package that runs the MSI with `uninstaller`, or only a detection/shortcut package.
- [ ] **Legendary**: open-source CLI client for the Epic Games Store ([legendary-gl/legendary](https://github.com/legendary-gl/legendary), GPL-3.0), alternative to Epic Games Launcher. To check: Windows exe in releases, config folder `%USERPROFILE%\.config\legendary` for `persist`, whether the project is still maintained (Heroic ships its own build); Extras has `legendary`?
- [ ] **Heroic-Games-Launcher**: GUI for Epic, GOG and Amazon games ([Heroic-Games-Launcher/HeroicGamesLauncher](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher), GPL-3.0); bundles Legendary, gogdl, Nile and comet. To check: portable build in releases, settings folder for `persist`, its updater; Extras has `heroic-games-launcher`?
- [ ] **Rare**: PyQt GUI for Legendary ([RareDevs/Rare](https://github.com/RareDevs/Rare), GPL-3.0). To check: Windows build (installer or portable), whether it uses `gesu/Legendary` or bundles its own.
- [ ] **Nile**: CLI client for Amazon Games / Prime Gaming ([imLinguin/nile](https://github.com/imLinguin/nile), GPL-3.0), used by Heroic. To check: Windows binary in releases.
- [ ] **gogdl**: Heroic's CLI downloader for GOG ([Heroic-Games-Launcher/heroic-gogdl](https://github.com/Heroic-Games-Launcher/heroic-gogdl), GPL-3.0). To check: standalone Windows binary, whether it is usable outside Heroic.
- [ ] **lgogdownloader**: CLI downloader for GOG ([Sude-/lgogdownloader](https://github.com/Sude-/lgogdownloader), WTFPL). To check: Windows builds exist at all (mostly Linux).
- [ ] **comet**: GOG Galaxy emulation (achievements, overlay data) for Heroic ([imLinguin/comet](https://github.com/imLinguin/comet), GPL-3.0). To check: Windows binary, whether it makes sense outside Heroic.
- [ ] **Playnite**: library manager for all stores ([JosefNemec/Playnite](https://github.com/JosefNemec/Playnite), MIT), with plugins for Epic, Steam, GOG, EA and others. To check: portable zip, `persist` for library and extensions, its updater; Extras has `playnite`.
- [ ] **SteamCMD**: Valve's official console Steam client (proprietary, free), downloads games and dedicated servers. To check: `steamcmd.zip` from Valve's CDN, it updates itself on first run (persist the whole folder?); Main/Extras has `steamcmd`?
- [ ] **DepotDownloader**: CLI for downloading Steam depots and manifests, including old game versions ([SteamRE/DepotDownloader](https://github.com/SteamRE/DepotDownloader), GPL-2.0). To check: self-contained build vs one needing .NET (`gesu/DotNet-*`); Extras has `depotdownloader`?
- [ ] **steamctl**: Python CLI for Steam (depots, Workshop, Steam Guard codes) ([ValvePython/steamctl](https://github.com/ValvePython/steamctl), MIT). To check: pip-only (no exe)? then via Python, or skip.
- [ ] **EA-App**: EA's launcher (proprietary), successor of Origin (Origin is discontinued). To check: as Epic Games Launcher.
- [ ] **Maxima**: open-source EA launcher, CLI and GUI, alternative to EA App ([ArmchairDevelopers/Maxima](https://github.com/ArmchairDevelopers/Maxima), GPL-3.0). To check: whether it is still alive and has Windows builds.
- [ ] **Lutris**, **GameHub**, **Bottles**, **Junk Store**: Linux-only alternatives (Lutris, Bottles and GameHub run Windows stores through Wine; Junk Store is a Decky plugin for Steam Deck). Most likely `NOT-PLANNED.md` (no Windows builds); confirm and move them there.
- [ ] **Rockstar Games Launcher**: (proprietary) installer from rockstargames.com, updates itself. To check: as Epic Games Launcher.
- [ ] **Ubisoft Connect**: (proprietary) launcher, updates itself. To check: as Epic Games Launcher.
- [ ] **HoYoPlay**: HoYoverse's game launcher (proprietary), 1.18.0. To check: the official installer, whether it can live in Scoop (it installs games into its own folder and updates itself).
- [ ] **Creepify Launcher**: launcher by CREEPIFY, 0.96.12. To check: what it is (game launcher?), official site and download, license; VirusTotal first.
- [ ] **Steam-ROM-Manager**: [SteamGridDB/steam-rom-manager](https://github.com/SteamGridDB/steam-rom-manager) (GPL-3.0), 2.6.3; portable build in releases.
- [ ] **EasyAntiCheat_EOS**: Epic's anti-cheat service for games on Epic Online Services (proprietary). To check: where a standalone installer comes from (games normally ship and install it themselves), whether it can be installed and updated outside a game, global install (`-g`, it is a service).
- [ ] **`EVE-Console`**: portable build of [kernoeve/EveConsole](https://github.com/kernoeve/EveConsole) for EVE Online. Wanted despite security issues found while researching it: re-check them, and state them on the package page and in `notes`.
- [ ] **Elite-Dangerous-Launcher**: Frontier's standalone launcher for Elite Dangerous (Frontier Developments, proprietary; Steam app 359320). Official installer `https://hosting.zaonce.net/elite/Client-Installer.exe` (no version in the URL: checkver from its version resource), 1.7.7038.1 as of 7 Dec 2026, 174 MB, Inno Setup 5.5.7 (innounp), signed by Frontier Developments Plc. Installs to `%ProgramFiles(x86)%\Frontier\EDLaunch`. Contents: `EDLaunch.exe` (.NET Framework 4, WPF: `depends` NetFx-4) and its DLLs, plus bundled redistributables (VC++ 2005, 2010, 2012, 2015, 2019 and DirectX June 2010, three quarters of the size): skip them and `depends` on VCRedist-8, -10, -11, -14 and DirectX-June2010. `SteamIF.dll` and `EosIF.dll` are Frontier's .NET wrappers for Steam and Epic accounts (`EosSDK.dll` is the C# binding); they load `steam_api64.dll` (with `steam_appid.txt`) and `EOSSDK-Win64-Shipping.dll`, which the installer does not ship (the Steam and Epic copies of the game bring them), so the standalone launcher logs in with a Frontier account only. To check: the launcher downloads the game into `Products` next to itself (persist, tens of GB), its self-update vs `scoop update`, settings in `%LOCALAPPDATA%\Frontier_Developments`, conflict check for a standalone install, SteamDB and PCGamingWiki. Related: [rfvgyhn/min-ed-launcher](https://github.com/rfvgyhn/min-ed-launcher) (faster, headless launcher that sits next to `EDLaunch.exe`).
- [ ] **MyGames-GameCenter**: MY.GAMES Game Center (formerly My.com GameCenter), the launcher and store for MY.GAMES titles (Armored Warfare, Allods, Warface and others; proprietary, MY.GAMES B.V.). Research on 7 Dec 2026: official web loader `https://static.gc.my.games/MyGamesLoader.exe` (a stub that downloads the launcher itself, so no fixed version; not reachable from here yet); WinGet has `MyGames.GameCenter` 4.1763.67752, whose manifest should hold a direct installer URL and hash (to read). Installs per user to `%LOCALAPPDATA%\GameCenter` (uninstall string `GameCenter.exe` there). A 2021 copy (4.0.1646, the one Armored Warfare's Steam version, app 443110, ran through) shows the layout: `GameCenter.exe`, `MyComGames.exe`, `hg64.exe` signed by LLC Mail.Ru; an embedded CEF browser (`Chrome\<version>`), FFmpeg (`AV\<version>`), game downloads over BitTorrent into `Distrib`, settings in `GameCenter.ini` and `config*.xml`, logs and a browser cache next to the exe. To check: a full installer with a version (WinGet manifest), its type (Inno Setup?), whether it can run portable from Scoop's folder or insists on `%LOCALAPPDATA%\GameCenter`; persist for `GameCenter.ini`, `config*.xml`, `Distrib` and the games folder; its self-update vs `scoop update` (likely `autoupdate` only from the WinGet-listed URL); conflict check for an existing install; Steam games that launch through it (Armored Warfare: SteamDB and PCGamingWiki).

## Apple tools

- [ ] **iTunes**: (Apple, proprietary) 12.13.12.3. The bucket already unpacks `iTunes64Setup.exe` for `Apple-Mobile-Device-Support`; a full iTunes package from the same file: MSIs inside, global install.

## Android tools

- [ ] **QFIL**: Qualcomm Flash Image Loader (part of QPST, proprietary). Decided: built from a QFIL file the user supplies, with its signature checked. Waiting for that file. FLOSS alternatives already in the bucket: [`QDL`](docs/packages/qdl.md), [`EDLClient`](docs/packages/edlclient.md).
- [ ] **LibUsbDotNet**: .NET wrapper for libusb ([LibUsbDotNet/LibUsbDotNet](https://github.com/LibUsbDotNet/LibUsbDotNet)). Next to [`libusb`](docs/packages/libusb.md) (already in the bucket). To decide: whether a package makes sense at all, since it is a library for developers (NuGet), not a program.

## Communication

- [ ] **Telegram**: Telegram Desktop (GPL-3.0). To check: portable zip with `tdata` in persist, its own updater (turn off), conflicts with the installed copy.
- [ ] **Discord**: chat client (proprietary). Squirrel per-user installer that updates itself. To check: whether a Scoop package can work at all (Update.exe, the `app-<version>` folders), or a portable layout; Extras has `discord`?
- [ ] **Zoom**: Zoom Workplace client ([zoom.us/download](https://zoom.us/download), proprietary). To check: per-user exe vs MSI, whether it can be unpacked instead of run, where settings live, its own updater.
- [ ] **Webex**: Cisco Webex App ([webex.com/downloads](https://www.webex.com/downloads.html), proprietary). To check: MSI only?, per-user vs per-machine, its own updater.
- [ ] **Jitsi Meet**: Jitsi Meet Electron ([jitsi/jitsi-meet-electron](https://github.com/jitsi/jitsi-meet-electron), Apache-2.0), open-source video meetings. To check: portable build in releases, settings folder for `persist`, auto-updater.
- [ ] **Mumble**: voice chat ([mumble-voip/mumble](https://github.com/mumble-voip/mumble), BSD-3-Clause), 1.5.857. To check: MSI/Burn installer, a portable layout, settings in `%APPDATA%\Mumble`; Extras has `mumble`.
- [ ] **MicroSIP**: SIP softphone ([microsip.org](https://www.microsip.org/), GPL-2.0), 3.22.12. Official portable zip; `microsip.ini` for `persist`; Extras has `microsip`.
- [ ] **Thunderbird**: mail client (MPL-2.0). To check: portable profile (`-profile` into persist) vs the regular profile in %APPDATA%, its updater (policy `DisableAppUpdate`), language packs.
- [ ] **KDE Connect**: phone integration (GPL-2.0+, KDE). To check: Windows builds from KDE's binary factory or the Microsoft Store, installer vs portable.

## Network

- [ ] **AmneziaVPN**: VPN client for AmneziaWG and XRay ([amnezia-vpn/amnezia-client](https://github.com/amnezia-vpn/amnezia-client), GPL-3.0), 5.0.3.0. To check: Qt installer framework (`maintenancetool.exe`), its service and TAP/Wintun driver (global only), whether a portable layout works.
- [ ] **Happ**: proxy client ("Happ - Proxy Utility", FlyFrogLLC), 4.8.3. To check: official site and source, license, what core it uses (Xray?), Inno Setup to unpack, service/TUN driver; VirusTotal.
- [ ] **OONI-Probe**: OONI Probe Desktop ([ooni/probe-desktop](https://github.com/ooni/probe-desktop), BSD-3-Clause), 3.10.0; Electron with its own updater. Also the CLI (`ooniprobe`)?
- [ ] **DNS-Jumper**: [sordum.org/dns-jumper](https://www.sordum.org/dns-jumper/) (freeware); Extras has `dns-jumper`; portable, settings in its ini.
- [ ] **qBittorrent**: [qbittorrent/qBittorrent](https://github.com/qbittorrent/qBittorrent) (GPL-2.0-or-later). Portable mode with a `profile` folder next to the exe; the [rulesets](https://github.com/Gesugao-san/rulesets) have lists for qBittorrent (Enhanced): also an Enhanced Edition package?
- [ ] **copyparty**: portable file server (HTTP/WebDAV/FTP/TFTP/SMB, uploads, media thumbnails) ([9001/copyparty](https://github.com/9001/copyparty), MIT). Found: v1.20.29; release assets `copyparty.exe` (Windows 8+, SHA-256 `8f8b1d1b5a7a85d7b0621749e0acd9bce1578ae92c6e595bf8d17f95ae522d8b`), `copyparty32.exe` (Windows 7+, old Python 3.7.9: upstream says never expose it to the internet) and `copyparty-sfx.py` (upstream's recommendation, runs on the system Python; `2adc153759cd50f83e0a5ffb4d027122271aa2a52bc0e930a339821fd1cd17d2`). Not in Main or Extras. To decide: exe or sfx with `depends` on [`Python-3`](docs/packages/python-3.md) (or both), config file (`-c copyparty.conf`) in persist, ffmpeg suggestion ([`FFmpeg-yt-dlp`](docs/packages/ffmpeg-yt-dlp.md)) for thumbnails, firewall note, a micro-launcher shortcut.
- [ ] **AnyDesk**: remote desktop (proprietary). To decide: portable only or also the service for unattended access, like `RustDesk` and `RustDesk-Service`.

### Browsers

- [ ] **Supermium**: Chromium fork that still runs on Windows XP, Vista, 7 and 8.x ([win32ss/supermium](https://github.com/win32ss/supermium); licence and Manifest V2 support to check, from memory); on Windows 7 it can also run Ruffle's browser extension, since the desktop `Ruffle` needs Windows 10. Scoop itself needs Windows 7 SP1 with PowerShell 5.1, so on XP and Vista the package is a recipe only (as `Paint.NET-3`). To check: release assets (portable zip vs installer, x64/x86/arm64), the profile folder for `persist` (`--user-data-dir`, as `Cromite`), its updater, which builds still run on which Windows, and whether WebGL works there (open [get.webgl.org](https://get.webgl.org/): a spinning cube means yes; old GPUs on Windows 7 and Vista may need a software renderer such as Mesa3D or SwiftShader).
- [ ] **Firefox**: browser ([mozilla.org](https://www.mozilla.org/firefox/), MPL-2.0), 161.0 ru. To check: the official setup unpacked with 7-Zip into a portable layout with the profile in `persist` (as `LibreWolf`), language packs, the Maintenance Service left out; Extras has `firefox`.
- [ ] **Google Chrome**: browser (proprietary). To check: whether a Scoop package makes sense next to Google's own updater (like the Edge plan above); enterprise MSI vs the standalone installer.

## Documents

- [ ] **PSPad**: text editor (freeware). To check: portable zip, settings in `PSPad.ini`.

## Media

- [ ] **Audacity**: audio editor ([audacity/audacity](https://github.com/audacity/audacity), GPL-3.0), 3.6.1. To check: the portable zip in releases, settings in a `Portable Settings` folder for `persist`.
- [ ] **MPC-HC**: video player ([clsid2/mpc-hc](https://github.com/clsid2/mpc-hc), GPL-3.0), 2.8.5. Portable zip in releases (`mpc-hc64.ini` for `persist`); Extras has `mpc-hc-fork`.
- [ ] **XnView**: image viewer and converter for 500+ formats ([xnview.com](https://www.xnview.com/), freeware for private and educational use): XnView MP (current, cross-platform) and XnView Classic (old, Windows-only). To check: portable zips of both, settings next to the exe (`xnview.ini` / `Settings` folder) for `persist`, licence wording for packaging; Extras has `xnviewmp`.
- [ ] **Pixelorama**: pixel-art editor and animator ([Orama-Interactive/Pixelorama](https://github.com/Orama-Interactive/Pixelorama), MIT, Godot). To check: the Windows zip in releases, portable mode (a `pixelorama_data` folder or `.portable` file?) for `persist`; Extras has `pixelorama`.
- [ ] **WebMConverter** ("WebM for Retards"): GUI around FFmpeg for making WebM clips for imageboards, by Nixx. To check: the upstream repository and licence, last release (abandoned?), whether it ships its own FFmpeg or can use [`FFmpeg-yt-dlp`](docs/packages/ffmpeg-yt-dlp.md), settings location.
- [ ] **VLC**: media player (GPL-2.0). To check: the 7z/zip build, `vlcrc` portable mode, 3.0 vs 4.0 nightly.
- [ ] **OBS Studio**: recording and streaming ([obsproject/obs-studio](https://github.com/obsproject/obs-studio), GPL-2.0), 32.0.4. Portable zip in releases, portable mode by a `portable_mode` file with settings in `config` for `persist`; virtual camera needs a global registration; Extras has `obs-studio`.
- [ ] **Mixcraft**: Acoustica's DAW (proprietary, paid, serial number). Researched on 5 Dec 2026: current is Mixcraft 10.6 (Recording Studio and Pro Studio); the download page offers a fully working two-week trial ([acoustica.com/mixcraft/download](https://acoustica.com/mixcraft/download)) that installs next to an older Mixcraft instead of over it. Needs 64-bit Windows 7 SP1 or later, so it does not run on Vista; Mixcraft 9 is no longer offered. To decide: whether a package for a paid trial makes sense (a `Mixcraft` package that installs the trial, the licence entered in the app); to check once `acoustica.com` is reachable: the installer type, whether it unpacks, where the serial and settings live, its own updater.
- [ ] **Macromedia Flash 8**: researched on 5 Dec 2026. Proprietary and paid; Adobe no longer offers it for download, and Adobe's community experts say only licence holders may download it, so sites that offer it for free are not an option. Possible: a package built from an installer the user supplies with its hash checked, as decided for QFIL (Windows 2000/XP officially, runs on later Windows). For playing SWF files, [`Ruffle`](docs/packages/ruffle.md) is in the bucket (5 Dec 2026). Adobe Animate, Flash's successor, was discontinued on 1 March 2026.
- [ ] **Blender**: 3D suite ([blender.org](https://www.blender.org/download/), GPL-2.0-or-later) (also on Steam, app 365670). To check: the official portable zip, `portable` config folder for `persist`, LTS vs. latest as two packages. Older lines are still in use next to the current one (2.79b, the last with the old UI and Blender Internal; 3.6 LTS; 4.x): versioned packages such as `Blender-2.79`, `Blender-3.6-LTS`, installable side by side, each with its own `portable` config?
- [ ] **CrazyBump**: normal/displacement map generator (proprietary freeware, old free version). To check: an official download of the last free version, license.
- [ ] **Soundpad**: soundboard that plays sounds into the microphone for voice chats (Leppsoft, proprietary, paid; Steam app 629520 and a direct-sale version from leppsoft.com, with a free demo). To check: whether the direct version has a downloadable installer (and its type), the demo's limits, the virtual audio driver it installs (global install, driver handling), settings and sound lists location, SteamDB and PCGamingWiki.

## Desktop tools

- [ ] **AutoHotkey**: scripting for hotkeys and automation (GPL-2.0). To check: v2 and v1 (legacy scripts) as two packages?
- [ ] **Open-Shell**: classic Start menu ([Open-Shell/Open-Shell-Menu](https://github.com/Open-Shell/Open-Shell-Menu), MIT), 4.4.198. To check: the setup's MSIs, Explorer shell extension registration (global, restart Explorer), uninstall cleanly; Nonportable has one?
- [ ] **OneDrive**: (Microsoft, proprietary) per-user `OneDriveSetup.exe`. To check: whether a package that runs Microsoft's installer makes sense (it is preinstalled on Windows 11 and updates itself), or only a removal/restore helper.
- [ ] **Power Automate Desktop**: (Microsoft, proprietary); Microsoft also ships an MSI installer. To check: that MSI, machine-wide.
- [ ] **windows_exporter**: Prometheus exporter for Windows metrics: CPU, memory, disks, network, services, IIS and more ([prometheus-community/windows_exporter](https://github.com/prometheus-community/windows_exporter), MIT); scraped on port 9182. Releases ship signed MSIs that set it up as a Windows service. To check: the latest version and architectures (amd64, arm64?), whether the release also has a plain exe for a Scoop-managed service (global install, `sc.exe create` / `New-Service` with the chosen collectors, as other service packages do) rather than running the MSI; config file `config.yaml` in persist; firewall rule for 9182; conflict check for an MSI install (service `windows_exporter`); stop the service in `pre_uninstall` (Test-AppBusy).
- [ ] **Prometheus**: monitoring server and time-series database ([prometheus/prometheus](https://github.com/prometheus/prometheus), Apache-2.0), scrapes windows_exporter and others; web UI on port 9090. Official zips for Windows amd64, arm64 and 386 (`prometheus.exe`, `promtool.exe`), no installer. To check: global install with a Windows service registered by the package (no service wrapper upstream: `New-Service` works for Go binaries? or NSSM/WinSW), `prometheus.yml` and the data folder in persist, firewall rule, LTS line (2.53.x) as `Prometheus-2` next to `Prometheus-3` with alias `Prometheus`.
- [ ] **Alertmanager**: alert routing for Prometheus ([prometheus/alertmanager](https://github.com/prometheus/alertmanager), Apache-2.0), official Windows zips; same service and persist questions as Prometheus. Other official exporters with Windows builds (blackbox_exporter and more on prometheus.io/download): only on request.
- [ ] **Grafana**: dashboards for Prometheus and other sources ([grafana/grafana](https://github.com/grafana/grafana)); web UI on port 3000. Official Windows MSI and standalone zips (amd64, arm64) from dl.grafana.com. To check: the OSS edition (AGPL-3.0) rather than the default Enterprise download (Grafana Labs License); `conf\custom.ini` and `data` in persist (never edit `defaults.ini`); service: upstream recommends NSSM, or the MSI's own service (conflict check for an MSI install); checkver from the GitHub releases or grafana.com's API.

## OS maintenance

- [ ] **OOSU10**: O&O ShutUp10++ ([oo-software.com](https://www.oo-software.com/en/shutup10), freeware), single portable exe; settings exported as `.cfg`.
- [ ] **Reset-Windows-Update-Tool**: [wureset.com](https://wureset.com/) (Manuel Gil). To check: the official download, needs administrator rights.
- [ ] **NET-Version-Detector**: ASoft .NET Version Detector ([asoft.be](https://www.asoft.be/prod_netver.html), freeware).

## Hardware tools

- [ ] **Attack-Shark-Software**: configuration software for Attack Shark mice and keyboards (Guangzhou Junxingcheng Electronic Technology, proprietary), 1.1 (Inno Setup, x86, `%ProgramFiles(x86)%\Attack Shark Software`), publisher site `freewolfgaming.com.cn`. To check: the official download (attackshark.com?) and whether it is one program for every device or one per model, whether the Inno Setup unpacks (`innosetup`), drivers or services it installs, where settings live; VirusTotal, since it is an unsigned vendor tool.
- [ ] **Hard Disk Sentinel**: HDD/SSD health monitor ([hdsentinel.com](https://www.hdsentinel.com/), proprietary). All editions, one package each: Standard, Pro, Pro Portable and Trial. To decide: names (`Hard-Disk-Sentinel`, `-Pro`, `-Pro-Portable`, `-Trial`?), which editions are installers and which are archives, where the licence key and settings live (`persist`), whether they can be installed side by side.
- [ ] **HD-Tune**: HD Tune 2.55 ([hdtune.com](https://www.hdtune.com/), EFD Software, freeware; Pro is paid). Inno Setup; *Hardware tools*.
- [ ] **balenaEtcher**: writes images to USB sticks and SD cards ([balena-io/etcher](https://github.com/balena-io/etcher), Apache-2.0), 2.1.4. To check: the portable build in releases, admin rights for raw disk writes.
- [ ] **Armoury Crate**: ASUS's hardware app (with services). Only on ASUS hardware, installs its own services and drivers. To check: ASUS's installer, uninstall tool, whether a package adds anything.

## Development

- [ ] **Visual Studio Code**: (proprietary build of MIT code). To check: portable mode (`data` folder in persist, extensions and settings move there), its updater; VSCodium as an alternative. VS Code extensions are installed from VS Code itself, not by Scoop.
- [ ] **WinMerge**: diff and merge ([WinMerge/winmerge](https://github.com/WinMerge/winmerge), GPL-2.0), 2.16.56.2. Portable zip in releases; Extras has `winmerge`.
- [ ] **Far Manager**: two-panel console file manager ([FarGroup/FarManager](https://github.com/FarGroup/FarManager), BSD-3-Clause), with plugins. To check: the portable 7z/zip from farmanager.com or GitHub releases (x64, x86, ARM64), the profile (`Far.exe -ro`, `/u`, or `Profile` next to the exe) for `persist`, the plugins folder, a `far` shim; Main has `far`.
- [ ] **GitHub Desktop**: ([desktop/desktop](https://github.com/desktop/desktop), MIT), 3.7.1. Squirrel per-user installer. To check: unpacking the Squirrel `.nupkg` into a portable layout, its self-updater, data in `%APPDATA%\GitHub Desktop`.
- [ ] **CMake**: build system ([Kitware/CMake](https://github.com/Kitware/CMake), BSD-3-Clause), 4.3.1. Official zip in releases; Main has `cmake` (compare in `docs/compared.md`).
- [ ] **LLVM**: compilers and tools ([llvm/llvm-project](https://github.com/llvm/llvm-project), Apache-2.0 with LLVM exception), 23.1.0. To check: the Windows tarball in releases (or the NSIS setup unpacked), size; Main has `llvm`.
- [ ] **Slik Subversion**: command-line SVN client ([sliksvn.com](https://sliksvn.com/download/), Apache-2.0), 1.14.5. MSI: unpack with lessmsi into a portable layout.
- [ ] **Vulkan SDK**: (LunarG, mixed open-source licences), 1.4.350.0. To check: the Qt installer framework installer, `VULKAN_SDK` and PATH variables, size; global.
- [ ] **Lua-Source** (name to decide): Lua 5.5.1 built from lua.org's sources, since LuaBinaries has no Windows build of it yet; [`Lua`](docs/packages/lua.md) (LuaBinaries 5.5.0) is in the bucket. Plan: a workflow in this bucket builds the tarball (SHA-256 from lua.org) with MinGW-w64 for x64/x86/ARM64 and publishes the zip in the bucket's GitHub Releases; the manifest downloads it from there. Same mechanism as the planned Git and 7zip mirror copies.
- [ ] **BusyBox**: [frippery.org/busybox](https://frippery.org/busybox/) (GPL-2.0). Main has `busybox`. Its `sh`, `bash` and other shims collide with `gesu/Git`: decide which applets get shims.
- [ ] **jq**: JSON processor (MIT). Single exe; Main has it.
- [ ] **GLFW 3**: library (zlib). To check: whether a library-only package makes sense (like `libusb`).
- [ ] **Yarn**: Yarn 1 classic ([yarnpkg/yarn](https://github.com/yarnpkg/yarn), BSD-2-Clause), 1.22.22; Main has `yarn`. Yarn 2+ comes through Corepack in [`NodeJS`](docs/packages/nodejs.md). pnpm likewise (standalone exe or Corepack).
- [ ] **Mono**: [mono-project.com](https://www.mono-project.com/) (MIT), 6.12.0.206 MSI; WineHQ took over Mono in 2024: check where current Windows builds come from. MSI vs zip.
- [ ] **dotNetInstaller**: [dblock/dotnetinstaller](https://github.com/dblock/dotnetinstaller) (MIT), 3.2.115, bootstrapper builder; abandoned? check the last release.
- [ ] **Python-3.9**: Python 3.9.13 (end of life since Oct 2025), next to `Python-3`, for old projects. Like `Python-2`: official installer unpacked, `python3.9` only.
- [ ] **Developer redistributables, the whole line** (the README category added on 7 Dec 2026: what building programs needs, next to the runtimes that running them needs). Plan agreed on 7 Dec 2026: one package per major version, `<Name>-<major>` with the plain name as an alias of the newest, as `DotNet-SDK-11`/`DotNet-SDK`. Facts from memory, all to check. The entries above (Windows SDK, VS-Build-Tools-CPP, VS 2019 Build Tools, the 4.5.1/4.5.2 Developer Packs) and the SDK items of the .NET plan below belong to it; they move to this category when packaged.
  - **.NET SDKs**: `DotNet-SDK-8`, `-9`, `-10` next to `-11` (official installers, machine-wide, same script as `DotNet-SDK-11`); out-of-support lines (`-2.1`…`-7`) only on request; `DotNet-SDK-All`?
  - **.NET Framework Developer Packs**: one package per target, `NetFx-DevPack-4.8.1`, `-4.8`, `-4.7.2`, `-4.7.1`, `-4.7`, `-4.6.2` (official `ndp4xx-devpack-enu.exe`, machine-wide), alias `NetFx-DevPack` of the newest, plus the 4.5.1/4.5.2 entry above; targeting packs for 4.0 to 4.6.1 (only inside Visual Studio components? to check).
  - **.NET Framework 1.x and 2.0 SDKs**: `NetFx-SDK-1.0`, `-1.1` (archive.org, Microsoft-signed, the route `VCRedist-7.x` uses; the 1.1 SDK is already a download of `VCRedist-7.1`), `NetFx-SDK-2` (2.0 SDK x86/x64): only on request, they need the old runtimes.
  - **Windows SDK**: `WindowsSDK-10` (newest 10.0.x, `winsdksetup.exe /features … /quiet`), older ones as `WindowsSDK-8.1`, `-7.1` on request; choose features at install time (headers and libraries, debugging tools, signing tools).
  - **Windows Driver Kit**: `WDK-10` (needs the matching Windows SDK and VS); to check whether it is usable without Visual Studio.
  - **MSVC build tools**: the VS-Build-Tools-CPP entry above as `VS-BuildTools-17` (2022), `-16` (2019, the entry above), alias `VS-BuildTools`; workloads chosen at install time; Visual Studio installs and updates itself, so the package only runs the bootstrapper (like the runtimes). Older compilers (VC++ 2010/2008 Express, Windows SDK 7.1 compilers) only on request.
  - **DirectX SDK (June 2010)**: `DirectX-SDK-June2010` next to `DirectX-June2010`; the installer fails while the 2010 VC++ runtime is newer (S1023): uninstall-first trick or unpack only.
  - **XNA Game Studio 4.0** (Refresh), next to `XNA-4`: needs Visual Studio 2010 or the community MXA extension for newer VS; probably NOT-PLANNED.
  - **Windows App SDK** developer side (NuGet, not an installer): NOT-PLANNED candidate; its runtime is the Windows-App-Runtime entry under Redistributables.
  - **Java**: JDKs (Temurin/Microsoft OpenJDK) per major (`JDK-21`, `-25`, alias `JDK`)? Other language toolchains already in *Development* (Python, Node, Rust) stay there.
  - **Common**: global install only for the Microsoft ones; an SDK already installed by Visual Studio is detected and only recorded (as `DotNet-SDK-11` does); nothing removed on uninstall, like the runtimes.
- [ ] **Windows SDK**: (`winsdksetup.exe`). To check: machine-wide only, features to pick (`/features`), size; versioned packages.
- [ ] **VS-Build-Tools-CPP** (name to decide): Visual Studio Build Tools with the C++ workload (MSVC compiler, Windows SDK),. Microsoft's bootstrapper (`vs_BuildTools.exe`) cannot be portable: the package would run it with `--quiet --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended`, global only, and the uninstaller would call the Visual Studio Installer. To check: how to detect an existing install (`vswhere`), how updates work (the installer updates itself and the workload), size (several GB), and whether `main/vs_buildtools` or similar exists. Rustup's msvc toolchain needs it (see [`Rustup`](docs/packages/rustup.md)).
- [ ] **Visual Studio 2019 Build Tools** with the C++ workload. To check: a bootstrapper package like the runtimes (installs, does not uninstall), 2019 vs 2022/2026 Build Tools, which workloads; Rustup and Python's C extensions need them.
- [ ] **.NET Framework 4.5.1 and 4.5.2 Developer Packs**: reference assemblies for building projects that target 4.5.1/4.5.2 (out of support since April 2022); not needed to run programs. Only for building such projects with VS 2019 Build Tools; the NuGet packages `Microsoft.NETFramework.ReferenceAssemblies.net451`/`net452` do the same per project. Probably no package; decide with the user.

### Microcontrollers

For ESP32, Arduino and similar boards (for example ESP32-S3 boards with a touch screen, which list Arduino IDE, ESP-IDF, MicroPython, PlatformIO and Scratch). USB drivers are already in the bucket: `WCH-CH341SER-Driver`, `SiLabs-CP210x-Driver`.

- [ ] **Arduino-IDE-2**: Arduino IDE 2 ([arduino/arduino-ide](https://github.com/arduino/arduino-ide), AGPL-3.0), the current line (Electron/Theia, autocompletion, debugger). To check: the Windows zip in releases (portable?), where it keeps boards, libraries and sketches (`%LOCALAPPDATA%\Arduino15`, `Documents\Arduino`), its self-updater; Extras has `arduino`. With it, the alias `Arduino-IDE` (depends on `Arduino-IDE-2`, see [Aliases](docs/conventions.md#aliases)).
- [ ] **Arduino-IDE-1**: Arduino IDE 1.8.19, the legacy Java line ([arduino/Arduino](https://github.com/arduino/Arduino), GPL-2.0), lighter and still used; installable next to `Arduino-IDE-2`. To check: the Windows zip (bundled JRE), its real portable mode (a `portable` folder next to the exe for boards, libraries and sketches: `persist`), last release date.
- [ ] **arduino-cli**: command-line Arduino ([arduino/arduino-cli](https://github.com/arduino/arduino-cli), GPL-3.0). Single exe in a zip; `arduino-cli.yaml` and the data folder (`directories.data`, `directories.user`) for `persist`; Main has `arduino-cli`.
- [ ] **esptool**: Espressif's flasher for ESP8266/ESP32 ([espressif/esptool](https://github.com/espressif/esptool), GPL-2.0). To check: the standalone Windows build in releases (no Python needed), `esptool`, `espefuse`, `espsecure` shims.
- [ ] **Espressif-Installation-Manager** (`eim`): Espressif's installer for ESP-IDF v6.0 and later ([espressif/idf-im-ui](https://github.com/espressif/idf-im-ui), replaces the old ESP-IDF Tools Installer), GUI and CLI, online and offline. The package installs only EIM; ESP-IDF itself (download 1.2 to 1.9 GB per version, several times that unpacked) stays outside Scoop, installed by EIM. To check: release assets (CLI `eim` and GUI separately?), where it installs IDF and keeps `eim_config.toml`, no Windows on ARM (ESP-IDF has none), no admin rights needed except for drivers.
- [ ] **PlatformIO-Core**: build system for many boards ([platformio/platformio-core](https://github.com/platformio/platformio-core), Apache-2.0), usually used from the VS Code extension. To check: installing it with `uv tool`/`pipx` from a package vs. its own installer script, `%USERPROFILE%\.platformio` (large: toolchains), the `pio` shim.
- [ ] **PlatformIO IDE**: the VS Code extension (`platformio.platformio-ide`), the usual way to use PlatformIO. Not a Scoop package by itself: to check whether a package (or `post_install` of `Visual Studio Code`) should install the extension with `code --install-extension`, or just a note pointing to it.
- [ ] **Thonny**: Python IDE for beginners with MicroPython/CircuitPython support for boards ([thonny/thonny](https://github.com/thonny/thonny), MIT). To check: the portable zip in releases, settings in `user_dir` next to the exe (`portable_thonny.ini`?) for `persist`; Extras has `thonny`.
- [ ] **mpremote**: MicroPython's command-line tool for boards ([micropython/micropython](https://github.com/micropython/micropython/tree/master/tools/mpremote), MIT), from PyPI. To check: a package on `uv tool`/`pipx` like other Python CLIs, or skip in favour of Thonny.
- [ ] **mBlock**: Makeblock's Scratch 3-based block editor for Arduino, ESP32 and its own robots, with Python mode ([mblock.cc](https://mblock.cc/), proprietary freeware on open-source parts). To check: the Windows installer type (unpack?), whether it needs a sign-in, its device drivers, telemetry, and which boards (ESP32) it really supports.

### Game development

- [ ] **Unity Hub** and **Unity Editor**: (Unity, proprietary, free Personal licence), Hub 3.18.3, Editor 6000.3.11f1. To check: Hub's electron-builder setup unpacked; editors are better installed by the Hub (one package per editor version is impractical).
- [ ] **J.A.C.K.**: level editor for GoldSrc and Source ([jack.hlfx.ru](https://jack.hlfx.ru/), freeware), 1.1. To check: the official download, Inno Setup to unpack, config and game profiles for `persist`.
- [ ] **X-Ray CoP SDK 0.7**: S.T.A.L.K.E.R.: Call of Pripyat SDK, released free by GSC Game World. To check: an official or authoritative download (GSC's site is gone), licence.
- [ ] **Autodesk FBX SDK**: Free download from Autodesk (licence accepted on the site). To check: a direct link, whether the licence allows unattended install by a package manager, versioned packages.
- [ ] **NVIDIA Cg Toolkit**: Cg compiler (last is 3.1, 2012), needed by old games and tools. To check: NVIDIA's download page, licence.

## Radio (SDR)

Software for SDR receivers (RTL-SDR, Airspy, SDRplay and its MSi2500/MSi001 clones, HackRF). No README category yet: the first one added creates *Radio*.

- [ ] **SDR++**: cross-platform SDR receiver ([AlexandreRouma/SDRPlusPlus](https://github.com/AlexandreRouma/SDRPlusPlus), GPL-3.0), RTL-SDR, Airspy, SDRplay, HackRF and others, plus SoapySDR. To check: the Windows zip in releases (portable), `config.json` and the modules' settings for `persist`, nightly vs. releases (a `-nightly` package?), drivers it needs (Zadig/WinUSB for RTL-SDR).
- [ ] **SDRangel**: SDR receiver and transmitter with many demodulators and decoders ([f4exb/sdrangel](https://github.com/f4exb/sdrangel), GPL-3.0); the same author's libmirisdr-4 drives MSi2500 clones on Linux. To check: the Windows installer or zip in releases, whether the Windows build includes MSi2500 support, settings location, size.
- [ ] **SDR Console**: receiver and server for many SDRs ([sdr-radio.com](https://www.sdr-radio.com/), freeware), sees MSi2500 clones as an RSP1. To check: download without sign-in, installer type (unpack?), licence terms for repackaging, its server mode.
- [ ] **HDSDR**: classic receiver on ExtIO plugins ([hdsdr.de](http://www.hdsdr.de/), freeware); works with MSi2500 clones through the SDRuno ExtIO. To check: installer type, settings (registry `HKCU\Software\HDSDR`?), and which ExtIO DLLs could ship as separate packages.
- [ ] **FoxSDR**: Windows SDR receiver with remote control from a browser and a plugin decoder catalogue, on SoapySDR (described by [hamradio.my](https://hamradio.my/?p=11917), open beta in 2026); the nearest Windows alternative to OpenWebRX (see NOT-PLANNED.md). To check: the official site and download, licence (open source?), whether it is out of beta.

## Reverse engineering

- [ ] **HxD**: hex editor ([mh-nexus.de](https://mh-nexus.de/en/hxd/), freeware), portable zip. mh-nexus.de answered 502 on 5 Dec 2026: retry.
- [ ] **IDA Free**: Hex-Rays' free edition ([hex-rays.com/ida-free](https://hex-rays.com/ida-free)). To check: download without sign-in, license terms for repackaging, installer type.
- [ ] **Java Decompiler GUI** (JD-GUI, GPL-3.0): needs a Java runtime. To check: upstream activity, jar vs exe wrapper.

## Drivers

- [ ] **NVIDIA App** and the **NVIDIA graphics driver**: (proprietary) To check: driver from NVIDIA's servers unpacked and installed with `pnputil` (like the catalog drivers), or NVIDIA's installer with `-s`; NVIDIA App's installer.

### Android drivers

More drivers for [`Android-Drivers-All`](docs/packages/android-drivers-all.md), waiting because no official, signed source was found yet:

- [ ] **Unisoc (Spreadtrum) download driver** (SPRD/SCI USB, for ResearchDownload and Unisoc flashing): not in the Microsoft Update Catalog; only copies on firmware sites. To find: an official Unisoc or phone-vendor download.
- [ ] **Sony Xperia ADB and fastboot drivers**: the catalog has them per model (`Sony sa0115 ADB Interface Driver` and others); Sony's developer site had a fastboot driver zip. To decide: which ones, or a merged list of catalog cabs.
- [ ] **Huawei** (HiSuite's USB drivers) and **Oppo/Realme/OnePlus**: no catalog entries found; HiSuite bundles them. To check: standalone driver downloads from the vendors.
- [ ] **Xiaomi `android_winusb.inf`**: installed by MiFlash and Mi Unlock; a standalone package only if a device needs it without those tools.

## Redistributables

- [ ] **`NetFx-1.1`**: .NET Framework 1.1 (1.1.4322). Researched on 5 Dec 2026, see [docs/research/netfx-1.1.md](docs/research/netfx-1.1.md): Microsoft no longer serves the files (only archive.org copies, signed by Microsoft) and does not support 1.1 on Windows 8 and later. Decided not to make the package for now.
- [ ] **Windows-App-Runtime**: Microsoft's Windows App SDK runtime, as a redistributable like the other runtimes. To check: the official `WindowsAppRuntimeInstall-<arch>.exe` per 1.x line, silent install (`--quiet`), detection of installed versions, one package per line (1.6, 1.7, 1.8) and an `-All`.
- [ ] **`AspNet-3.5`**: ASP.NET 3.5 for IIS (the `IIS-ASPNET` and `IIS-NetFxExtensibility` Windows features), next to [`AspNet-4`](docs/packages/aspnet-4.md); needs `NetFx-3.5`. To check: feature names on Windows 10/11 and Server, whether it can share AspNet-4's script.
- [ ] **`VSTOR-3`** and **VSTO 2005 SE runtime**: older Visual Studio Tools for Office runtimes (3.0 for Office 2007 add-ins, 2005 SE), next to [`VSTOR-4`](docs/packages/vstor-4.md). To check: whether Microsoft still serves the installers, and whether VSTOR-4 already runs those add-ins.
- [ ] **.NET runtimes and their variants, the whole line.** Plan agreed on 7 Dec 2026, same scheme as the rest: one real package per line, `<Name>-<major>` (an alias of its newest minor where a major has several), the plain name an alias of the newest. The bucket already has `DotNet-Desktop-3.0`…`-11`, `DotNet-Runtime-2.0`…`-2.2`, `DotNet-AspNetCore-2.0`…`-11` (Hosting Bundles), `DotNet-SDK-11` (alias `DotNet-SDK`), `NetFx-3.5`, `NetFx-4`, `AspNet-4`. Facts below are from memory and still to check.
  - **.NET (Core), runtime only** (`Microsoft.NETCore.App`, no WinForms/WPF; for console and server apps and for machines without a desktop): **`DotNet-Runtime-3.0`…`-11`**, next to the existing 2.x. Question: worth having when `DotNet-Desktop-<n>` already contains this runtime (the installers share files, so installing both is harmless)? When added, the alias `DotNet-Runtime` moves from 2.2 to the newest line: a breaking change for CHANGELOG.
  - **.NET Core 1.x**: **`DotNet-Runtime-1.0`**, **`-1.1`** and alias **`DotNet-Runtime-1`**. To check: Microsoft still serves the 1.0.16 and 1.1.13 installers (dotnetcli blob storage), and whether anything still needs them.
  - **ASP.NET Core Runtime without the IIS module** (`Microsoft.AspNetCore.App` only, what self-hosted Kestrel apps need): `DotNet-AspNetCore-<n>` installs the Hosting Bundle (runtimes + IIS module). Question: a separate `DotNet-AspNetCore-Runtime-<n>` line, or an install-time choice in the existing packages?
  - **SDKs per line**: **`DotNet-SDK-<n>`** next to `DotNet-SDK-11` (8, 9, 10, and the out-of-support ones only on request), in the README's *Developer redistributables*. Each SDK band (8.0.1xx, 8.0.4xx…) is one package per major, newest band. Question: SDK feature bands that a project's `global.json` pins.
  - **Architectures**: which of x64, x86 and ARM64 the existing `DotNet-*` packages install on 64-bit Windows; 32-bit apps need the x86 runtime even there. To check and make consistent across the line.
  - **.NET Framework 1.0**: **`NetFx-1.0`** (1.0.3705, SP3), from the Microsoft-signed redistributable and service packs kept on archive.org (the route proven by `VCRedist-7.0`). Unsupported on Windows 8 and later: install-only, warn.
  - **.NET Framework 1.1**: revisit the decision in the `NetFx-1.1` entry above: the archive.org route with an Authenticode check now exists (`VCRedist-7.1` uses the same `dotnetfx.exe`).
  - **`NetFx-1`** alias of `NetFx-1.1`. **`NetFx-2`** and **`NetFx-3.0`**: .NET 2.0 and 3.0 are parts of the 3.5 Windows feature, so aliases of `NetFx-3.5` (`NetFx-3` already is one).
  - **.NET Framework 4.x**: 4.0 to 4.8.1 are in-place updates of one runtime, so `NetFx-4` stays the only package; no `NetFx-4.5` etc. **Language packs** (localised exception messages): an install-time option of `NetFx-4`, or `NetFx-4-LangPack`? **Developer Packs / targeting packs** for 4.6.2…4.8.1: see the 4.5.1/4.5.2 entry; one `NetFx-DevPack-<version>` per target, or one package with all.
  - **UWP .NET Native frameworks** (`Microsoft.NET.Native.Framework` / `.Runtime` 1.x and 2.x appx): Store-delivered, installed with the apps that need them: likely NOT-PLANNED.
  - **`Mono`**: the open-source .NET Framework implementation (runtime, `mcs` compiler, GTK#), for old Framework apps and tools built on it. Upstream moved from the Mono Project to WineHQ in 2024 (gitlab.winehq.org/mono/mono); the Mono Project's Windows MSI stopped at 6.12.0. To check: whether WineHQ publishes Windows builds of 6.14.x (otherwise the 6.12.0 MSI from download.mono-project.com, x64 and x86), license (MIT), unpack the MSI with lessmsi, `bin` shims for `mono`/`mcs`, conflicts with a standalone install. Major versions as usual (`Mono-6`, alias `Mono`). Not to confuse with Wine Mono (Wine's replacement for .NET inside Wine, no use on Windows).
  - **Collections**: `DotNet-All`, `DotNet-AspNetCore-All`, `NetFx-All`, `Runtimes-All` and `Runtimes-Current` grow with each new package; `DotNet-SDK-All`?
- [ ] **Visual C++ and Visual Basic runtimes, the whole line.** Plan agreed on 7 Dec 2026: one package per major version, `<Name>-<major>` with the plain name as an alias of the newest, as `VCRedist-7.0`/`-7.1`/`VCRedist-7`. Sources in this order: a standalone installer from Microsoft; files from Microsoft-signed installers (MSI, patches, merge modules `.msm`, as `VCRedist-7.x`); a Microsoft-signed installer kept only on archive.org (signature checked at install). All facts below are from memory and still to check.
  - **`VCRedist-6`** (Visual C++ 6.0, 1998): `msvcrt.dll` is part of Windows (never replace it), so only `mfc42.dll`, `mfc42u.dll`, `msvcp60.dll`, `atl.dll`; most are in Windows too. To check: which are missing on Windows 10/11 and whether a package is needed at all; Microsoft's `vcredist.exe` for VC6 SP6 (KB259403).
  - **`VCRedist-5`** (Visual C++ 5.0, 1997): `msvcrt.dll` 5.x era, `mfc42.dll` (same name as 6.0), `msvcp50.dll`. To check: anything that is not already covered by `VCRedist-6`.
  - **`VCRedist-4`** (Visual C++ 4.x, 1995–96): `msvcrt40.dll` (in Windows as a forwarder?), `mfc40.dll`, `mfc40u.dll`, `msvcirt.dll`. To check: what Windows still ships, an official source for MFC 4.0.
  - **`VCRedist-2`** (Visual C++ 2.x, 1994): `msvcrt20.dll`, `mfc30.dll` (MFC 3.0 came with VC 2.0). To check: whether Windows still ships `msvcrt20.dll`, an official source.
  - **Visual C++ 1.x**: 16-bit only (Windows 3.1), runs only through NTVDM on 32-bit Windows: NOT-PLANNED candidate.
  - **`VBRun-6`** (Visual Basic 6.0, 1998): `msvbvm60.dll` is part of Windows since 2000; the package is the common controls and data components (`mscomctl.ocx`, `comdlg32.ocx`, `mscomct2.ocx`, `richtx32.ocx`, `msflxgrd.ocx`, `tabctl32.ocx`, `msinet.ocx`, `mswinsck.ocx`, …), registered with `regsvr32`. To check: Microsoft's VB6 SP6 runtime installer (`VB6.0-KB290887-X86.exe`) and the cumulative control updates (KB896559 and later, security fixes for `mscomctl.ocx`); still on download.microsoft.com? Also check what *Microsoft Visual Basic/C++ Runtime (x86)* 1.1.0 is (an installed-programs name, probably a third-party bundle).
  - **`VBRun-5`** (Visual Basic 5.0, 1997): `msvbvm50.dll` and its controls (`comctl32.ocx` 5.0, `comdlg32.ocx` 5.0). To check: Microsoft's `msvbvm50.exe` (KB180071), still downloadable?
  - **`VBRun-4`** (Visual Basic 4.0, 1995): 32-bit `vb40032.dll` (and the 16-bit `vb40016.dll`, NOT-PLANNED). To check: an official source.
  - **VB 1.0–3.0** (`vbrun100.dll`, `vbrun200.dll`, `vbrun300.dll`): 16-bit, NTVDM only: NOT-PLANNED candidate.
  - **`VBRun`** alias (of `VBRun-6`) and **`VBRun-All`**; `VCRedist-All` and `Runtimes-All` grow with each new package.
  - Common questions: copy into `SysWOW64` only where missing or older, as `VCRedist-7.x` (share `scripts/vcredist-7/Install-VCRedist7.ps1`, renamed to something general?); never overwrite files Windows protects (WRP: `msvcrt.dll`, `msvbvm60.dll`); `regsvr32` for OCX and its undo on uninstall, or leave registered like the other runtimes; x86 only.
- [ ] **UCRT**: Universal CRT redistributable (10.0.26624, from the Windows SDK), as a redistributable for Windows 7/8.1 (KB2999226); on Windows 10+ it is part of the system.
- [ ] **Microsoft GameInput**: redistributable MSI (10.1.26100). To check: official download (NuGet package `Microsoft.GameInput` or the redist MSI), global.
- [ ] **Visual J# 1.1 redistributable**: next to `NetFx-1.1`, for old .NET 1.1 apps. To check: Microsoft download, works on Windows 11?
- [ ] **SQL Server 2008 R2 Feature Pack components**: Shared Management Objects (x86, x64), System CLR Types (x86, x64), Data-Tier Application Framework, Transact-SQL Language Service. To check: the Feature Pack MSIs still on Microsoft's download center, one package or one per MSI.
- [ ] **SQL Server System CLR Types 2019**: redistributable MSI (15.0.2000.5) from the SQL Server 2019 Feature Pack.
- [ ] **SQL Server Compact 3.5 SP2**: redistributable (x86 and x64 MSIs). Microsoft download center.
- [ ] **Microsoft Sync Framework 1.0 SP1**: runtime, services, SDK and Sync Services for ADO.NET 2.0 (x86/x64 MSIs). To check: still on Microsoft's download center.
- [ ] **TFS 2010 Object Model**: standalone redistributable MSI (10.0.30319). To check: download availability.
- [ ] **Windows Media Video 9 VCM**: Microsoft's WMV9 codec for Video for Windows (`wmv9vcm.inf`). To check: Microsoft download (`WMV9VCMsetup.exe`), 64-bit?
- [ ] **Microsoft.UI.Xaml 2.7** and **Microsoft.VCLibs**: MSIX framework packages that winget and Windows Terminal need. To check: whether anything still needs them once those move to the bucket (WinGet brings its own dependencies); likely records only.
- [ ] **Microsoft Web Services Enhancements (WSE) 3.0**: 2005 add-on for .NET 2.0 ASMX services (WS-Security, MTOM), replaced by WCF in .NET 3.0, unsupported. Only old programs that reference `Microsoft.Web.Services3.dll` need it. First check whether anything uses it (`WHERE /R "%ProgramFiles%" Microsoft.Web.Services3.dll`, also `%ProgramFiles(x86)%`); a package only if something does, like the runtime packages (installs, does not uninstall).
- [ ] **`OpenAL-Soft-Git`**: OpenAL Soft built from master ([kcat/openal-soft](https://github.com/kcat/openal-soft)), next to [`OpenAL-Soft`](docs/packages/openal-soft.md). To check: whether upstream's CI publishes Windows builds as downloadable artifacts or a rolling release (Actions artifacts need a sign-in), how far releases lag behind master, and the same system-folder copy and conflict check as `OpenAL-Soft` (mutually exclusive with it).
- [ ] **DSOAL**: DirectSound to OpenAL wrapper ([kcat/dsoal](https://github.com/kcat/dsoal), LGPL), brings back EAX and DirectSound3D in old games through OpenAL Soft. To check: where Windows binaries come from, and how to deliver it, since `dsound.dll` must go next to each game's exe, not into System32 (a script that copies it into a chosen game folder?).

## Databases

- [ ] **DB-Browser-for-SQLite**: [sqlitebrowser/sqlitebrowser](https://github.com/sqlitebrowser/sqlitebrowser) (MPL-2.0 / GPL-3.0), official portable zip. Category *Databases*.

## Fonts

- [ ] **Cascadia Nerd Fonts**: CascadiaCode-NF, CascadiaMono-NF and their `-Mono`/`-Propo` variants ([ryanoasis/nerd-fonts](https://github.com/ryanoasis/nerd-fonts), OFL-1.1), (nerd-fonts bucket, 3.5.1). To check: how fonts are installed per user without admin (Scoop's nerd-fonts bucket scripts), and whether the bucket wants a *Fonts* category.

## AI

- [ ] **From [Lists of open-source artificial intelligence software](https://enwp.org/Lists_of_open-source_artificial_intelligence_software)**:; go through the list and pick the programs that make sense as Windows packages. Libraries, frameworks (PyTorch, TensorFlow, scikit-learn, LangChain…), model weights and hosted services (Colab) are not packages here. Candidates seen on the page:
 - coding agents: Codex CLI, Cline (CLI), goose (desktop and CLI), Kilo Code (CLI), Hermes Agent, Pi, Oh My Pi, OpenHands; OpenCode is in the bucket (`opencode`, 5 Dec 2026);
 - editor: Zed;
 - local inference: llama.cpp, OpenVINO (runtime/tools?); Ollama is in the bucket (`Ollama`, `Ollama-ROCm`, `Ollama-App`, 5 Dec 2026);
 - data mining and ML workbenches: KNIME, Orange, Weka, ELKI;
 - other: Tesseract (OCR), KataGo (Go engine), Apertium (machine translation; Windows builds?).
 To check for each: upstream, license, Windows builds (portable vs installer), self-updater, where settings and models live (`persist`; models can be large), GPU variants (CUDA/Vulkan/CPU as separate packages?), and which are already in Main/Extras. Settle with the user which ones to add and in what order.
- [ ] **Chatbox**: desktop client for LLM APIs and local models ([chatboxai/chatbox](https://github.com/chatboxai/chatbox), GPL-3.0 for the community edition), 1.21.1. To check: which builds are open source vs. the closed Pro app, electron-builder NSIS setup to unpack, data folder; fits next to `Ollama`.

## Microsoft Edge without EdgeUpdate

Goal: Edge and the WebView2 Runtime kept current by Scoop instead of MicrosoftEdgeUpdate, each as an original and a debloated package (the two not installable together). Debloat by Microsoft's own policies where they exist; delete files only where none does, from a list in `scripts/<app>/debloat.psd1`, documented on the package page. Steps 1 and 2 are `WebView2-Runtime` and `WebView2-Runtime-Debloated`, added on 4 Dec 2026 (see their pages and [Moving from the Evergreen WebView2 Runtime](docs/migrating.md#moving-from-the-evergreen-webview2-runtime)). Order: 1, then 2, both tested on Windows (Teams, Office, widgets and Windows Search, apps from this bucket that use WebView2, reboot, `scoop update`, whether Windows Update brings Evergreen, Edge or EdgeUpdate back), then 3 and 4, then 5. Planned on 4 Dec 2026.

- [ ] **Test 1 and 2 on Windows** (added on 4 Dec 2026, untested): close WebView2 apps, `scoop uninstall webview2` (extras), `scoop install -g gesu/WebView2-Runtime-Debloated`, then the *WebView2 Runtime Debloated* shortcut (machine policy shows `current` and a version); Teams, Office, widgets, Windows Search; a 32-bit WebView2 app on x64; reboot and `scoop update -g` (policy and AppContainer rights still there); Evergreen's `SetupMetrics` gone; `scoop uninstall -g` removes the policy. If something breaks with Debloated, try `WebView2-Runtime`, then bisect `debloat.psd1` group by group. Also `Microsoft-Teams` and `Microsoft-Teams-Provisioned` themselves (install, Scoop Apps shortcut, update, uninstall) and their WebView2 check with the Scoop runtime.
- [ ] **3. `Microsoft-Edge`**: own copy of Edge through Scoop (chosen over policies on top of the system Edge). Source to settle: the Edge for Business MSI (installs into Program Files and brings EdgeUpdate: can it be avoided?) or Edge unpacked into Scoop and run with `--user-data-dir` in persist (unofficial; no default-browser registration or `microsoft-edge:` links; does Windows repair the system Edge back?). Edge is a system component and cannot be removed officially outside the EEA. Automatic updates off by policy; Scoop updates it.
- [ ] **4. `Microsoft-Edge-Debloated`**: as 3, plus policies in `HKLM\SOFTWARE\Policies\Microsoft\Edge`: Copilot and sidebar (`HubsSidebarEnabled`), shopping, recommendations, telemetry, news on the new tab page, Startup boost, running in the background; removed on uninstall. Check every policy name against Microsoft's current list first. Whenever an installer runs (Edge's or EdgeUpdate's), delete the `SetupMetrics` folder it leaves (installer metrics, `*.pma`) afterwards, as `WebView2-Runtime-Debloated` does for Evergreen's; the same rule for every later debloated package.
- [ ] **5. `Disable-EdgeUpdate`** (name to settle): global, reversible. Services `edgeupdate` and `edgeupdatem` disabled, tasks `MicrosoftEdgeUpdateTask*` disabled, policies in `HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate` (`UpdateDefault = 0`, per-GUID update policies for Edge and WebView2 `{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}`); the previous state saved in persist and restored on uninstall. Files are not deleted: Office, Teams and Windows installers bring EdgeUpdate back, disabling survives that better (check).

## Icons for UniGetUI

- [ ] **`Tweego`**: no logo upstream, so an own SVG (see [Icons and screenshots](docs/icons.md)).
- [ ] **`OpenAL-Soft`**: no logo upstream, so an own SVG.
- [ ] **`OpenAL`**: check whether `oalinst.exe` has a usable icon to extract; otherwise an own SVG.
- [ ] **`Microsoft-Teams`**, **`Microsoft-Teams-Provisioned`**: the Teams logo is a Microsoft trademark, so probably the original from the MSIX (`Images/TeamsForWorkNewAppList.targetsize-96_altform-unplated.png`, scaled to 192x192) rather than an own SVG; settle first, and check whether UniGetUI already has an icon for Teams.

## Upstream fixes

- [ ] **BCU icons for Scoop apps**: Bulk Crap Uninstaller takes a Scoop app's icon only from shortcut targets that are `.ico` or `.exe` (`source/UninstallTools/Factory/ScoopFactory.cs`), so the 66 packages here whose shortcut opens a `.cmd` micro-launcher get the console icon, and the fourth shortcut field (icon) is ignored. Suggest a small PR to [Klocman/Bulk-Crap-Uninstaller](https://github.com/Klocman/Bulk-Crap-Uninstaller): also try `x[3]` of each shortcut before its target. Show the diff and text before opening it.
