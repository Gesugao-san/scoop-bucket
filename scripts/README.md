# scripts

Files that manifests use at install, update or uninstall time, and helpers for the workflows. One folder per package, plus `common/` for helpers shared by several packages.

| Folder | Used by |
|---|---|
| [`common/`](common) | Several packages: `Test-AppBusy.ps1` (stops when the program is running or its files are open), `New-IconFromArchive.ps1` (builds a shortcut `.ico` from PNG images inside a zip or jar), `Remove-AppHooks.ps1` (on `scoop uninstall`, removes IFEO replacements, autostart and Explorer context menu entries that point into the package), `Disable-OtherAutostart.ps1` (on install and update, disables, the way Autoruns does, autostart entries that start another copy of the program from outside Scoop), `Find-OtherFirewall.ps1` (on install of a firewall package, lists other third-party firewalls found, for a warning) |
| [`apple-mobile-device-support/`](apple-mobile-device-support) | `Apple-Mobile-Device-Support`: installs AMDS from the iTunes installer and finds new releases |
| [`borderless-gaming/`](borderless-gaming) | `Borderless-Gaming`: `make_icon.py` draws the redrawn [icon](../docs/icons.md) for UniGetUI and renders its PNG |
| [`eve-iph/`](eve-iph) | `EVE-IPH`: checks new upstream builds, see [Checking EVE-IPH builds](../docs/automation.md#checking-eve-iph-builds) |
| [`gale/`](gale) | `Gale`: registry templates for the `.r2z` [file association](../docs/conventions.md#file-associations) |
| [`loyalsoldier-geoip/`](loyalsoldier-geoip) | `Loyalsoldier-GeoIP`: `make_icon.py` draws the original [icon](../docs/icons.md) for UniGetUI and renders its PNG |
| [`nbt-studio/`](nbt-studio) | `NBT-Studio`: registry templates for [file associations](../docs/conventions.md#file-associations) |
| [`notepad3/`](notepad3) | `Notepad3`: registry templates for "Open with", *Default apps* and the context menu ([file associations](../docs/conventions.md#file-associations)), written by `make_reg.py`; `Set-NotepadReplacement.ps1` replaces Windows Notepad through Image File Execution Options and undoes it |
| [`planetside-2/`](planetside-2) | `PlanetSide-2`: the `PlanetSide-2` command, which starts the game through Steam |
| [`realitlscanner/`](realitlscanner) | `RealiTLScanner`: the `realitlscanner` command, which runs the scanner with the [GeoIP database](../docs/packages/realitlscanner.md#geoip) from `Loyalsoldier-GeoIP`, `realitlscanner-scan`, which scans one range once into the persisted `results` folder, and `make_icon.py`, which writes the [icon](../docs/icons.md) |
| [`stm32cubeide/`](stm32cubeide) | `STM32CubeIDE`: `Install-STM32CubeIDE.ps1` finds the zip the user downloaded from st.com, checks ST's signature and unpacks the installer with 7-Zip; `Scoop-README.txt` is the placeholder the manifest downloads |
| [`os-debloater/`](os-debloater) | `OS-Debloater`: `Remove-OptionalSystemApps.ps1` removes optional Windows system apps that refuse a normal uninstall with 0x80073CFA (Xbox Game UI, Take a Test, Barcode Preview, Eye Control, Narrator QuickStart, Family Safety, Assigned Access Lock app) through `EndOfLife` and `Deprovisioned` keys; `-WhatIf` is a dry run, `-Undo` brings them back; `Remove-OptionalSystemApps.cmd` starts it elevated. BCU cannot remove these packages. It also removes known unwanted desktop programs (now: "Music" by MusicPlug, which ships the vulnerable WinRing0 driver) with their services, drivers, tasks and Run entries |
| [`sysinternals/`](sysinternals) | `Sysinternals`: `Get-SysinternalsInfo.ps1` reports the files in the suite's zips (run on Windows), `sysinternals-info.txt` is its latest report, `make_lists.py` rebuilds the manifest's `bin` and `shortcuts` and the console-tool launchers `Sysinternals-x64.cmd` and `Sysinternals-arm64.cmd` from it |
| [`total-registry/`](total-registry) | `Total-Registry`: `make_icon.py` draws the redrawn [icon](../docs/icons.md) for UniGetUI and renders its PNG |
| [`win11-toggle-rounded-corners/`](win11-toggle-rounded-corners) | `Win11-Toggle-Rounded-Corners`: `Set-LogonTask.ps1` registers the logon task that re-applies the patch (elevating itself once) and, on uninstall, removes it and restores rounded corners |
| [`zapret/`](zapret) | `zapret`, `zapret2`, `zapret-discord-youtube` and their components (`WinDivert`, `WinDivert-hide`, `Cygwin-Runtime`): `Sync-ZapretComponents.ps1` copies `winws.exe`, `cygwin1.dll` and WinDivert from their packages next to each `winws` ([shared components](../docs/conventions.md#components-shared-between-packages)); `make_icons.py` draws the six original [icons](../docs/icons.md) of these packages |
| [`zapret-discord-youtube/`](zapret-discord-youtube) | `zapret-discord-youtube`: the `zapret-discord-youtube` command (`ZapretDiscordYoutube.ps1`: service manager, stop, start, update, sync, bundled) and its Scoop Apps micro-launcher |

[Back to the main README](../README.md)
