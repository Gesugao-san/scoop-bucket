<h1 align="center"><img src="misc/title/title.gif" alt="scoop-bucket"></h1>

<p align="center">
  <a href="#usage"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/ges4/presskit/main/badges/install-with-scoop-light.svg"><img src="https://raw.githubusercontent.com/ges4/presskit/main/badges/install-with-scoop.svg" alt="Install with Scoop" height="56"></picture></a>
  <a href="#usage"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/ges4/presskit/main/badges/manage-with-unigetui-light.svg"><img src="https://raw.githubusercontent.com/ges4/presskit/main/badges/manage-with-unigetui.svg" alt="Manage with UniGetUI" height="56"></picture></a>
</p>

[![CI](https://github.com/ges4/bucket/actions/workflows/ci.yml/badge.svg)](https://github.com/ges4/bucket/actions/workflows/ci.yml) [![Excavator 4h](https://github.com/ges4/bucket/actions/workflows/excavator-4h.yml/badge.svg)](https://github.com/ges4/bucket/actions/workflows/excavator-4h.yml) [![Excavator 1d](https://github.com/ges4/bucket/actions/workflows/excavator-1d.yml/badge.svg)](https://github.com/ges4/bucket/actions/workflows/excavator-1d.yml) [![Excavator 1mo](https://github.com/ges4/bucket/actions/workflows/excavator-1mo.yml/badge.svg)](https://github.com/ges4/bucket/actions/workflows/excavator-1mo.yml) [![TLS](https://github.com/ges4/bucket/actions/workflows/tls.yml/badge.svg)](https://github.com/ges4/bucket/actions/workflows/tls.yml) [![Hashes](https://github.com/ges4/bucket/actions/workflows/hashes.yml/badge.svg)](https://github.com/ges4/bucket/actions/workflows/hashes.yml) [![Adblock](https://github.com/ges4/bucket/actions/workflows/adblock.yml/badge.svg)](https://github.com/ges4/bucket/actions/workflows/adblock.yml) [![VirusTotal](https://github.com/ges4/bucket/actions/workflows/virustotal.yml/badge.svg?branch=main)](https://github.com/ges4/bucket/actions/workflows/virustotal.yml) [![VT coverage](misc/metrics/vt-coverage.svg)](misc/metrics/vt-coverage.json)

[![Manifests](misc/metrics/manifests.svg)](misc/metrics/statistics.json) [![Applications](misc/metrics/applications.svg)](misc/metrics/statistics.json) [![Aliases](misc/metrics/aliases.svg)](misc/metrics/statistics.json) [![Deprecated](misc/metrics/deprecated.svg)](misc/metrics/statistics.json) [![Checkver](misc/metrics/checkver.svg)](misc/metrics/statistics.json) [![Autoupdate](misc/metrics/autoupdate.svg)](misc/metrics/statistics.json)

[![Frequent](misc/metrics/frequent.svg)](misc/metrics/statistics.json) [![Daily](misc/metrics/daily.svg)](misc/metrics/statistics.json) [![EOL](misc/metrics/eol.svg)](misc/metrics/statistics.json)

[![x86](misc/metrics/x86.svg)](misc/metrics/statistics.json) [![x64](misc/metrics/x64.svg)](misc/metrics/statistics.json) [![ARM64](misc/metrics/arm64.svg)](misc/metrics/statistics.json) [![FLOSS](misc/metrics/floss.svg)](misc/metrics/statistics.json)

Personal [Scoop](https://scoop.sh) [bucket](https://github.com/ScoopInstaller/Scoop/wiki/Buckets) by [ges4](https://github.com/ges4), automated by [CI](https://github.com/ges4/bucket/tree/main/.github/workflows) and by [Claude](https://claude.ai): GitHub [Actions](https://github.com/features/actions) keep manifests up to date and check them (see [Automation](docs/automation.md)), and Claude researches, writes and maintains the packages with the [skill](skills/scoop-bucket-add/SKILL.md) kept here.

Breaking changes (renamed or removed packages and what to do about them) are listed in the [CHANGELOG](CHANGELOG.md).

## Contents

- [Usage](#usage)
- [Packages](#packages)
  - [Games](#games)
    - [Minecraft](#minecraft)
    - [EVE Online](#eve-online)
    - [Other games](#other-games)
    - [Mods and tools](#mods-and-tools)
  - [Apple tools](#apple-tools)
  - [Android tools](#android-tools)
  - [Communication](#communication)
    - [Chat and video calls](#chat-and-video-calls)
    - [P2P](#p2p)
  - [Network](#network)
    - [Browsers](#browsers)
    - [Proxies and VPN](#proxies-and-vpn)
    - [Firewalls](#firewalls)
    - [Censorship circumvention](#censorship-circumvention)
    - [Services](#services)
    - [Terminals](#terminals)
    - [Remote desktop](#remote-desktop)
    - [CLI](#cli)
    - [Scanning and capture](#scanning-and-capture)
  - [Security](#security)
  - [Documents](#documents)
  - [Media](#media)
  - [Desktop tools](#desktop-tools)
  - [OS maintenance](#os-maintenance)
  - [Hardware tools](#hardware-tools)
  - [3D printing](#3d-printing)
  - [Development](#development)
  - [Reverse engineering](#reverse-engineering)
  - [Drivers](#drivers)
  - [Redistributables](#redistributables)
    - [.NET](#net)
    - [Visual C++](#visual-c)
    - [Other](#other)
  - [Developer redistributables](#developer-redistributables)
  - [Databases](#databases)
- [Documentation](#documentation)
- [License](#license)
- [Moved sections](#moved-sections)

## Usage

New to package managers? [Getting started](docs/getting-started.md) ([на русском](docs/getting-started.ru.md)) explains Scoop and UniGetUI step by step.

However much you want to, you cannot use this repository for its intended purpose without [Scoop](https://scoop.sh), so install it first (and it's cool, I promise!). Run this from a regular (non-admin) PowerShell, as [Scoop's README](https://github.com/ScoopInstaller/Scoop#installation) says:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
```

The first command lets PowerShell run Scoop's scripts; it is needed once per user. Scoop refuses to install from an elevated shell by default; see [ScoopInstaller/Install](https://github.com/ScoopInstaller/Install) for other options, such as a custom install folder.

Adding a bucket needs Git; install it through Scoop if it is missing. Scoop's Git package comes as a 7-Zip archive, so it needs 7-Zip too: Scoop would pull it in by itself, the command just names it. aria2 is optional: with it, Scoop downloads over several connections:

```powershell
scoop install 7zip git aria2
```

Add the bucket once:

```powershell
scoop bucket add gesu https://github.com/ges4/bucket
```

`gesu` is only a local name for the bucket; any other name works too.

> [!WARNING]
> This bucket's history is occasionally rewritten (force-pushed), most recently on 28 November 2026. After that, `scoop update` may fail to pull the bucket (a git error such as *divergent branches* or *Not possible to fast-forward*) or merge the old history back into your copy. Either way, [`bin/Repair-BucketHistory.ps1`](bin/Repair-BucketHistory.ps1) fixes it (see the [CHANGELOG](CHANGELOG.md#2026-11-28-history-of-main-rewritten) for how to run it), or reset your copy to GitHub's by hand:
>
> ```powershell
> git -C "$env:USERPROFILE\scoop\buckets\gesu" fetch origin
> git -C "$env:USERPROFILE\scoop\buckets\gesu" reset --hard origin/main
> ```
>
> Or remove and add the bucket again (`scoop bucket rm gesu`, then the `scoop bucket add` line above); installed packages stay installed. Use your own bucket name instead of `gesu` if you chose another. Each rewrite is listed in the [CHANGELOG](CHANGELOG.md).

Then install packages from it by name:

```powershell
scoop install gesu/<Package>
```

The install command for every package is under its category in [Packages](#packages). To replace a copy you installed without Scoop, see [Moving from a standalone install](docs/migrating.md). Packages marked `-g` install globally and need an elevated shell.

> [!TIP]
> **[UniGetUI](https://github.com/Devolutions/UniGetUI) is strongly recommended** for using this bucket. It is a window for Scoop and other package managers: it shows updates for everything installed in one list and updates it in a few clicks, and it shows the package icons this bucket provides. Add the bucket in UniGetUI's Scoop settings (or with the command above), then search for the package.

## Packages

Each package has a page with its notes: requirements, what the manifest does differently from upstream, and known issues. Packages are grouped by what they are for; a package is listed once, under its main use.

### Games

#### Minecraft

| Package | Upstream | About |
|---|---|---|
| 📌 [`NBT-Studio`](docs/packages/nbt-studio.md) | [tryashtar/nbt-studio](https://github.com/tryashtar/nbt-studio) | NBT editor for Minecraft |
| [`NBT-Explorer`](docs/packages/nbt-explorer.md) | [jaquadro/NBTExplorer](https://github.com/jaquadro/NBTExplorer) | NBT editor for Minecraft (the classic NBTExplorer) |
| 📌 [`Freesm-Launcher`](docs/packages/freesm-launcher.md) | [FreesmTeam/FreesmLauncher](https://github.com/FreesmTeam/FreesmLauncher) | Minecraft launcher, a Prism Launcher fork |
| [`Pomme`](docs/packages/pomme.md) | [PommeMC/Client](https://github.com/PommeMC/Client) | Minecraft: Java Edition client in Rust and Vulkan; vanilla servers 1.20 to 26.3 |
| [`Horizon-Launcher`](docs/packages/horizon-launcher.md) | [horizon-rust/horizon](https://github.com/horizon-rust/horizon) | Launcher for Horizon, Minecraft 26.3 rewritten in Rust; telemetry off |
| [`Pumpkin`](docs/packages/pumpkin.md) | [pumpkinmc.org](https://pumpkinmc.org/) ([Pumpkin-MC/Pumpkin](https://github.com/Pumpkin-MC/Pumpkin)) | Multithreaded Minecraft server in Rust, Java and Bedrock clients |
| [`SteelMC`](docs/packages/steelmc.md) | [steelmc.dev](https://steelmc.dev/) ([Steel-Foundation/SteelMC](https://github.com/Steel-Foundation/SteelMC)) | Minecraft server in Rust tracking the latest release, pre-alpha |
| [`FerrumC`](docs/packages/ferrumc.md) | [ferrumc.com](https://www.ferrumc.com/) ([ferrumc-rs/ferrumc](https://github.com/ferrumc-rs/ferrumc)) | Minecraft 1.21.8 server in Rust, imports vanilla worlds |
| [`MCHPRS`](docs/packages/mchprs.md) | [MCHPR/MCHPRS](https://github.com/MCHPR/MCHPRS) | Minecraft 1.20.4 creative server for computational redstone |

```powershell
scoop install gesu/NBT-Studio
scoop install gesu/NBT-Explorer
scoop install gesu/Freesm-Launcher
scoop install gesu/Pomme              # Minecraft client in Rust
scoop install gesu/Horizon-Launcher   # Minecraft rewritten in Rust, needs your copy of 26.3
scoop install gesu/Pumpkin            # Minecraft server in Rust (Java and Bedrock)
scoop install gesu/SteelMC            # Minecraft server in Rust, pre-alpha
scoop install gesu/FerrumC            # Minecraft 1.21.8 server in Rust
scoop install gesu/MCHPRS             # Minecraft 1.20.4 redstone server in Rust
```

#### EVE Online

| Package | Upstream | About |
|---|---|---|
| [`jEveAssets`](docs/packages/jeveassets.md) | [GoldenGnu/jeveassets](https://github.com/GoldenGnu/jeveassets) | Asset and market manager for EVE Online |
| [`EVEMon`](docs/packages/evemon.md) | [mgoeppner/evemon](https://github.com/mgoeppner/evemon) | Character monitor and skill planner for EVE Online |
| [`EVE-IPH`](docs/packages/eve-iph.md) | [EVEIPH/LatestFiles](https://github.com/EVEIPH/LatestFiles) (EVEIPH, no license stated) | Industry calculator for EVE Online |

```powershell
scoop install gesu/jEveAssets   # needs Java 8+, suggests java/temurin-jre
scoop install gesu/EVEMon
scoop install gesu/EVE-IPH
```

#### Other games

| Package | Upstream | About |
|---|---|---|
| [`PlanetSide-2`](docs/packages/planetside-2.md) | [Steam app 218230](https://store.steampowered.com/app/218230/PlanetSide_2/) | PlanetSide 2 through Steam |
| [`Spacewar`](docs/packages/spacewar.md) | [Steam app 480](https://steamdb.info/app/480/) | Spacewar, Valve's free Steamworks example game, through Steam |
| [`Rodina-Demo`](docs/packages/rodina-demo.md) | [raptormeat.itch.io/rodina](https://raptormeat.itch.io/rodina) (demo free) | Rodina 1.4 demo: seamless solar system, ship and on-foot combat; downloaded from itch.io with a pinned hash |
| [`PlanetSide-2-LaunchPad`](docs/packages/planetside-2-launchpad.md) | [planetside2.com](https://www.planetside2.com) (Daybreak Game Company) | PlanetSide 2 through Daybreak's own launcher |
| [`King-Arthurs-Gold`](docs/packages/king-arthurs-gold.md) | [kag2d.com](https://kag2d.com) (Transhuman Design, free to play; [Steam app 219830](https://store.steampowered.com/app/219830/King_Arthurs_Gold/)) | King Arthur's Gold, through Steam or standalone |

```powershell
scoop install gesu/PlanetSide-2             # through Steam
scoop install gesu/Spacewar                 # through Steam (app 480)
scoop install gesu/Rodina-Demo              # needs DirectX June 2010 and VC++ 2013
scoop install gesu/PlanetSide-2-LaunchPad   # standalone, elevated shell
scoop install gesu/King-Arthurs-Gold        # asks: Steam or standalone
```

#### Mods and tools

| Package | Upstream | About |
|---|---|---|
| [`Gale`](docs/packages/gale.md) | [Kesomannen/gale](https://github.com/Kesomannen/gale) | Mod manager for Thunderstore games |
| [`RimSort`](docs/packages/rimsort.md) | [RimSort/RimSort](https://github.com/RimSort/RimSort) (GPL-3.0-or-later) | Mod manager for RimWorld: load order, Workshop mods through SteamCMD |
| [`CKAN`](docs/packages/ckan.md) | [KSP-CKAN/CKAN](https://github.com/KSP-CKAN/CKAN) | Mod manager for Kerbal Space Program, self-contained .NET 10 build |
| [`CKAN-NetFx`](docs/packages/ckan-netfx.md) | [KSP-CKAN/CKAN](https://github.com/KSP-CKAN/CKAN) | Mod manager for Kerbal Space Program, small .NET Framework 4.8.1 build |
| [`KML`](docs/packages/kml.md) | [my-th-os/KML](https://github.com/my-th-os/KML) | Save file editor for Kerbal Space Program (Kerbal Markup Lister) |
| [`KSP-Mod-Admin`](docs/packages/ksp-mod-admin.md) | [MacTee/KSP-Mod-Admin-aOS](https://github.com/MacTee/KSP-Mod-Admin-aOS) (CC BY-NC-SA 3.0 DE) | Mod manager for Kerbal Space Program from archives and URLs (abandoned since 2019) |
| [`KSP-Retooled-Launcher`](docs/packages/ksp-retooled-launcher.md) | [KSP1Retooled/launcher](https://github.com/KSP1Retooled/launcher) | Installs KSP Retooled, the community continuation of Kerbal Space Program 1, by patching a stock KSP 1.12.5 |
| [`Borderless-Gaming`](docs/packages/borderless-gaming.md) | [legacy.borderlessgam.ing](https://legacy.borderlessgam.ing) ([andrewmd5/Borderless-Gaming](https://github.com/andrewmd5/Borderless-Gaming), GPL-2.0) | Borderless fullscreen for windowed games (free legacy edition) |
| [`Ahwoo`](docs/packages/ahwoo.md) | [neutrino.ahwoo.com](https://neutrino.ahwoo.com/) (RocketWerkz, proprietary) | Ahwoo client (Neutrino beta), store and launcher for Kitten Space Agency; official installer, updates itself |
| [`Steam`](docs/packages/steam.md) | [store.steampowered.com](https://store.steampowered.com/about/) (freeware) | Steam client; updates itself, games, logins and user data in persist |
| [`Steam-Link`](docs/packages/steam-link.md) | [store.steampowered.com/remoteplay](https://store.steampowered.com/remoteplay) (freeware) | Streams games from a PC running Steam over the local network; portable, from Valve's MSI |

```powershell
scoop install gesu/Ahwoo        # beta; runs the official installer for your account
scoop install gesu/Gale            # Thunderstore mod manager
scoop install gesu/RimSort         # RimWorld mod manager; conflicts with games/rimsort
scoop install gesu/CKAN            # KSP mod manager, .NET 10 build
scoop install gesu/CKAN-NetFx      # KSP mod manager, .NET Framework build; one of the two
scoop install gesu/KML             # KSP save file editor
scoop install gesu/KSP-Mod-Admin   # KSP mod manager, abandoned
scoop install gesu/KSP-Retooled-Launcher   # KSP Retooled, needs a stock KSP 1.12.5
scoop install gesu/Borderless-Gaming
scoop install gesu/Steam           # conflicts with games/steam and Valve's installed Steam
scoop install gesu/Steam-Link      # Windows 10+; Valve's installed copy can stay
```

### Apple tools

| Package | Upstream | About |
|---|---|---|
| [`iloader`](docs/packages/iloader.md) | [nab138/iloader](https://github.com/nab138/iloader) | Sideloads SideStore, LiveContainer or any IPA to iOS |
| [`Impactor`](docs/packages/impactor.md) | [claration/impactor](https://github.com/claration/impactor) | iOS, iPadOS and tvOS sideloading tool |

```powershell
scoop install gesu/iloader
scoop install gesu/Impactor
```

### Android tools

| Package | Upstream | About |
|---|---|---|
| [`Android-CLI`](docs/packages/android-cli.md) | [developer.android.com](https://developer.android.com/tools/agents/android-cli) (Google, proprietary) | Google's `android` command: projects, builds, SDK, devices, skills for coding agents |
| [`EDLClient`](docs/packages/edlclient.md) | [bkerler/edl](https://github.com/bkerler/edl) | Qualcomm EDL client (Sahara/Firehose): read, write, erase; tracks upstream master |
| [`Mi-Unlock`](docs/packages/mi-unlock.md)[`-7`](docs/packages/mi-unlock-7.md)[`.6.727.43-EN`](docs/packages/mi-unlock-7.6.727.43-en.md) | [miui.com/unlock](https://www.miui.com/unlock/) (Xiaomi, freeware) | Xiaomi bootloader unlock tool, newest build, English; also [`Mi-Unlock-7-EN`](docs/packages/mi-unlock-7-en.md) |
| [`Mi-Unlock-7.6.727.43-CN`](docs/packages/mi-unlock-7.6.727.43-cn.md) | [miui.com/unlock](https://www.miui.com/unlock/) (Xiaomi, freeware) | The same, Chinese build for China-market phones; also [`Mi-Unlock-7-CN`](docs/packages/mi-unlock-7-cn.md) |
| [`Mi-Unlock-6`](docs/packages/mi-unlock-6.md)[`.6`](docs/packages/mi-unlock-6.6.md)[`.510.37-EN`](docs/packages/mi-unlock-6.6.510.37-en.md) | [miui.com/unlock](https://www.miui.com/unlock/) (Xiaomi, freeware) | Last 6.x build, the usual fallback, English; also [`Mi-Unlock-6-EN`](docs/packages/mi-unlock-6-en.md), [`Mi-Unlock-6.6-EN`](docs/packages/mi-unlock-6.6-en.md) |
| [`Mi-Unlock-6.6.510.37-CN`](docs/packages/mi-unlock-6.6.510.37-cn.md) | [miui.com/unlock](https://www.miui.com/unlock/) (Xiaomi, freeware) | The same, Chinese build; also [`Mi-Unlock-6-CN`](docs/packages/mi-unlock-6-cn.md) |
| [`Mi-Unlock-6.5`](docs/packages/mi-unlock-6.5.md)[`.406.31-EN`](docs/packages/mi-unlock-6.5.406.31-en.md) | [miui.com/unlock](https://www.miui.com/unlock/) (Xiaomi, freeware) | Newest 6.5 build, English; also [`Mi-Unlock-6.5-EN`](docs/packages/mi-unlock-6.5-en.md) |
| [`Mi-Unlock-5.5`](docs/packages/mi-unlock-5.5.md)[`.224.55-EN`](docs/packages/mi-unlock-5.5.224.55-en.md) | [miui.com/unlock](https://www.miui.com/unlock/) (Xiaomi, freeware) | Newest 5.5 build for old MIUI phones, English; also [`Mi-Unlock-5.5-EN`](docs/packages/mi-unlock-5.5-en.md) |
| [`MiCommunityTool`](docs/packages/micommunitytool.md) | [MiForge/MiCommunityTool](https://github.com/MiForge/MiCommunityTool) (MIT) | `miapply`: files the Xiaomi Community bootloader unlock request at the daily quota reset; from PyPI with uv |
| [`MiFlash-2020`](docs/packages/miflash-2020.md) | Xiaomi (freeware), [download links](https://xiaomirom.com/en/download-xiaomi-flash-tool-miflash/) | Xiaomi flash tool for fastboot ROMs, last build on Xiaomi's server (2020.3.14) |
| [`MiFlash`](docs/packages/miflash.md)[`-2022`](docs/packages/miflash-2022.md) | Xiaomi (freeware), [repack by xiaomiflashtool.com](https://xiaomiflashtool.com/download/xiaomi-flash-tool-20220507/) | Newest MiFlash build (20220507), never published by Xiaomi itself |
| [`MiTool`](docs/packages/mitool.md) | [MiForge/MiTool](https://github.com/MiForge/MiTool) (Apache-2.0) | `mitool`: Xiaomi CLI for unlocking, unlock requests, flashing ROMs, Mi Assistant and firmware downloads; from PyPI with uv |
| [`MiUnlockTool`](docs/packages/miunlocktool.md) | [MiForge/MiUnlockTool](https://github.com/MiForge/MiUnlockTool) (Apache-2.0) | `miunlock`: open-source replacement for Mi Unlock; from PyPI with uv |
| [`MTKClient`](docs/packages/mtkclient.md) | [bkerler/mtkclient](https://github.com/bkerler/mtkclient) | MediaTek flash tool, latest release (was `MTKClient-Release` until 2026-12-01, see [CHANGELOG](CHANGELOG.md)) |
| [`MTKClient-Git`](docs/packages/mtkclient-git.md) | [bkerler/mtkclient](https://github.com/bkerler/mtkclient) | MediaTek flash tool, tracks upstream main (was `MTKClient` until 2026-12-01, see [CHANGELOG](CHANGELOG.md)) |
| [`mtk_uartboot`](docs/packages/mtk-uartboot.md) | [981213/mtk_uartboot](https://github.com/981213/mtk_uartboot) (Chuanhong Guo) | Boots MediaTek router SoCs over UART |
| [`Penumbra`](docs/packages/penumbra.md) | [shomykohai/penumbra](https://github.com/shomykohai/penumbra) (AGPL-3.0) | `antumbra`: MediaTek download-mode tool; unlocks some MediaTek phones without the vendor's permission |
| 📌 [`platform-tools`](docs/packages/platform-tools.md) | [developer.android.com](https://developer.android.com/tools/releases/platform-tools) (Google, proprietary) | Android SDK Platform-Tools: adb and fastboot |
| [`QDL`](docs/packages/qdl.md) | [qualcomm/qdl](https://github.com/qualcomm/qdl) (Qualcomm, BSD-3-Clause) | Qualcomm EDL flasher (Sahara/Firehose), FLOSS alternative to QFIL |
| [`UAD-ng`](docs/packages/uad-ng.md) | [Universal-Debloater-Alliance/universal-android-debloater-next-generation](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) | Removes preinstalled apps without root over adb, GUI and CLI |
| [`XiaoMiTool-V2`](docs/packages/xiaomitool-v2.md) | [francescotescari/XiaoMiToolV2](https://github.com/francescotescari/XiaoMiToolV2) (Francesco Tescari) | Xiaomi modding tool: unlock, ROMs, TWRP, root; abandoned upstream |

```powershell
scoop install gesu/Android-CLI         # without Google's self-updating launcher; sets no ANDROID_HOME
scoop install gesu/EDLClient           # builds with uv, needs internet; installs the loaders
scoop install gesu/Mi-Unlock                  # alias: newest build, English (7.6.727.43)
scoop install gesu/Mi-Unlock-7.6.727.43-CN    # Chinese build, for China-market phones
scoop install gesu/Mi-Unlock-6                # alias: last 6.x (6.6.510.37), the usual fallback
scoop install gesu/Mi-Unlock-6.6.510.37-CN
scoop install gesu/Mi-Unlock-6.5              # alias: 6.5.406.31
scoop install gesu/Mi-Unlock-5.5              # alias: 5.5.224.55; all Mi Unlock packages can sit side by side
scoop install gesu/MiCommunityTool       # miapply; from PyPI with uv, needs internet
scoop install gesu/MiFlash-2020             # last official build, 2020.3.14
scoop install gesu/MiFlash-2022        # newest build, from a fan site; both can be installed
scoop install gesu/MiFlash             # alias of MiFlash-2022
scoop install gesu/MiTool                # mitool; from PyPI with uv, needs internet
scoop install gesu/MiUnlockTool          # miunlock; from PyPI with uv, needs internet
scoop install gesu/MTKClient           # latest release; builds with uv, needs internet
scoop install gesu/MTKClient-Git       # upstream main; install one of the two
scoop install gesu/mtk_uartboot
scoop install gesu/Penumbra              # antumbra, MediaTek; USB through MediaTek VCOM or Zadig
scoop install gesu/platform-tools      # adb and fastboot; conflicts with main/adb
scoop install gesu/QDL                 # EDL; USB through the Qualcomm driver or Zadig
scoop install gesu/UAD-ng              # installs gesu/platform-tools for adb
scoop install gesu/XiaoMiTool-V2       # abandoned upstream, last release 2020
```

### Communication

#### Chat and video calls

| Package | Upstream | About |
|---|---|---|
| [`Halloy`](docs/packages/halloy.md) | [halloy.chat](https://halloy.chat) ([squidowl/halloy](https://github.com/squidowl/halloy), GPL-3.0) | IRC client; history and config kept across updates |
| [`Kontur-Talk`](docs/packages/kontur-talk.md) | [kontur.ru/talk](https://kontur.ru/talk) (SKB Kontur, proprietary) | Video meetings, webinars, team chats and whiteboards (*Толк*); sign-in kept in `%APPDATA%` |
| [`Microsoft-Teams`](docs/packages/microsoft-teams.md) | [microsoft.com/microsoft-teams](https://www.microsoft.com/microsoft-teams/download-app) (Microsoft, proprietary) | New Teams (MSIX) for the current user, no admin; self-updating copies taken over, never downgraded |
| [`Microsoft-Teams-Provisioned`](docs/packages/microsoft-teams-provisioned.md) | [microsoft.com/microsoft-teams](https://www.microsoft.com/microsoft-teams/download-app) (Microsoft, proprietary) | New Teams provisioned for every user with Microsoft's `teamsbootstrapper.exe` (global); only one of Microsoft-Teams and Microsoft-Teams-Provisioned |
| [`TrueConf`](docs/packages/trueconf.md) | [trueconf.com](https://trueconf.com/downloads/windows.html) (TrueConf, proprietary) | Video conferencing client; Russian (potentially, and surely, government and private corporate spy) software. I had never heard of this program until she asked me to install it for work, when this year, for the first time in my life, after so many years of talking, friendship, love and literally growing up together since we were kids at school, she asked me to fix her computer. That is exactly why I, with pride, confusion and unbearable pain, dedicate this package manifest to my beloved, who either doesn't care about me or really is so busy that she can't answer me more often than once every six months. Please make it stop. |

```powershell
scoop install gesu/Halloy        # IRC client
scoop install gesu/Kontur-Talk   # Video meetings, chats, whiteboards
scoop install gesu/Microsoft-Teams                 # Current user
scoop install -g gesu/Microsoft-Teams-Provisioned  # Every user, elevated shell
scoop install gesu/TrueConf
```

#### P2P

| Package | Upstream | About |
|---|---|---|
| [`Tixati`](docs/packages/tixati.md) | [tixati.com](https://tixati.com) (Tixati Software, freeware) | BitTorrent client |
| [`Fopnu`](docs/packages/fopnu.md) | [fopnu.com](https://www.fopnu.com) (Tixati Software, freeware) | Decentralized file sharing from Tixati's author |
| [`DarkMX`](docs/packages/darkmx.md) | [darkmx.app](https://darkmx.app) (Tixati Software, freeware) | Anonymous file sharing and chat over Tor |
| [`WinMX`](docs/packages/winmx.md) | [WinMX Community Patch](https://patch.winmxconex.com) ([WinMXWorld](https://www.winmxworld.com)) | WinMX 3.54 with the community patch |
| [`MonoTorrent-Samples`](docs/packages/monotorrent-samples.md) | [alanmcgovern/monotorrent](https://github.com/alanmcgovern/monotorrent) (MIT) | MonoTorrent's console BitTorrent client, tracker and DHT samples, built at install time |
| [`LocalSend`](docs/packages/localsend.md) | [localsend.org](https://localsend.org/) ([localsend/localsend](https://github.com/localsend/localsend), Apache-2.0) | Send files and text to nearby devices over the LAN, an open-source AirDrop; portable, settings in persist |

```powershell
scoop install gesu/Tixati
scoop install gesu/Fopnu
scoop install gesu/DarkMX
scoop install gesu/WinMX   # setup wizard, elevated shell
scoop install gesu/MonoTorrent-Samples   # built at install; needs the .NET SDK (gesu/DotNet-SDK-10)
scoop install gesu/LocalSend   # conflicts with extras/localsend
```

### Network

#### Browsers

| Package | Upstream | About |
|---|---|---|
| [`Cromite`](docs/packages/cromite.md) | [cromite.org](https://www.cromite.org/) ([uazo/cromite](https://github.com/uazo/cromite), GPL-3.0) | Privacy-focused Chromium fork with ad blocking; profile kept across updates, links open in it |
| 📌 [`LibreWolf`](docs/packages/librewolf.md) | [librewolf.net](https://librewolf.net/) ([librewolf/bsys6](https://librewolf.dev/librewolf/bsys6), MPL-2.0) | Privacy-focused Firefox fork with uBlock Origin; x64 and ARM64, profile kept across updates, links open in it |
| [`Firefox`](docs/packages/firefox.md) | [mozilla.org](https://www.mozilla.org/firefox/) (MPL-2.0) | Mozilla's browser, English; profile in persist, copied from an installed Firefox; updater off; can register as a browser |
| [`Firefox-ESR`](docs/packages/firefox-esr.md) | [mozilla.org](https://www.mozilla.org/firefox/enterprise/) (MPL-2.0) | Firefox Extended Support Release, the same way |
| [`Firefox-Developer`](docs/packages/firefox-developer.md) | [mozilla.org](https://www.mozilla.org/firefox/developer/) (MPL-2.0) | Firefox Developer Edition, the same way |
| [`Firefox-Nightly`](docs/packages/firefox-nightly.md) | [mozilla.org](https://www.mozilla.org/firefox/channel/desktop/) (MPL-2.0) | Firefox Nightly, the same way |
| [`Google-Chrome`](docs/packages/google-chrome.md) | [google.com/chrome](https://www.google.com/chrome/) (freeware) | Google Chrome unpacked from the offline installer; profile in persist, copied from an installed Chrome (passwords and cookies may not carry over); can register as a browser |
| [`Google-Chrome-Beta`](docs/packages/google-chrome-beta.md) | [google.com/chrome/beta](https://www.google.com/chrome/beta/) (freeware) | Chrome Beta, the same way |
| [`Google-Chrome-Dev`](docs/packages/google-chrome-dev.md) | [google.com/chrome/dev](https://www.google.com/chrome/dev/) (freeware) | Chrome Dev, the same way |
| [`Google-Chrome-Canary`](docs/packages/google-chrome-canary.md) | [google.com/chrome/canary](https://www.google.com/chrome/canary/) (freeware) | Chrome Canary, the same way |
| [`Browsers-All`](docs/packages/browsers-all.md) | this bucket | Firefox, Google-Chrome, Cromite and LibreWolf at once |

```powershell
scoop install gesu/Cromite   # privacy-focused Chromium fork
scoop install gesu/LibreWolf # privacy-focused Firefox fork
scoop install gesu/Firefox              # same app name as extras/firefox
scoop install gesu/Firefox-ESR          # same app name as extras/firefox-esr
scoop install gesu/Firefox-Developer    # same app name as versions/firefox-developer
scoop install gesu/Firefox-Nightly      # same app name as versions/firefox-nightly
scoop install gesu/Google-Chrome        # copies an installed Chrome's profile
scoop install gesu/Google-Chrome-Beta
scoop install gesu/Google-Chrome-Dev
scoop install gesu/Google-Chrome-Canary
scoop install gesu/Browsers-All         # Firefox, Chrome, Cromite and LibreWolf
```

#### Proxies and VPN

| Package | Upstream | About |
|---|---|---|
| [`Privoxy`](docs/packages/privoxy.md) | [privoxy.org](https://www.privoxy.org) ([SourceForge](https://sourceforge.net/projects/ijbswa/files/Win32/)) | Filtering web proxy |
| [`Radmin-VPN`](docs/packages/radmin-vpn.md) | [radmin-vpn.com](https://www.radmin-vpn.com) (Famatech, freeware) | Virtual LAN over the internet |

```powershell
scoop install gesu/Privoxy
scoop install gesu/Radmin-VPN
```

#### Firewalls

Install one: two firewalls stack their rules, so a connection one allows can still be blocked by the other. Each package warns on install when it finds another.

| Package | Upstream | About |
|---|---|---|
| [`simplewall`](docs/packages/simplewall.md) | [henrypp/simplewall](https://github.com/henrypp/simplewall) | Small WFP firewall without a driver: rules per program, service and Store app; portable settings |
| [`simplewall-beta`](docs/packages/simplewall-beta.md) | [henrypp/simplewall](https://github.com/henrypp/simplewall) | simplewall's beta builds (3.9.x); only one of simplewall and simplewall-beta can be installed |
| [`Fort-Firewall`](docs/packages/fort-firewall.md) | [tnodir/fort](https://github.com/tnodir/fort) | Firewall with its own driver: program groups, Ask to Connect, speed limits, blocklists, DNS forwarder |
| [`Portmaster`](docs/packages/portmaster.md) | [safing.io](https://safing.io/) ([safing/portmaster](https://github.com/safing/portmaster)) | Application firewall with connection monitor, tracker blocking and secure DNS for every app |
| [`TinyWall`](docs/packages/tinywall.md) | [tinywall.pados.hu](https://tinywall.pados.hu/) ([pylorak/TinyWall](https://github.com/pylorak/TinyWall)) | Blocks every program you have not allowed, no pop-ups: exceptions from the tray, hosts blocklist, password lock |

```powershell
scoop install gesu/simplewall      # runs elevated (UAC prompt)
scoop install gesu/simplewall-beta # beta builds; instead of simplewall, not next to it
scoop install -g gesu/Fort-Firewall # global, elevated shell; needs Memory Integrity (HVCI) off
scoop install -g gesu/Portmaster    # global, elevated shell
scoop install -g gesu/TinyWall      # global, elevated shell
```

#### Censorship circumvention

For getting past the [GFW](https://enwp.org/Great_Firewall) and its imitators.

| Package | Upstream | About |
|---|---|---|
| [`RealiTLScanner`](docs/packages/realitlscanner.md) | [XTLS/RealiTLScanner](https://github.com/XTLS/RealiTLScanner) | Finds TLS 1.3 + HTTP/2 servers to use as Xray REALITY targets |
| [`RealiTLScanner-GUI`](docs/packages/realitlscanner-gui.md) | [EikeiDev/RealiTLScanner-GUI](https://github.com/EikeiDev/RealiTLScanner-GUI) | Windows interface for `RealiTLScanner`: live log, results table |
| [`3X-UI`](docs/packages/3x-ui.md) | [MHSanaei/3x-ui](https://github.com/MHSanaei/3x-ui) | Web panel for Xray-core; Xray, mtg-multi and geo files from their own packages |
| [`Xray-core`](docs/packages/xray-core.md) | [XTLS/Xray-core](https://github.com/XTLS/Xray-core) | Proxy core: VLESS, XTLS Vision, REALITY, VMess, Trojan, Shadowsocks |
| [`mtg-multi`](docs/packages/mtg-multi.md) | [mhsanaei/mtg-multi](https://github.com/mhsanaei/mtg-multi) | Telegram MTProto proxy with FakeTLS for many users |
| [`zapret-discord-youtube-1`](docs/packages/zapret-discord-youtube-1.md) | [Flowseal/zapret-discord-youtube](https://github.com/Flowseal/zapret-discord-youtube) | zapret strategies for Discord, YouTube and more, with a service manager; components from their own packages |
| [`zapret-discord-youtube`](docs/packages/zapret-discord-youtube.md)[`-2`](docs/packages/zapret-discord-youtube-2.md) | [Flowseal/zapret-discord-youtube](https://github.com/Flowseal/zapret-discord-youtube) | The 2.x line on zapret2 (`winws2`, strategies in Lua); not alongside the stable package; old name `zapret-discord-youtube-rc` |
| [`zapret`](docs/packages/zapret.md) | [bol-van/zapret](https://github.com/bol-van/zapret) | DPI circumvention engine `winws` (fake packets, splitting) through WinDivert |
| [`zapret2`](docs/packages/zapret2.md) | [bol-van/zapret2](https://github.com/bol-van/zapret2) | Next zapret: `winws2` with strategies in Lua |
| [`TG-WS-Proxy`](docs/packages/tg-ws-proxy.md) | [Flowseal/tg-ws-proxy](https://github.com/Flowseal/tg-ws-proxy) | Local MTProto proxy that tunnels Telegram Desktop over WebSocket |

```powershell
scoop install gesu/RealiTLScanner       # finds TLS targets for Xray REALITY
scoop install gesu/RealiTLScanner-GUI   # window for RealiTLScanner, .NET Desktop Runtime
scoop install gesu/3X-UI                # Xray panel; brings Xray-core, mtg-multi, geo files
scoop install gesu/Xray-core            # command xray; conflicts with main/xray
scoop install gesu/mtg-multi
scoop install -g gesu/zapret-discord-youtube-1   # global, elevated shell; 1.x, brings zapret, WinDivert, Cygwin-Runtime
scoop install -g gesu/zapret-discord-youtube     # alias of -2, the 2.x line; brings zapret2
scoop install -g gesu/zapret-discord-youtube-2   # the 2.x line itself
scoop install -g gesu/zapret                   # global, elevated shell; command winws
scoop install -g gesu/zapret2                  # global, elevated shell; command winws2
scoop install gesu/TG-WS-Proxy
```

#### Services

| Package | Upstream | About |
|---|---|---|
| [`NetTime`](docs/packages/nettime.md) | [timesynctool.com](https://www.timesynctool.com) ([SourceForge](https://sourceforge.net/projects/nettime/)) | SNTP time sync service |
| [`Tftpd64`](docs/packages/tftpd64.md) | [pjo2.github.io/tftpd64](https://pjo2.github.io/tftpd64/) ([PJO2/tftpd64](https://github.com/PJO2/tftpd64), Philippe Jounin) | TFTP, DHCP, DNS, SNTP and Syslog servers |
| [`Netinstall`](docs/packages/netinstall.md) | [mikrotik.com](https://mikrotik.com/download) (proprietary) | MikroTik's RouterOS reinstall tool over Ethernet (Etherboot) |
| [`IIS`](docs/packages/iis.md) | [Microsoft](https://learn.microsoft.com/iis/) (part of Windows) | Internet Information Services 10: turns on the web server, IIS Manager and common extras |
| [`Syncthing-Tray`](docs/packages/syncthing-tray.md) | [Martchus/syncthingtray](https://github.com/Martchus/syncthingtray) (GPL-2.0-or-later) | Tray icon, notifications and settings for Syncthing, with a built-in Syncthing; portable, settings kept across updates |

```powershell
scoop install -g gesu/NetTime   # global, from an elevated shell
scoop install gesu/Tftpd64
scoop install gesu/Netinstall      # run as administrator; RouterOS .npk files separately
scoop install -g gesu/IIS       # global, elevated shell; Windows feature
scoop install gesu/Syncthing-Tray   # conflicts with extras/syncthingtray
```

#### Terminals

| Package | Upstream | About |
|---|---|---|
| [`PuTTY`](docs/packages/putty.md) | [chiark.greenend.org.uk/~sgtatham/putty](https://www.chiark.greenend.org.uk/~sgtatham/putty/) (Simon Tatham) | SSH, Telnet and serial client |
| [`Windows-Terminal`](docs/packages/windows-terminal.md) | [microsoft/terminal](https://github.com/microsoft/terminal) (MIT) | Microsoft's tabbed terminal; portable mode, settings in persist, optional Explorer menu |
| [`Tabby`](docs/packages/tabby.md) | [tabby.sh](https://tabby.sh) ([Eugeny/tabby](https://github.com/Eugeny/tabby), MIT) | Terminal with SSH, SFTP and serial |
| [`FileZilla`](docs/packages/filezilla.md) | [filezilla-project.org](https://filezilla-project.org) (GPL-2.0-or-later) | FTP, FTPS and SFTP client; official installer from Chocolatey's package, portable settings |
| [`OpenSSH`](docs/packages/openssh.md) | [PowerShell/Win32-OpenSSH](https://github.com/PowerShell/Win32-OpenSSH) (Microsoft, SSH-OpenSSH) | OpenSSH client and key tools, newer than the one built into Windows; sshd on request |

```powershell
scoop install gesu/PuTTY
scoop install gesu/Windows-Terminal   # conflicts with extras/windows-terminal; needs VCRedist-14
scoop install gesu/Tabby
scoop install gesu/FileZilla  # conflicts with extras/filezilla
scoop install gesu/OpenSSH   # Windows' own OpenSSH Client comes first on the PATH while it is on
```

#### Remote desktop

| Package | Upstream | About |
|---|---|---|
| [`RustDesk`](docs/packages/rustdesk.md) | [rustdesk.com](https://rustdesk.com/) ([rustdesk/rustdesk](https://github.com/rustdesk/rustdesk), AGPL-3.0) | Remote desktop, portable: outgoing and attended incoming connections, no service |
| [`RustDesk-Service`](docs/packages/rustdesk-service.md) | [rustdesk.com](https://rustdesk.com/) ([rustdesk/rustdesk](https://github.com/rustdesk/rustdesk), AGPL-3.0) | RustDesk with its service for unattended access; only one of RustDesk and RustDesk-Service |
| [`RustDesk-Server`](docs/packages/rustdesk-server.md) | [rustdesk/rustdesk-server](https://github.com/rustdesk/rustdesk-server) (AGPL-3.0) | Self-hosted ID (hbbs) and relay (hbbr) servers for RustDesk clients |
| [`RustDesk-Server-Service`](docs/packages/rustdesk-server-service.md) | [rustdesk/rustdesk-server](https://github.com/rustdesk/rustdesk-server) (AGPL-3.0) | hbbs and hbbr as Windows services through Shawl (Local Service account); only one of RustDesk-Server and RustDesk-Server-Service |

```powershell
scoop install gesu/RustDesk
scoop install -g gesu/RustDesk-Service   # global, elevated shell; instead of RustDesk
scoop install gesu/RustDesk-Server
scoop install -g gesu/RustDesk-Server-Service   # global, elevated shell; instead of RustDesk-Server
```

#### CLI

| Package | Upstream | About |
|---|---|---|
| [`doggo`](docs/packages/doggo.md) | [mr-karan/doggo](https://github.com/mr-karan/doggo) | DNS client with readable output; DoT, DoH, DoQ, DNSCrypt |
| [`dnslookup`](docs/packages/dnslookup.md) | [ameshkov/dnslookup](https://github.com/ameshkov/dnslookup) | One DNS query over any protocol, including DoH, DoT, DoQ, DNSCrypt |
| [`q-DNS`](docs/packages/q-dns.md) | [natesales/q](https://github.com/natesales/q) | DNS client with DoT, DoH, DoQ, ODoH and DNSCrypt (command `qdns`) |
| [`OpenSSL-Light`](docs/packages/openssl-light.md) | [slproweb.com](https://slproweb.com/products/Win32OpenSSL.html) (Shining Light Productions; OpenSSL, Apache-2.0) | The `openssl` command: keys, certificates, TLS checks |
| [`Mono.Nat`](docs/packages/mono.nat.md) | [alanmcgovern/Mono.Nat](https://github.com/alanmcgovern/Mono.Nat) (MIT) | Finds UPnP and NAT-PMP routers and tests a port mapping; sample of the library, built at install time |

```powershell
scoop install gesu/doggo
scoop install gesu/dnslookup
scoop install gesu/q-DNS           # command qdns, not q
scoop install gesu/OpenSSL-Light   # conflicts with main/openssl*
scoop install gesu/Mono.Nat   # built at install; needs the .NET SDK (gesu/DotNet-SDK-10); maps a test port
```

#### Scanning and capture

| Package | Upstream | About |
|---|---|---|
| [`Nmap`](docs/packages/nmap.md) | [nmap.org](https://nmap.org) | Network scanner with the Zenmap GUI, Ncat, Nping and Ndiff |
| [`Wireshark`](docs/packages/wireshark.md) | [wireshark.org](https://www.wireshark.org) | Protocol analyzer with TShark and the other command-line tools; settings in persist |

```powershell
scoop install gesu/Nmap        # conflicts with main/nmap; capturing needs gesu/Npcap
scoop install gesu/Wireshark   # conflicts with extras/wireshark; capturing needs gesu/Npcap
```

### Security

| Package | Upstream | About |
|---|---|---|
| [`KeePassXC`](docs/packages/keepassxc.md) | [keepassxc.org](https://keepassxc.org/) ([keepassxreboot/keepassxc](https://github.com/keepassxreboot/keepassxc), GPL-2.0 or GPL-3.0) | Password manager for KeePass databases: browser integration, SSH agent, TOTP, passkeys; portable, settings in persist |
| [`KeePassXC-Beta`](docs/packages/keepassxc-beta.md) | [keepassxreboot/keepassxc](https://github.com/keepassxreboot/keepassxc) | KeePassXC's beta builds (newest release, beta or stable); only one of KeePassXC and KeePassXC-Beta can be installed |
| [`KeePass`](docs/packages/keepass.md) | [keepass.info](https://keepass.info/) (Dominik Reichl, GPL-2.0 or later) | KeePass Password Safe 2, the original KeePass, for its plugins (KeeAgent for SSH); `KeePassXC` is the default |
| [`YubiKey-Manager`](docs/packages/yubikey-manager.md) | [Yubico/yubikey-manager](https://github.com/Yubico/yubikey-manager) (BSD-2-Clause) | YubiKey Manager CLI (`ykman`): FIDO2 PIN and passkeys, OATH, PIV, OpenPGP, OTP |

```powershell
scoop install gesu/KeePassXC   # needs the Visual C++ runtime: scoop install -g gesu/VCRedist-14
scoop install gesu/KeePassXC-Beta   # instead of KeePassXC
scoop install gesu/KeePass   # for plugins; KeePassXC is the default
scoop install gesu/YubiKey-Manager   # ykman; FIDO commands need an elevated console
```

### Documents

| Package | Upstream | About |
|---|---|---|
| [`SumatraPDF`](docs/packages/sumatrapdf.md) | [sumatrapdfreader.org](https://www.sumatrapdfreader.org/free-pdf-reader) ([sumatrapdfreader/sumatrapdf](https://github.com/sumatrapdfreader/sumatrapdf)) | Small, fast PDF, eBook, comic book and DjVu reader; portable, settings in persist |
| [`Notepad3`](docs/packages/notepad3.md) | [rizonesoft.com](https://www.rizonesoft.com/downloads/notepad3/) ([rizonesoft/Notepad3](https://github.com/rizonesoft/Notepad3), BSD-3-Clause) | Notepad-like text editor with syntax highlighting, MiniPath and grepWin; portable, settings in persist, optional "Open with", context menu and Notepad replacement |
| [`NotepadPP`](docs/packages/notepadpp.md) | [notepad-plus-plus.org](https://notepad-plus-plus.org) ([notepad-plus-plus/notepad-plus-plus](https://github.com/notepad-plus-plus/notepad-plus-plus), GPL-3.0 or later) | Notepad++, source code editor with syntax highlighting, macros and plugins; portable, settings and plugins in persist |
| [`Twine`](docs/packages/twine.md)[`-2`](docs/packages/twine-2.md) | [twinery.org](https://twinery.org) ([klembot/twinejs](https://github.com/klembot/twinejs), GPL-3.0) | Twine 2, editor for interactive, nonlinear stories published as HTML |
| [`Twine-1`](docs/packages/twine-1.md) | [tweecode/twine](https://github.com/tweecode/twine) (GPL-3.0) | Twine 1, the classic desktop Twine for .tws stories (no longer developed); needs the Visual C++ 2008 runtime |

```powershell
scoop install gesu/SumatraPDF   # conflicts with extras/sumatrapdf; optional file associations
scoop install gesu/Notepad3     # conflicts with extras/notepad3; optional "Open with", context menu, Notepad replacement
scoop install gesu/NotepadPP    # conflicts with extras/notepadplusplus
scoop install gesu/Twine-2        # conflicts with extras/twine; stories stay in Documents\Twine
scoop install gesu/Twine    # alias of Twine-2
scoop install gesu/Twine-1      # needs the Visual C++ 2008 runtime: scoop install -g gesu/VCRedist-9
```

### Media

| Package | Upstream | About |
|---|---|---|
| [`FFmpeg-yt-dlp`](docs/packages/ffmpeg-yt-dlp.md) | [yt-dlp/FFmpeg-Builds](https://github.com/yt-dlp/FFmpeg-Builds) (GPL) | FFmpeg (ffmpeg, ffprobe, ffplay) built by the yt-dlp team, daily builds of master, shared libraries |
| [`FastStone-Image-Viewer`](docs/packages/faststone-image-viewer.md) | [faststone.org](https://www.faststone.org/FSViewerDetail.htm) (freeware for personal and educational use) | Fast image browser, viewer and batch converter; portable, settings in persist |
| [`Paint.NET`](docs/packages/paint.net.md)[`-5`](docs/packages/paint.net-5.md) | [getpaint.net](https://www.getpaint.net) (freeware) | Image and photo editor with layers, effects and plugins; portable, settings and plugins in persist; Windows 10+ |
| [`Paint.NET-3`](docs/packages/paint.net-3.md) | [getpaint.net](https://www.getpaint.net) (freeware) | Paint.NET 3.5.11, the last version for Windows XP and Vista; needs .NET 3.5 SP1 and VC++ 2008 |
| [`mpv`](docs/packages/mpv.md) | [mpv-player/mpv](https://github.com/mpv-player/mpv) ([mpv.io](https://mpv.io), GPL-2.0-or-later) | Media player for the command line with a minimal on-screen controller; official Windows builds, plays URLs through yt-dlp |
| [`mpv-chapterskip`](docs/packages/mpv-chapterskip.md) | [po5/chapterskip](https://github.com/po5/chapterskip) (no license) | mpv script that skips chapters by title; set up to skip the SponsorBlock chapters yt-dlp marks |
| [`Ruffle`](docs/packages/ruffle.md) | [ruffle.rs](https://ruffle.rs/) ([ruffle-rs/ruffle](https://github.com/ruffle-rs/ruffle), MIT or Apache-2.0) | Flash Player emulator: plays SWF files and Flash games |
| [`SunVox`](docs/packages/sunvox.md) | [warmplace.ru](https://warmplace.ru/soft/sunvox/) (freeware) | Modular synthesizer and tracker with instruments and example songs; portable, settings in persist |
| [`yt-dlp`](docs/packages/yt-dlp.md) | [yt-dlp/yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense) | Downloads video and audio from YouTube and thousands of other sites; stable releases, installs Deno |
| [`yt-dlp-nightly`](docs/packages/yt-dlp-nightly.md) | [yt-dlp/yt-dlp-nightly-builds](https://github.com/yt-dlp/yt-dlp-nightly-builds) (Unlicense) | yt-dlp nightly builds, upstream's recommendation for regular users; fixes arrive sooner |

```powershell
scoop install gesu/FFmpeg-yt-dlp    # conflicts with other ffmpeg packages
scoop install gesu/FastStone-Image-Viewer
scoop install gesu/Paint.NET-5   # conflicts with extras/paint.net; Windows 10 or later
scoop install gesu/Paint.NET    # alias of Paint.NET-5
scoop install gesu/Paint.NET-3 # legacy, for XP and Vista; needs .NET 3.5 SP1 and VC++ 2008
scoop install gesu/mpv              # conflicts with extras/mpv; settings in portable_config
scoop install gesu/mpv-chapterskip  # installs gesu/mpv; skips SponsorBlock chapters
scoop install gesu/Ruffle   # conflicts with versions/ruffle-nightly
scoop install gesu/SunVox
scoop install gesu/yt-dlp           # stable; install one of the two; installs gesu/Deno
scoop install gesu/yt-dlp-nightly   # nightly; install one of the two; installs gesu/Deno
```

### Desktop tools

| Package | Upstream | About |
|---|---|---|
| 📌 [`ShareX`](docs/packages/sharex.md) | [getsharex.com](https://getsharex.com/) ([ShareX/ShareX](https://github.com/ShareX/ShareX), GPL-3.0 or later) | Screen capture, recording, OCR and uploads with hotkeys and workflows; portable, data in persist, imports a standalone copy's settings |
| [`Claude-Desktop`](docs/packages/claude-desktop.md) | [claude.com/download](https://claude.com/download) (Anthropic, proprietary) | Claude app for Windows, official MSIX for all users (Cowork included) |
| [`OpenClaw`](docs/packages/openclaw.md) | [openclaw/openclaw](https://github.com/openclaw/openclaw) ([openclaw.ai](https://openclaw.ai), MIT) | Self-hosted AI assistant through your chat apps: the CLI, from npm (since 11 Dec 2026 without the Gateway) |
| [`OpenClaw-Gateway`](docs/packages/openclaw-gateway.md) | [openclaw/openclaw](https://github.com/openclaw/openclaw) (MIT) | The OpenClaw Gateway as a Scheduled Task; sets up the service of OpenClaw |
| [`OpenClaw-Dashboard`](docs/packages/openclaw-dashboard.md) | [openclaw/openclaw](https://github.com/openclaw/openclaw) (MIT) | Scoop Apps shortcut to the Gateway's web Control UI |
| [`OpenClaw-Hub`](docs/packages/openclaw-hub.md) | [openclaw/openclaw-windows-node](https://github.com/openclaw/openclaw-windows-node) (MIT) | OpenClaw's Windows tray app (OpenClaw Companion); official per-user setup |
| [`ClawHub`](docs/packages/clawhub.md) | [openclaw/clawhub](https://github.com/openclaw/clawhub) ([clawhub.ai](https://clawhub.ai), MIT) | CLI of ClawHub, the public skill and plugin registry for OpenClaw; from npm |
| [`Ollama`](docs/packages/ollama.md) | [ollama/ollama](https://github.com/ollama/ollama) ([ollama.com](https://ollama.com), MIT) | Runs large language models locally with an API; CLI and server, NVIDIA CUDA, Vulkan, CPU |
| [`Ollama-ROCm`](docs/packages/ollama-rocm.md) | [ollama/ollama](https://github.com/ollama/ollama) ([ollama.com](https://ollama.com), MIT) | Ollama plus upstream's ROCm libraries for AMD Radeon GPUs |
| [`Ollama-App`](docs/packages/ollama-app.md) | [ollama/ollama](https://github.com/ollama/ollama) ([ollama.com](https://ollama.com), MIT) | Ollama with its official tray app and chat window, unpacked from the setup |
| 📌 [`CopyQ`](docs/packages/copyq.md) | [hluk.github.io/CopyQ](https://hluk.github.io/CopyQ/) ([hluk/CopyQ](https://github.com/hluk/CopyQ), GPL-3.0 or later) | Clipboard manager with tabs, editable and searchable history and scripting (`copyq`); portable, history in persist |
| [`Win11-Toggle-Rounded-Corners`](docs/packages/win11-toggle-rounded-corners.md) | [rich-ayr/win11-toggle-rounded-corners](https://github.com/rich-ayr/win11-toggle-rounded-corners) (MIT) | Square (or smaller) window corners on Windows 11, re-applied at every logon by a scheduled task |
| [`7zip`](docs/packages/7zip.md) | [ip7z/7zip](https://github.com/ip7z/7zip) (LGPL-2.1-or-later, BSD, unRAR) | 7-Zip archiver, File Manager and Explorer menu; the name Scoop uses for its helper |
| [`DesktopOK`](docs/packages/desktopok.md) | [softwareok.com](https://www.softwareok.com/?seite=Freeware/DesktopOK) (freeware) | Saves and restores desktop icon positions per resolution; portable, layouts in persist |
| [`Everything`](docs/packages/everything.md) | [voidtools.com](https://www.voidtools.com) (freeware) | Instant file and folder name search; settings in %APPDATA%\Everything like the installer |
| 📌 [`Everything-beta`](docs/packages/everything-beta.md) | [voidtools.com](https://www.voidtools.com/everything-1.5/) (freeware) | Everything 1.5 beta: dark mode, preview, filters sidebar |
| [`BabelMap`](docs/packages/babelmap.md) | [babelstone.co.uk](https://www.babelstone.co.uk/Software/BabelMap.html) (Andrew West, freeware) | Unicode character map: every block, font coverage, Han lookups; portable |
| [`Character-Map-UWP`](docs/packages/character-map-uwp.md) | [character-map-uwp/Character-Map-UWP](https://github.com/character-map-uwp/Character-Map-UWP) (MIT), [Microsoft Store](https://apps.microsoft.com/detail/9wzdncrdxf41) | Modern character map and font viewer; Store app, per user |
| [`Windows-Calculator`](docs/packages/windows-calculator.md) | [microsoft/calculator](https://github.com/microsoft/calculator) (MIT), Microsoft Store | Windows' own Calculator, put back from the Store's delivery service with its frameworks; per user |
| [`Windows-Character-Map`](docs/packages/windows-character-map.md) | part of Windows (Microsoft) | Scoop Apps shortcut to the built-in Character Map (`charmap.exe`) |

```powershell
scoop install gesu/ShareX   # conflicts with extras/sharex; per user only
scoop install gesu/CopyQ    # conflicts with extras/copyq
scoop install gesu/7zip           # conflicts with main/7zip
scoop install gesu/DesktopOK
scoop install gesu/Win11-Toggle-Rounded-Corners   # UAC prompt for the logon task
scoop install gesu/Everything       # stable; install one of the two
scoop install gesu/Everything-beta  # 1.5 beta; install one of the two
scoop install -g gesu/Claude-Desktop   # global, elevated
scoop install gesu/OpenClaw       # needs Node.js 24.16+ or 26.1+: scoop install gesu/NodeJS-LTS
scoop install gesu/OpenClaw-Gateway  # the Gateway as a Scheduled Task; installs OpenClaw
scoop install gesu/OpenClaw-Dashboard  # shortcut to the Control UI
scoop install gesu/OpenClaw-Hub   # per user; runs the official setup
scoop install gesu/ClawHub        # needs Node.js 22.13+ or 24+
scoop install gesu/Ollama         # install one of the three; conflicts with main/ollama
scoop install gesu/Ollama-ROCm    # install one of the three; AMD Radeon with ROCm
scoop install gesu/Ollama-App     # install one of the three; tray app
scoop install gesu/BabelMap            # conflicts with extras/babelmap
scoop install gesu/Character-Map-UWP    # Store app, per user
scoop install gesu/Windows-Character-Map # shortcut to the built-in charmap.exe
scoop install gesu/Windows-Calculator   # Store app, per user
```

### OS maintenance

| Package | Upstream | About |
|---|---|---|
| 📌 [`Bulk-Crap-Uninstaller`](docs/packages/bulk-crap-uninstaller.md) | [BCUninstaller/Bulk-Crap-Uninstaller](https://github.com/BCUninstaller/Bulk-Crap-Uninstaller) | Bulk program uninstaller with leftover cleanup |
| [`OS-Debloater`](docs/packages/os-debloater.md) | This bucket | Removes optional Windows system apps that refuse a normal uninstall |
| [`UltraDefrag`](docs/packages/ultradefrag.md) | [SourceForge](https://sourceforge.net/projects/ultradefrag/) (GPL, last open source release) | Disk defragmenter, last open source release |
| [`JkDefrag`](docs/packages/jkdefrag.md) | [JkDefrag Portable](https://portableapps.com/apps/utilities/jkdefrag_portable) (PortableApps.com; JkDefrag by Jeroen Kessels) | Disk defragmenter and optimizer |
| [`gsudo`](docs/packages/gsudo.md) | [gerardog/gsudo](https://github.com/gerardog/gsudo) (MIT) | sudo for Windows: elevated commands and shells in the same console, credentials cache; `gsudo` only, no `sudo` alias |
| [`Total-Registry`](docs/packages/total-registry.md) | [zodiacon/TotalRegistry](https://github.com/zodiacon/TotalRegistry) | Registry editor to replace Regedit: real registry, Find All, undo |
| [`Sysinternals`](docs/packages/sysinternals.md) | [Microsoft](https://learn.microsoft.com/sysinternals/) | Process Explorer, Process Monitor, Autoruns, PsTools and the rest of the suite |
| [`WinDirStat`](docs/packages/windirstat.md) | [windirstat/windirstat](https://github.com/windirstat/windirstat) | Disk usage viewer with a treemap, portable settings |
| [`Regshot`](docs/packages/regshot.md) | [SourceForge](https://sourceforge.net/projects/regshot/) (GPL, last build 2015) | Registry and folder snapshots, compared before and after a change |
| [`System-Informer`](docs/packages/system-informer.md) | [winsiderss/systeminformer](https://github.com/winsiderss/systeminformer) | Process Explorer alternative (formerly Process Hacker), stable releases |
| [`System-Informer-Canary`](docs/packages/system-informer-canary.md) | [winsiderss/si-builds](https://github.com/winsiderss/si-builds) | System Informer canary (pre-release) builds |
| [`Shawl`](docs/packages/shawl.md) | [mtkennerly/shawl](https://github.com/mtkennerly/shawl) (MIT) | Runs any command as a Windows service; used by RustDesk-Server-Service |
| [`DismPP`](docs/packages/dismpp.md) | [Chuyu-Team/Dism-Multi-language](https://github.com/Chuyu-Team/Dism-Multi-language) (MIT) | Dism++: Windows cleanup, updates, drivers, apps and image backup over the component store; portable |
| [`Reset-Windows-Update-Tool`](docs/packages/reset-windows-update-tool.md)[`-11`](docs/packages/reset-windows-update-tool-11.md) | [ManuelGil/Reset-Windows-Update-Tool](https://github.com/ManuelGil/Reset-Windows-Update-Tool) (MIT, archived) | wureset: resets the Windows Update components, plus SFC, DISM and CHKDSK; compiled edition, portable; also `wureset`, `wureset-exe` |
| [`Reset-Windows-Update-Tool-10`](docs/packages/reset-windows-update-tool-10.md) | [wureset-tools/script-wureset](https://github.com/wureset-tools/script-wureset) (MIT) | The same tool as one batch file, English only; also `wureset-script` |
| [`Reset-Windows-Update-Tool-Lite`](docs/packages/reset-windows-update-tool-lite.md) | [wureset-tools/script-wureset-lite](https://github.com/wureset-tools/script-wureset-lite) (MIT) | Only the Windows Update components reset, no menu; asks before it starts; also `wureset-lite` |
| [`Reset-WSUS-Client-ID`](docs/packages/reset-wsus-client-id.md) | [wureset-tools/reset-wsus-client-id](https://github.com/wureset-tools/reset-wsus-client-id) (MIT) | New WSUS client ID for cloned PCs, plus a Windows Update reset; also `wureset-wsus` |
| [`Chocolatey`](docs/packages/chocolatey.md) | [chocolatey.org](https://chocolatey.org) ([chocolatey/choco](https://github.com/chocolatey/choco), Apache-2.0) | Chocolatey package manager, installed or updated in %ProgramData%\chocolatey |
| [`WinGet`](docs/packages/winget.md) | [microsoft/winget-cli](https://github.com/microsoft/winget-cli) (MIT) | Windows Package Manager: installs or updates App Installer, which provides winget |

```powershell
scoop install gesu/Bulk-Crap-Uninstaller   # runs elevated (UAC prompt)
scoop install gesu/OS-Debloater            # run os-debloater elevated; -WhatIf first
scoop install gesu/UltraDefrag             # runs elevated (UAC prompt)
scoop install gesu/JkDefrag                # runs elevated (UAC prompt)
scoop install gesu/Total-Registry
scoop install gesu/Sysinternals
scoop install gesu/WinDirStat
scoop install gesu/Regshot                # run elevated to see every change
scoop install gesu/System-Informer        # stable; install one of the two
scoop install gesu/System-Informer-Canary # canary; install one of the two
scoop install -g gesu/Shawl              # global for services
scoop install gesu/DismPP             # runs elevated (UAC prompt)
scoop install gesu/Reset-Windows-Update-Tool     # run as administrator
scoop install gesu/Reset-Windows-Update-Tool-10  # batch edition; run as administrator
scoop install gesu/Reset-Windows-Update-Tool-Lite  # reset only; run as administrator
scoop install gesu/Reset-WSUS-Client-ID       # WSUS clients only; run as administrator
scoop install -g gesu/Chocolatey         # global, elevated; leaves Chocolatey on uninstall
scoop install gesu/WinGet                # for your account; leaves App Installer on uninstall
scoop install gesu/gsudo                 # conflicts with main/gsudo; command gsudo, not sudo
```

### Hardware tools

| Package | Upstream | About |
|---|---|---|
| [`Victoria`](docs/packages/victoria.md) | [hdd.by](https://hdd.by/victoria/) (Sergei Kazanskij, freeware) | HDD and SSD diagnostics |
| [`Samsung-Magician`](docs/packages/samsung-magician.md) | [Samsung Semiconductor](https://semiconductor.samsung.com/consumer-storage/magician/) (freeware) | Management tool for Samsung SSDs |
| [`OCCT`](docs/packages/occt.md) | [ocbase.com](https://www.ocbase.com/occt-personal-use) (OCBASE, Personal edition) | Stability check and stress test tool |
| [`Ventoy`](docs/packages/ventoy.md) | [ventoy/Ventoy](https://github.com/ventoy/Ventoy) (GPL-3.0-or-later) | Multiboot USB stick: copy ISO, WIM, IMG and VHD files, pick one at boot; native x64/ARM64 build |

```powershell
scoop install gesu/Victoria   # runs elevated (UAC prompt)
scoop install gesu/Samsung-Magician
scoop install gesu/OCCT       # runs elevated (UAC prompt)
scoop install gesu/Ventoy     # conflicts with extras/ventoy; Ventoy2Disk runs elevated (UAC prompt)
```

### 3D printing

| Package | Upstream | About |
|---|---|---|
| [`PrusaSlicer`](docs/packages/prusaslicer.md) | [prusa3d/PrusaSlicer](https://github.com/prusa3d/PrusaSlicer) | Slicer for FDM and SLA printers, with a G-code viewer; settings kept across updates |
| [`Bambu-Studio`](docs/packages/bambu-studio.md) | [bambulab/BambuStudio](https://github.com/bambulab/BambuStudio) | Bambu Lab's slicer, a PrusaSlicer fork; portable |
| [`OrcaSlicer`](docs/packages/orcaslicer.md) | [OrcaSlicer/OrcaSlicer](https://github.com/OrcaSlicer/OrcaSlicer) | Slicer for many printer brands with calibration tests, a Bambu Studio fork; portable |

```powershell
scoop install gesu/PrusaSlicer       # conflicts with extras/prusaslicer
scoop install gesu/Bambu-Studio      # conflicts with extras/bambu-studio
scoop install gesu/OrcaSlicer        # conflicts with extras/orcaslicer
```

### Development

| Package | Upstream | About |
|---|---|---|
| [`STM32CubeIDE`](docs/packages/stm32cubeide.md) | [st.com](https://www.st.com/en/development-tools/stm32cubeide.html) (STMicroelectronics, free, myST login to download) | Eclipse-based IDE for STM32 microcontrollers; installs from the zip you download yourself |
| [`Scratch`](docs/packages/scratch.md) | [scratch.mit.edu](https://scratch.mit.edu/download) (Scratch Foundation, AGPL-3.0) | Scratch 3 offline editor, the official desktop app; portable |
| [`TurboWarp`](docs/packages/turbowarp.md) | [TurboWarp/desktop](https://github.com/TurboWarp/desktop) (GPL-3.0) | Faster Scratch 3 editor with dark theme, addons and custom extensions; portable |
| [`Otto-Blockly`](docs/packages/otto-blockly.md) | [OttoDIY/blockly](https://github.com/OttoDIY/blockly) (GPL-2.0) | Block-based Arduino and MicroPython IDE for Otto DIY robots, with its own Arduino CLI; portable |
| [`Enjoy-Block`](docs/packages/enjoy-block.md) | [enjoy-robotics.ru](https://enjoy-robotics.ru/download) (Enjoy Robotics, a rebrand of [OttoDIY/blockly](https://github.com/OttoDIY/blockly), GPL-2.0) | Block-based Arduino and MicroPython IDE for Enjoy Robotics kits, with its own Arduino CLI; from Yandex Disk |
| [`libusb`](docs/packages/libusb.md) | [libusb.info](https://libusb.info) ([libusb/libusb](https://github.com/libusb/libusb), LGPL-2.1-or-later) | USB access library (header, DLL, libraries for Visual Studio and MinGW) with its tools listdevs, testlibusb, xusb, hotplugtest and fxload |
| [`Deno`](docs/packages/deno.md) | [denoland/deno](https://github.com/denoland/deno) ([deno.com](https://deno.com), MIT) | JavaScript and TypeScript runtime with built-in tools; yt-dlp's runtime for YouTube |
| [`NodeJS`](docs/packages/nodejs.md) | [nodejs.org](https://nodejs.org) ([nodejs/node](https://github.com/nodejs/node), MIT) | Node.js, npm and npx, newest stable line; global npm packages in %APPDATA%\npm |
| [`NodeJS-LTS`](docs/packages/nodejs-lts.md) | [nodejs.org](https://nodejs.org) ([nodejs/node](https://github.com/nodejs/node), MIT) | Node.js, npm and npx, newest LTS line; global npm packages in %APPDATA%\npm |
| [`Tweego`](docs/packages/tweego.md) | [motoslave.net/tweego](https://www.motoslave.net/tweego/) ([tmedwards/tweego](https://github.com/tmedwards/tweego), BSD-2-Clause) | Command-line compiler for Twine stories in Twee into playable HTML; your own story formats in persist |
| [`Extwee`](docs/packages/extwee.md) | [videlais/extwee](https://github.com/videlais/extwee) (MIT) | Twee 3 compiler and decompiler for Twine 2 and Twine 1 HTML; needs Node.js |
| [`Bun`](docs/packages/bun.md) | [oven-sh/bun](https://github.com/oven-sh/bun) ([bun.sh](https://bun.sh), MIT) | JavaScript runtime, package manager, bundler and test runner in one exe; global packages in %USERPROFILE%\.bun |
| [`Python`](docs/packages/python.md)[`-3`](docs/packages/python-3.md) | [python.org](https://www.python.org) (PSF-2.0) | Python 3 with pip, IDLE and the py launcher, official installer unpacked |
| [`Python-2`](docs/packages/python-2.md) | [python.org](https://www.python.org/downloads/release/python-2718/) (PSF-2.0) | Python 2.7.18 (end of life) for legacy code; python2 and pip2 only, beside Python 3 |
| [`Lua`](docs/packages/lua.md) | [lua.org](https://www.lua.org) (MIT), build from LuaBinaries | Lua 5.5: lua, luac, wlua, DLL and headers for C modules |
| [`PowerShell`](docs/packages/powershell.md) | [PowerShell/PowerShell](https://github.com/PowerShell/PowerShell) (MIT) | PowerShell 7 (pwsh), beside Windows PowerShell 5.1 |
| [`Rustup`](docs/packages/rustup.md) | [rustup.rs](https://rustup.rs) ([rust-lang/rustup](https://github.com/rust-lang/rustup), MIT or Apache-2.0) | Rust toolchain installer and manager: rustc and cargo in %USERPROFILE%\.cargo |
| [`vcpkg`](docs/packages/vcpkg.md) | [microsoft/vcpkg](https://github.com/microsoft/vcpkg) ([vcpkg.io](https://vcpkg.io), MIT) | C and C++ library manager with Visual Studio and CMake integration |
| [`Claude-Code`](docs/packages/claude-code.md) | [code.claude.com](https://code.claude.com) (Anthropic, proprietary) | Anthropic's agentic coding tool for the terminal; updated by Scoop |
| [`Cline`](docs/packages/cline.md) | [cline/cline](https://github.com/cline/cline) (Apache-2.0) | Cline CLI, AI coding agent for the terminal; native build from npm |
| [`Cline-Extension`](docs/packages/cline-extension.md) | [Open VSX](https://open-vsx.org/extension/saoudrizwan/claude-dev) (Apache-2.0) | Cline extension, installed into every VS Code-based editor on the PATH |
| [`Codex`](docs/packages/codex.md) | [openai/codex](https://github.com/openai/codex) (Apache-2.0) | OpenAI's Codex CLI, AI coding agent for the terminal |
| [`Codex-Desktop`](docs/packages/codex-desktop.md) | [developers.openai.com](https://developers.openai.com/codex/app/windows) (proprietary) | OpenAI's Codex desktop app, the Microsoft Store package, installed from Microsoft's Store delivery service |
| [`Cursor`](docs/packages/cursor.md) | [cursor.com](https://cursor.com/) (proprietary) | AI code editor based on VS Code; portable mode, settings and extensions in persist |
| [`Kilo-Code`](docs/packages/kilo-code.md) | [Kilo-Org/kilocode](https://github.com/Kilo-Org/kilocode) (MIT) | Kilo Code CLI, AI coding agent for the terminal; AVX2 or baseline build picked for the CPU |
| [`Kilo-Code-Extension`](docs/packages/kilo-code-extension.md) | [Open VSX](https://open-vsx.org/extension/kilocode/kilo-code) (MIT) | Kilo Code extension, installed into every VS Code-based editor on the PATH |
| [`opencode`](docs/packages/opencode.md) | [anomalyco/opencode](https://github.com/anomalyco/opencode) ([opencode.ai](https://opencode.ai), MIT) | Open source AI coding agent for the terminal; AVX2 or baseline build picked for the CPU |
| [`OpenCode-Desktop`](docs/packages/opencode-desktop.md) | [anomalyco/opencode](https://github.com/anomalyco/opencode) ([opencode.ai](https://opencode.ai), MIT) | Desktop app of opencode; unpacked from the installer, side by side with the CLI |
| [`Zed`](docs/packages/zed.md) | [zed-industries/zed](https://github.com/zed-industries/zed) ([zed.dev](https://zed.dev/), GPL-3.0-or-later) | Fast code editor in Rust with an agent panel; unpacked from the installer, no self-update needed |
| [`WSL`](docs/packages/wsl.md)[`-pre`](docs/packages/wsl-pre.md) | [microsoft/WSL](https://github.com/microsoft/WSL) (MIT) | Windows Subsystem for Linux from GitHub: stable or pre-release channel; official MSI, global; takes an existing WSL over |
| [`Git`](docs/packages/git.md) | [git-for-windows/git](https://github.com/git-for-windows/git) (GPL-2.0-only) | Git for Windows (PortableGit): git, Git Bash, Git GUI, Credential Manager |
| [`RenderDoc`](docs/packages/renderdoc.md) | [baldurk/renderdoc](https://github.com/baldurk/renderdoc) ([renderdoc.org](https://renderdoc.org), MIT) | Graphics debugger: frame capture for Vulkan, D3D11/12 and OpenGL; Vulkan capture layer registered |
| [`aria2`](docs/packages/aria2.md) | [aria2/aria2](https://github.com/aria2/aria2) (GPL-2.0-or-later) | Multi-connection downloader; Scoop's download helper |

```powershell
scoop install gesu/STM32CubeIDE   # download STM32CubeIDE-Win from st.com into Downloads first
scoop install gesu/Scratch       # conflicts with extras/scratch
scoop install gesu/TurboWarp
scoop install gesu/Otto-Blockly   # not with -g
scoop install gesu/Enjoy-Block    # about 700 MB from Yandex Disk; not with -g
scoop install gesu/libusb
scoop install gesu/Deno           # conflicts with main/deno; used by yt-dlp
scoop install gesu/NodeJS         # conflicts with main/nodejs; not with NodeJS-LTS installed
scoop install gesu/NodeJS-LTS     # conflicts with main/nodejs-lts; not with NodeJS installed
scoop install gesu/Tweego
scoop install gesu/Extwee         # needs Node.js: scoop install gesu/NodeJS-LTS
scoop install gesu/Bun            # conflicts with main/bun
scoop install gesu/Python-3       # not with main/python installed
scoop install gesu/Python         # alias of Python-3; conflicts with main/python
scoop install gesu/Python-2       # python2 and pip2; can sit beside Python
scoop install gesu/Lua          # conflicts with main/lua; Lua for Windows' lua.exe may come first on the PATH
scoop install gesu/PowerShell     # not with main/pwsh installed
scoop install gesu/Rustup         # conflicts with main/rustup; needs VS Build Tools for the msvc toolchain
scoop install gesu/vcpkg          # conflicts with main/vcpkg; Git recommended
scoop install gesu/Git            # conflicts with main/git
scoop install gesu/aria2           # conflicts with main/aria2; Scoop then downloads with it
scoop install gesu/Claude-Code     # conflicts with main/claude-code
scoop install gesu/Cline
scoop install gesu/Cline-Extension  # into VS Code, Cursor, VSCodium, Windsurf
scoop install gesu/Codex           # conflicts with main/codex
scoop install gesu/Codex-Desktop   # per user, the Store package
scoop install gesu/Cursor          # conflicts with extras/cursor
scoop install gesu/Kilo-Code
scoop install gesu/Kilo-Code-Extension
scoop install gesu/opencode        # conflicts with main/opencode
scoop install gesu/OpenCode-Desktop  # conflicts with extras/opencode-desktop
scoop install gesu/Zed             # conflicts with extras/zed
scoop install -g gesu/WSL          # global, elevated; or gesu/WSL-pre for pre-releases
scoop install gesu/RenderDoc      # conflicts with extras/renderdoc
```

### Reverse engineering

| Package | Upstream | About |
|---|---|---|
| [`Ghidra`](docs/packages/ghidra.md) | [NationalSecurityAgency/ghidra](https://github.com/NationalSecurityAgency/ghidra) | Reverse engineering framework |
| [`x64dbg`](docs/packages/x64dbg.md) | [x64dbg/x64dbg](https://github.com/x64dbg/x64dbg) | x64 and x32 debugger |
| 📌 [`x96dbg`](docs/packages/x96dbg.md) | see x64dbg | Alias of x64dbg under its launcher's name |
| [`Dependencies`](docs/packages/dependencies.md) | [lucasg/Dependencies](https://github.com/lucasg/Dependencies) (MIT) | Modern Dependency Walker: DLL load problems, API sets, WinSxS, .NET; GUI and CLI |
| [`Dependency-Walker`](docs/packages/dependency-walker.md) | [dependencywalker.com](https://www.dependencywalker.com/) (freeware) | Classic DLL dependency viewer (2006); right on XP and Vista, many false errors on Windows 7 and later |
| [`Explorer-Suite`](docs/packages/explorer-suite.md) | [ntcore.com](https://ntcore.com/explorer-suite/) (freeware) | CFF Explorer (PE and .NET editor), PE Detective, Signature Explorer, Task Explorer; portable, from NTCore's setup |
| [`ILSpy`](docs/packages/ilspy.md) | [icsharpcode/ILSpy](https://github.com/icsharpcode/ILSpy) (MIT) | .NET assembly browser and decompiler; needs .NET 10 |
| [`ILSpyCmd`](docs/packages/ilspycmd.md) | [icsharpcode/ILSpy](https://github.com/icsharpcode/ILSpy/tree/master/ICSharpCode.ILSpyCmd) (MIT) | ILSpy's command-line decompiler, native build from NuGet |
| [`dnSpyEx`](docs/packages/dnspyex.md) | [dnSpyEx/dnSpy](https://github.com/dnSpyEx/dnSpy) | .NET and Unity debugger, decompiler and assembly editor |

```powershell
scoop install gesu/Ghidra   # needs JDK 25
scoop install gesu/x64dbg
scoop install gesu/x96dbg   # alias of x64dbg
scoop install gesu/Dependencies   # conflicts with extras/dependencies; needs .NET Framework 4.6.2
scoop install gesu/Dependency-Walker   # for Windows 7 and later, prefer Dependencies
scoop install gesu/Explorer-Suite
scoop install gesu/ILSpy    # conflicts with extras/ilspy; needs .NET 10 (gesu/DotNet-Desktop-10)
scoop install gesu/ILSpyCmd # ilspycmd, native, no runtime needed
scoop install gesu/dnSpyEx
```

### Drivers

| Package | Upstream | About |
|---|---|---|
| [`Apple-Mobile-Drivers-Installer`](docs/packages/apple-mobile-drivers-installer.md) | [NelloKudo/Apple-Mobile-Drivers-Installer](https://github.com/NelloKudo/Apple-Mobile-Drivers-Installer) | Installs Apple USB and tethering drivers |
| [`Apple-Mobile-Device-Support`](docs/packages/apple-mobile-device-support.md) | [Apple](https://support.apple.com/106372) (from the iTunes installer) | Apple Mobile Device Support without iTunes |
| 📌 [`Android-Drivers-All`](docs/packages/android-drivers-all.md) | several vendors | Every Android USB driver below at once: Google, Samsung, Qualcomm EDL, MediaTek VCOM |
| [`Google-USB-Driver`](docs/packages/google-usb-driver.md) | [developer.android.com](https://developer.android.com/studio/run/win-usb) (Google, proprietary) | WinUSB driver for adb and fastboot |
| [`Qualcomm-QDLoader-Driver`](docs/packages/qualcomm-qdloader-driver.md) | Qualcomm (proprietary), from the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=Qualcomm%20Incorporated%20Ports%202.1.2.2) | Qualcomm USB serial driver: the QDLoader 9008 port for EDL flashing (QFIL, MiFlash, QDL) |
| [`Samsung-USB-Driver`](docs/packages/samsung-usb-driver.md) | Samsung (proprietary), from the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=SAMSUNG%20Electronics%20Co.,%20Ltd.%20USB%20Driver%20Update) | Samsung phones: ADB, Odin download mode, modem, MTP; WHQL |
| [`MediaTek-VCOM-Driver`](docs/packages/mediatek-vcom-driver.md) | MediaTek (proprietary), from the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=MediaTek%20PreLoader%20USB%20VCOM) | MediaTek BootROM, preloader and DA COM ports for SP Flash Tool; WHQL |
| [`WCH-CH341SER-Driver`](docs/packages/wch-ch341ser-driver.md) | WCH (proprietary), from the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=wch.cn%20Ports%203.9.2024.9) | CH340/CH341 USB-serial driver: Arduino clones, ESP8266/ESP32 boards, USB-UART adapters; WHQL |
| [`SiLabs-CP210x-Driver`](docs/packages/silabs-cp210x-driver.md) | Silicon Labs (proprietary), from the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=Silicon%20Laboratories%20Inc.%20Ports%20Driver%20Update%2011.5.0.417) | CP210x USB-serial (VCP) driver: ESP32 DevKits, NodeMCU, USB-UART adapters; WHQL |
| [`UsbDk`](docs/packages/usbdk.md) | [daynix/UsbDk](https://github.com/daynix/UsbDk) (Daynix / Red Hat, Apache-2.0) | USB filter driver, a libusb backend |
| [`Zadig`](docs/packages/zadig.md) | [zadig.akeo.ie](https://zadig.akeo.ie) ([pbatard/libwdi](https://github.com/pbatard/libwdi), Pete Batard) | Installs generic USB drivers (WinUSB, libusb) |
| [`DriverStore-Explorer`](docs/packages/driverstore-explorer.md) | [lostindark/DriverStoreExplorer](https://github.com/lostindark/DriverStoreExplorer) | Manages driver packages in the Windows driver store |
| [`Rapr`](docs/packages/rapr.md) | see DriverStore-Explorer | Alias of DriverStore-Explorer under its exe's name |
| [`WinDivert`](docs/packages/windivert.md) | [reqrypt.org/windivert](https://reqrypt.org/windivert.html) ([basil00/WinDivert](https://github.com/basil00/WinDivert), LGPL-3.0 or GPL-2.0) | Packet capture and diversion driver under zapret |
| [`WinDivert-hide`](docs/packages/windivert-hide.md) | [bol-van/zapret-win-bundle](https://github.com/bol-van/zapret-win-bundle/tree/master/windivert-hide) | WinDivert renamed to Monkey, hidden from name checks of anti-cheats |
| [`Npcap`](docs/packages/npcap.md) | [npcap.com](https://npcap.com) ([nmap/npcap](https://github.com/nmap/npcap), free edition) | Packet capture driver for Nmap and Wireshark; installer runs interactively |

```powershell
scoop install gesu/Apple-Mobile-Drivers-Installer
scoop install -g gesu/Apple-Mobile-Device-Support   # global, from an elevated shell
scoop install -g gesu/Android-Drivers-All      # global, elevated shell; every Android driver below
scoop install gesu/Google-USB-Driver                # driver, elevated shell
scoop install -g gesu/Qualcomm-QDLoader-Driver      # driver, global, elevated shell
scoop install -g gesu/Samsung-USB-Driver       # driver, global, elevated shell
scoop install -g gesu/MediaTek-VCOM-Driver     # driver, global, elevated shell
scoop install -g gesu/WCH-CH341SER-Driver      # driver, global, elevated shell
scoop install -g gesu/SiLabs-CP210x-Driver     # driver, global, elevated shell
scoop install gesu/UsbDk                            # driver, elevated shell
scoop install gesu/Zadig                            # asks for admin rights (UAC) on start
scoop install gesu/DriverStore-Explorer             # runs elevated (UAC prompt)
scoop install gesu/Rapr                             # alias of DriverStore-Explorer
scoop install -g gesu/WinDivert                      # global, elevated shell
scoop install -g gesu/WinDivert-hide                 # global; the zapret packages then use it
scoop install -g gesu/Npcap                          # global, elevated shell; its installer window opens
```

### Redistributables

#### .NET

[.NET](https://dotnet.microsoft.com) runtimes, one package per line, and .NET Framework 3.5 and 4.x.

| Package | Upstream | About |
|---|---|---|
| 📌 [`DotNet-All`](docs/packages/dotnet-all.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet) (MIT) | Every .NET runtime line below at once (2.0 to 11), through their packages |
| [`DotNet-Desktop`](docs/packages/dotnet-desktop.md)[`-11`](docs/packages/dotnet-desktop-11.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/11.0) (MIT) | .NET Desktop Runtime 11.0 (11.0.0, supported), installed only where Windows lacks it; also `DotNet`, the newest .NET line |
| [`DotNet-Desktop-10`](docs/packages/dotnet-desktop-10.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/10.0) (MIT) | .NET Desktop Runtime 10.0 (10.0.15, supported), installed only where Windows lacks it |
| [`DotNet-Desktop-9`](docs/packages/dotnet-desktop-9.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/9.0) (MIT) | .NET Desktop Runtime 9.0 (9.0.23, out of support), installed only where Windows lacks it |
| [`DotNet-Desktop-8`](docs/packages/dotnet-desktop-8.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/8.0) (MIT) | .NET Desktop Runtime 8.0 (8.0.34, out of support), installed only where Windows lacks it |
| [`DotNet-Desktop-7`](docs/packages/dotnet-desktop-7.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/7.0) (MIT) | .NET Desktop Runtime 7.0 (7.0.20, out of support), installed only where Windows lacks it |
| [`DotNet-Desktop-6`](docs/packages/dotnet-desktop-6.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/6.0) (MIT) | .NET Desktop Runtime 6.0 (6.0.36, out of support), installed only where Windows lacks it |
| [`DotNet-Desktop-5`](docs/packages/dotnet-desktop-5.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/5.0) (MIT) | .NET Desktop Runtime 5.0 (5.0.17, out of support), installed only where Windows lacks it |
| [`DotNet-Desktop-3`](docs/packages/dotnet-desktop-3.md)[`.1`](docs/packages/dotnet-desktop-3.1.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/3.1) (MIT) | .NET Core Desktop Runtime 3.1 (3.1.32, out of support), installed only where Windows lacks it |
| [`DotNet-Desktop-3.0`](docs/packages/dotnet-desktop-3.0.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/3.0) (MIT) | .NET Core Desktop Runtime 3.0 (3.0.3, out of support), installed only where Windows lacks it |
| [`DotNet-Runtime`](docs/packages/dotnet-runtime.md)[`-2`](docs/packages/dotnet-runtime-2.md)[`.2`](docs/packages/dotnet-runtime-2.2.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/2.2) (MIT) | .NET Core Runtime 2.2 (2.2.8, out of support), installed only where Windows lacks it |
| [`DotNet-Runtime-2.1`](docs/packages/dotnet-runtime-2.1.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/2.1) (MIT) | .NET Core Runtime 2.1 (2.1.30, out of support), installed only where Windows lacks it |
| [`DotNet-Runtime-2.0`](docs/packages/dotnet-runtime-2.0.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/2.0) (MIT) | .NET Core Runtime 2.0 (2.0.9, out of support), installed only where Windows lacks it |
| 📌 [`DotNet-AspNetCore-All`](docs/packages/dotnet-aspnetcore-all.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet) (MIT) | Every ASP.NET Core Hosting Bundle below at once (2.0 to 11) |
| [`DotNet-AspNetCore`](docs/packages/dotnet-aspnetcore.md)[`-11`](docs/packages/dotnet-aspnetcore-11.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/11.0) (MIT) | ASP.NET Core 11.0 Hosting Bundle (11.0.0, supported): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-10`](docs/packages/dotnet-aspnetcore-10.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/10.0) (MIT) | ASP.NET Core 10.0 Hosting Bundle (10.0.15, supported): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-9`](docs/packages/dotnet-aspnetcore-9.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/9.0) (MIT) | ASP.NET Core 9.0 Hosting Bundle (9.0.23, out of support): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-8`](docs/packages/dotnet-aspnetcore-8.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/8.0) (MIT) | ASP.NET Core 8.0 Hosting Bundle (8.0.34, out of support): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-7`](docs/packages/dotnet-aspnetcore-7.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/7.0) (MIT) | ASP.NET Core 7.0 Hosting Bundle (7.0.20, out of support): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-6`](docs/packages/dotnet-aspnetcore-6.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/6.0) (MIT) | ASP.NET Core 6.0 Hosting Bundle (6.0.36, out of support): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-5`](docs/packages/dotnet-aspnetcore-5.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/5.0) (MIT) | ASP.NET Core 5.0 Hosting Bundle (5.0.17, out of support): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-3`](docs/packages/dotnet-aspnetcore-3.md)[`.1`](docs/packages/dotnet-aspnetcore-3.1.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/3.1) (MIT) | ASP.NET Core 3.1 Hosting Bundle (3.1.32, out of support): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-3.0`](docs/packages/dotnet-aspnetcore-3.0.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/3.0) (MIT) | ASP.NET Core 3.0 Hosting Bundle (3.0.3, out of support): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-2`](docs/packages/dotnet-aspnetcore-2.md)[`.2`](docs/packages/dotnet-aspnetcore-2.2.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/2.2) (MIT) | ASP.NET Core 2.2 Hosting Bundle (2.2.8, out of support): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-2.1`](docs/packages/dotnet-aspnetcore-2.1.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/2.1) (MIT) | ASP.NET Core 2.1 Hosting Bundle (2.1.30, out of support): runtimes and the IIS module, installed only where Windows lacks them |
| [`DotNet-AspNetCore-2.0`](docs/packages/dotnet-aspnetcore-2.0.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/2.0) (MIT) | ASP.NET Core 2.0 Hosting Bundle (2.0.9, out of support): runtimes and the IIS module, installed only where Windows lacks them |
| 📌 [`NetFx-All`](docs/packages/netfx-all.md) | [Microsoft](https://learn.microsoft.com/dotnet/framework/install/) (proprietary) | Every .NET Framework current Windows runs: 3.5 SP1 and the newest 4.x |
| [`NetFx`](docs/packages/netfx.md)[`-4`](docs/packages/netfx-4.md) | [Microsoft](https://dotnet.microsoft.com/download/dotnet-framework) (proprietary) | Newest .NET Framework 4.x runtime (4.8.1), installed only where Windows lacks it |
| [`NetFx-3`](docs/packages/netfx-3.md)[`.5`](docs/packages/netfx-3.5.md) | [Microsoft](https://learn.microsoft.com/dotnet/framework/install/dotnet-35-windows) (proprietary) | .NET Framework 3.5 SP1 (with 2.0 and 3.0): turns on the Windows feature |
| [`AspNet`](docs/packages/aspnet.md)[`-4`](docs/packages/aspnet-4.md) | [Microsoft](https://learn.microsoft.com/aspnet/overview) (part of Windows) | ASP.NET 4.8 for IIS: turns on the Windows features; installs IIS; old name `AspNet-4.8` |

```powershell
scoop install -g gesu/DotNet-All             # global, elevated shell; every .NET line below
scoop install -g gesu/DotNet                 # global, elevated shell; alias of the newest line
scoop install -g gesu/DotNet-Desktop-11
scoop install -g gesu/DotNet-Desktop-10
scoop install -g gesu/DotNet-Desktop-9
scoop install -g gesu/DotNet-Desktop-8
scoop install -g gesu/DotNet-Desktop-7
scoop install -g gesu/DotNet-Desktop-6
scoop install -g gesu/DotNet-Desktop-5
scoop install -g gesu/DotNet-Desktop-3.1
scoop install -g gesu/DotNet-Desktop-3.0
scoop install -g gesu/DotNet-Runtime-2.2
scoop install -g gesu/DotNet-Runtime     # alias of DotNet-Runtime-2.2
scoop install -g gesu/DotNet-Runtime-2.1
scoop install -g gesu/DotNet-Runtime-2.0
scoop install -g gesu/DotNet-AspNetCore-All  # global, elevated shell; every Hosting Bundle
scoop install -g gesu/DotNet-AspNetCore      # global, elevated shell; alias of the newest Hosting Bundle
scoop install -g gesu/DotNet-AspNetCore-11
scoop install -g gesu/DotNet-AspNetCore-10
scoop install -g gesu/DotNet-AspNetCore-9
scoop install -g gesu/DotNet-AspNetCore-8
scoop install -g gesu/DotNet-AspNetCore-7
scoop install -g gesu/DotNet-AspNetCore-6
scoop install -g gesu/DotNet-AspNetCore-5
scoop install -g gesu/DotNet-AspNetCore-3.1
scoop install -g gesu/DotNet-AspNetCore-3.0
scoop install -g gesu/DotNet-AspNetCore-2.2
scoop install -g gesu/DotNet-AspNetCore-2.1
scoop install -g gesu/DotNet-AspNetCore-2.0
scoop install -g gesu/NetFx-All              # global, elevated shell; 3.5 and 4.x
scoop install -g gesu/NetFx                  # global, elevated shell; alias of NetFx-4
scoop install -g gesu/NetFx-4                # global, elevated shell; for CKAN-NetFx on older Windows
scoop install -g gesu/NetFx-3                # global, elevated shell; alias of NetFx-3.5
scoop install -g gesu/NetFx-3.5              # global, elevated shell; Windows feature, from Windows Update
scoop install -g gesu/AspNet-4             # global, elevated shell; Windows feature, installs IIS
```

#### Visual C++

Visual C++ Redistributables, one package per version, and abbodi1406's unofficial all-in-one repack.

| Package | Upstream | About |
|---|---|---|
| 📌 [`VCRedist-All`](docs/packages/vcredist-all.md) | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist) (proprietary) | Every Visual C++ runtime below at once (2002 to v14), through their packages |
| [`VCRedist`](docs/packages/vcredist.md)[`-14`](docs/packages/vcredist-14.md) | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist) (proprietary) | Visual C++ v14 runtime (2015 to 2026), installed only where Windows lacks this version; for KeePassXC; not with extras/vcredist |
| [`VCRedist-12`](docs/packages/vcredist-12.md) | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist) (proprietary) | Visual C++ 2013 runtime (12.0, last standalone installer), installed only where Windows lacks it; old name `VCRedist-2013` |
| [`VCRedist-11`](docs/packages/vcredist-11.md) | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist) (proprietary) | Visual C++ 2012 Update 4 runtime (11.0, last standalone installer), installed only where Windows lacks it; old name `VCRedist-2012` |
| [`VCRedist-10`](docs/packages/vcredist-10.md) | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist) (proprietary) | Visual C++ 2010 SP1 runtime (10.0, last standalone installer), installed only where Windows lacks it; old name `VCRedist-2010` |
| [`VCRedist-9`](docs/packages/vcredist-9.md) | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist#visual-studio-2008-vc-90-sp1-no-longer-supported) (proprietary) | Visual C++ 2008 SP1 runtime (9.0, last standalone installer), installed only where Windows lacks it; for Twine-1; old name `VCRedist-2008` |
| [`VCRedist-8`](docs/packages/vcredist-8.md) | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist) (proprietary) | Visual C++ 2005 SP1 runtime (8.0, last standalone installer), installed only where Windows lacks it; old name `VCRedist-2005` |
| [`VCRedist-7`](docs/packages/vcredist-7.md)[`.1`](docs/packages/vcredist-7.1.md) | Microsoft (proprietary), from Microsoft-signed installers | Visual C++ .NET 2003 runtime (7.1): msvcr71, msvcp71, MFC and ATL, x86; Microsoft never shipped a standalone installer |
| [`VCRedist-7.0`](docs/packages/vcredist-7.0.md) | Microsoft (proprietary), from Microsoft-signed installers | Visual C++ .NET 2002 runtime (7.0): msvcr70, msvcp70, MFC and ATL, x86 |
| [`VCRedist-AIO`](docs/packages/vcredist-aio.md) | [abbodi1406/vcredist](https://github.com/abbodi1406/vcredist) (Unlicense) | Unofficial all-in-one repack: every Visual C++ runtime in its newest build, VSTOR and VB runtimes; not with VCRedist-* |

```powershell
scoop install -g gesu/VCRedist-All   # global, elevated shell; every runtime below
scoop install -g gesu/VCRedist       # global, elevated shell; alias of VCRedist-14
scoop install -g gesu/VCRedist-14    # global, elevated shell; for KeePassXC
scoop install -g gesu/VCRedist-12  # global, elevated shell
scoop install -g gesu/VCRedist-11  # global, elevated shell
scoop install -g gesu/VCRedist-10  # global, elevated shell
scoop install -g gesu/VCRedist-9  # global, elevated shell; for Twine-1
scoop install -g gesu/VCRedist-8  # global, elevated shell
scoop install -g gesu/VCRedist-7   # global, elevated shell; alias of VCRedist-7.1
scoop install -g gesu/VCRedist-7.0 # global, elevated shell
scoop install -g gesu/VCRedist-AIO   # global, elevated shell; unofficial, newest builds; not with VCRedist-*
```

#### Other

Every other runtime; [`Runtimes-All`](docs/packages/runtimes-all.md) installs all the official Microsoft ones of this section at once, [`Runtimes-Current`](docs/packages/runtimes-current.md) only the newest supported ones.

| Package | Upstream | About |
|---|---|---|
| 📌 [`Runtimes-All`](docs/packages/runtimes-all.md) | Microsoft (proprietary) | Every runtime below at once: VCRedist-All, DotNet-All, NetFx-All, XNA-All, DirectX-June2010, VSTOR-4 |
| [`Runtimes-Current`](docs/packages/runtimes-current.md) | Microsoft (proprietary) | Only the newest supported runtimes: VCRedist, DotNet and NetFx (aliases) |
| 📌 [`XNA-All`](docs/packages/xna-all.md) | Microsoft (proprietary) | Every XNA Framework runtime below at once (3.0, 3.1, 4.0 Refresh) |
| [`XNA`](docs/packages/xna.md)[`-4`](docs/packages/xna-4.md) | [Microsoft](https://www.microsoft.com/download/details.aspx?id=27598) (proprietary) | XNA Framework 4.0 Refresh, for XNA games |
| [`XNA-3`](docs/packages/xna-3.md)[`.1`](docs/packages/xna-3.1.md) | [Microsoft](https://www.microsoft.com/download/details.aspx?id=15163) (proprietary) | XNA Framework 3.1, for XNA 3.1 games |
| [`XNA-3.0`](docs/packages/xna-3.0.md) | [Microsoft](https://www.microsoft.com/download/details.aspx?id=22588) (proprietary) | XNA Framework 3.0, for XNA 3.0 games |
| 📌 [`PhysX-All`](docs/packages/physx-all.md) | [NVIDIA](https://www.nvidia.com/en-us/drivers/physx-system-software/) (proprietary) | PhysX and PhysX-Legacy at once |
| 📌 [`PhysX`](docs/packages/physx.md) | [NVIDIA](https://www.nvidia.com/en-us/drivers/physx-system-software/) (proprietary) | NVIDIA PhysX System Software, for PhysX games (SDK 2.7.1 and later) |
| [`PhysX-Legacy`](docs/packages/physx-legacy.md) | [NVIDIA](https://www.nvidia.com/en-us/drivers/physx/9_13_0604/physx-9-13-0604-legacy-driver/) (proprietary) | PhysX runtimes for games from 2007 and earlier |
| [`DirectX-June2010`](docs/packages/directx-june2010.md) | [Microsoft](https://www.microsoft.com/download/details.aspx?id=8109) (proprietary) | Legacy DirectX extras for older games (D3DX, XInput 1.3, XAudio 2.7) |
| [`VSTOR`](docs/packages/vstor.md)[`-4`](docs/packages/vstor-4.md) | [Microsoft](https://learn.microsoft.com/visualstudio/vsto/visual-studio-tools-for-office-runtime) (proprietary) | Visual Studio Tools for Office runtime, for Office add-ins; old name `VSTOR-2010` |
| [`OpenAL`](docs/packages/openal.md) | [openal.org](https://www.openal.org/downloads/) (Creative Labs, freeware) | OpenAL 1.1 runtime (router `OpenAL32.dll`, last release), installed only where Windows lacks it; for games
| [`OpenAL-Soft`](docs/packages/openal-soft.md) | [kcat/openal-soft](https://github.com/kcat/openal-soft) (LGPL-2.0 or later) | Software OpenAL with HRTF and surround, added to the system router; `openal-info`, `alsoft-config`
| [`Cygwin-Runtime`](docs/packages/cygwin-runtime.md) | [cygwin.com](https://cygwin.com) (LGPL-3.0 or later) | `cygwin1.dll` without installing Cygwin; for zapret's `winws` |
| [`WebView2-Runtime`](docs/packages/webview2-runtime.md) | [Microsoft](https://developer.microsoft.com/microsoft-edge/webview2/) (proprietary) | Edge WebView2 Runtime (Fixed Version, unchanged) updated by Scoop instead of MicrosoftEdgeUpdate; every WebView2 app on the machine gets it through Microsoft's policy, sandboxed apps such as Teams included; Evergreen stays, overridden |
| [`WebView2-Runtime-Debloated`](docs/packages/webview2-runtime-debloated.md) | [Microsoft](https://developer.microsoft.com/microsoft-edge/webview2/) (proprietary) | The same without Copilot, telemetry clients, crash reports, unused Edge parts and other languages (en-US plus the machine's and user's), and with Microsoft's experimentation service off; only one of the two |
| [`Steamworks-Common-Redistributables`](docs/packages/steamworks-common-redistributables.md) | Microsoft, NVIDIA, OpenAL | Alias of Steam's App 228980: every runtime Steam installs for games, from official sources |

```powershell
scoop install -g gesu/Runtimes-All                        # global, elevated shell; every runtime below
scoop install -g gesu/Runtimes-Current                    # global, elevated shell; only the newest supported ones
scoop install -g gesu/XNA-All                             # global, elevated shell; 3.0, 3.1 and 4.0
scoop install -g gesu/XNA                                 # global, elevated shell; alias of XNA-4
scoop install -g gesu/XNA-4
scoop install -g gesu/XNA-3.1
scoop install -g gesu/XNA-3.0
scoop install -g gesu/PhysX-All
scoop install -g gesu/PhysX
scoop install -g gesu/PhysX-Legacy
scoop install -g gesu/DirectX-June2010
scoop install -g gesu/VSTOR-4
scoop install -g gesu/OpenAL                              # global, elevated shell
scoop install -g gesu/OpenAL-Soft                         # global, elevated shell; installs OpenAL
scoop install gesu/Cygwin-Runtime
scoop install -g gesu/WebView2-Runtime                    # global, elevated shell; replaces Evergreen for apps
scoop install -g gesu/WebView2-Runtime-Debloated          # global, elevated shell; or this one
scoop install -g gesu/Steamworks-Common-Redistributables  # global, elevated shell; everything Steam installs
```

### Developer redistributables

SDKs, developer and targeting packs: what building programs needs, next to the [runtimes](#redistributables) that running them needs.

| Package | Upstream | About |
|---|---|---|
| [`Vulkan-SDK`](docs/packages/vulkan-sdk.md) | [vulkan.lunarg.com](https://vulkan.lunarg.com/sdk/home) (LunarG, open-source licences) | Vulkan SDK: validation layers, Vulkan Configurator, shader compilers, headers; layers registered for the loader |
| [`DotNet-SDK-10`](docs/packages/dotnet-sdk-10.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download) ([dotnet/sdk](https://github.com/dotnet/sdk), MIT) | .NET SDK 10.0 (LTS) with its runtimes; official installer, machine-wide; side by side with 11 |
| [`DotNet-SDK`](docs/packages/dotnet-sdk.md)[`-11`](docs/packages/dotnet-sdk-11.md) | [dotnet.microsoft.com](https://dotnet.microsoft.com/download) ([dotnet/sdk](https://github.com/dotnet/sdk), MIT) | .NET SDK 11.0 with its runtimes; official installer, machine-wide; `DotNet-SDK` follows the newest line |

```powershell
scoop install -g gesu/DotNet-SDK     # global, elevated; alias of the newest line; conflicts with main/dotnet-sdk
scoop install -g gesu/DotNet-SDK-11  # global, elevated
scoop install -g gesu/DotNet-SDK-10  # global, elevated; LTS, side by side with 11
scoop install gesu/Vulkan-SDK        # conflicts with main/vulkan
```

### Databases

| Package | Upstream | About |
|---|---|---|
| [`Loyalsoldier-GeoIP`](docs/packages/loyalsoldier-geoip.md) | [Loyalsoldier/geoip](https://github.com/Loyalsoldier/geoip) | Weekly GeoIP databases for MaxMind readers and Xray; used by `RealiTLScanner` |
| [`Loyalsoldier-v2ray-rules-dat`](docs/packages/loyalsoldier-v2ray-rules-dat.md) | [Loyalsoldier/v2ray-rules-dat](https://github.com/Loyalsoldier/v2ray-rules-dat) | Daily geoip and geosite rules for Xray; the default of `3X-UI` |
| [`Chocolate4U-Iran-v2ray-rules`](docs/packages/chocolate4u-iran-v2ray-rules.md) | [Chocolate4U/Iran-v2ray-rules](https://github.com/Chocolate4U/Iran-v2ray-rules) | Daily geo files for Iran, with block lists; `_IR` files of `3X-UI` |
| [`runetfreedom-russia-v2ray-rules-dat`](docs/packages/runetfreedom-russia-v2ray-rules-dat.md) | [runetfreedom/russia-v2ray-rules-dat](https://github.com/runetfreedom/russia-v2ray-rules-dat) | Geo files of what is blocked in Russia, every 6 hours; `_RU` files of `3X-UI` |
| [`EDLClient-Loaders`](docs/packages/edlclient-loaders.md) | [bkerler/Loaders](https://github.com/bkerler/Loaders) | Firehose loaders for Qualcomm EDL; used by `EDLClient` |

```powershell
scoop install gesu/Loyalsoldier-GeoIP                    # GeoIP databases (.mmdb, .dat)
scoop install gesu/Loyalsoldier-v2ray-rules-dat          # geoip.dat, geosite.dat
scoop install gesu/Chocolate4U-Iran-v2ray-rules          # Iran
scoop install gesu/runetfreedom-russia-v2ray-rules-dat   # Russia, ~107 MB, 4 builds a day
scoop install gesu/EDLClient-Loaders                    # Qualcomm Firehose loaders, ~230 MB
```

## Documentation

- [Conventions](docs/conventions.md): programs installed outside Scoop, shortcuts, running programs, shared components, paths in notes and messages, manifest names, licenses, file associations
- [Getting started](docs/getting-started.md) with Scoop and UniGetUI, for those new to package managers ([на русском](docs/getting-started.ru.md))
- [Moving from a standalone install](docs/migrating.md) to the package from this bucket, with Bulk Crap Uninstaller ([на русском](docs/migrating.ru.md))
- [Compared with other buckets](docs/compared.md): what each package does differently from the same program in Main, Extras, Games, Versions and Nonportable
- [Installing from a mirror](docs/mirrors.md)
- [Automation](docs/automation.md): workflows, update tiers, TLS check, EVE-IPH build check
- [Icons and screenshots](docs/icons.md) for UniGetUI
- [Research](docs/research/README.md) behind some manifests
- [Development](docs/development.md): using the bucket from a local clone, testing manifests before pushing, traps met so far
- [Listing installed programs](docs/export-apps.md): scripts that write every installed program to a CSV file, also for Windows XP
- [Skill for adding a package](skills/scoop-bucket-add/SKILL.md), for Claude and other AI assistants
- [Misc](misc/README.md): the title banner and the scripts that render it

## License

The bucket's own files (manifests, scripts, documentation) are released into the public domain under the [Unlicense](LICENSE), like Scoop's [BucketTemplate](https://github.com/ScoopInstaller/BucketTemplate). It does not cover:

- the programs themselves, which keep their upstream licenses (see each [package page](docs/packages/));
- third-party license texts in [`licenses/`](licenses);
- icons and screenshots, whose sources and licenses are listed in [Icons and screenshots](docs/icons.md).

## Moved sections

These sections used to be in this README and now live in [`docs/`](docs/README.md). Old links to them land here:

- <a id="installing-from-a-mirror"></a>Installing from a mirror: [docs/mirrors.md](docs/mirrors.md)
- <a id="automation"></a>Automation: [docs/automation.md](docs/automation.md)
- <a id="running-workflows-by-hand"></a>Running workflows by hand: [docs/automation.md#running-workflows-by-hand](docs/automation.md#running-workflows-by-hand)
- <a id="update-tiers"></a>Update tiers: [docs/automation.md#update-tiers](docs/automation.md#update-tiers)
- <a id="checking-tls"></a>Checking TLS: [docs/automation.md#checking-tls](docs/automation.md#checking-tls)
- <a id="checking-eve-iph-builds"></a>Checking EVE-IPH builds: [docs/automation.md#checking-eve-iph-builds](docs/automation.md#checking-eve-iph-builds)
- <a id="notes"></a>Notes: [docs/research/README.md](docs/research/README.md)
- <a id="licenses"></a>Licenses: [docs/conventions.md#licenses](docs/conventions.md#licenses)
- <a id="file-associations"></a>File associations: [docs/conventions.md#file-associations](docs/conventions.md#file-associations)
- <a id="icons"></a>Icons: [docs/icons.md](docs/icons.md)
- <a id="icon-size-in-unigetui"></a>Icon size in UniGetUI: [docs/icons.md#icon-size-in-unigetui](docs/icons.md#icon-size-in-unigetui)
- <a id="screenshots"></a>Screenshots: [docs/icons.md#screenshots](docs/icons.md#screenshots)

Manifests only point to upstream release files; nothing else is redistributed here.
