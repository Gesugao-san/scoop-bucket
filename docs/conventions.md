# Conventions

Rules that several manifests in this bucket follow.

## Programs installed outside Scoop

Non-portable packages (`NetTime`, `Radmin-VPN`, `Samsung-Magician`, `PlanetSide-2-LaunchPad`, `WinMX`) check before installing whether the program is already installed on the system without Scoop, and stop instead of silently taking it over (a later `scoop uninstall` would remove that copy too). `scoop update` is not affected. For `Radmin-VPN`, `Samsung-Magician`, `PlanetSide-2-LaunchPad` and `WinMX`, whose installers can install over an existing copy, run `$env:GESU_ALLOW_EXISTING = '1'` in the same shell to let Scoop take over; the variable stays set until you close the shell or run `Remove-Item Env:GESU_ALLOW_EXISTING`. `NetTime` has no such override: its regular installer registers its own `NetTimeSvc`, which a Scoop copy cannot share.

`Gale` is portable, but stops too if upstream's MSI copy is installed (two copies would fight over the `ror2mm://` links), with no override: Scoop cannot take over an MSI install.

`zapret-discord-youtube` is portable too, but stops if a `zapret` service from another copy (Flowseal's zip unpacked elsewhere) is installed: two copies would fight over the traffic. `GESU_ALLOW_EXISTING` lets it install anyway; its service manager's *Install Service* then replaces that service.

`platform-tools` stops a fresh install while `adb` from Scoop's Main bucket is installed: both put `adb` and `fastboot` on the `PATH`. `GESU_ALLOW_EXISTING` lets both be installed; the one installed last owns the shims.

## Firewalls

`simplewall`, `Fort-Firewall` and `Portmaster` warn on a fresh install when another third-party firewall is found (installed, its service present, or for the portable simplewall, running or installed with Scoop from any bucket); they do not stop, since replacing one firewall with another means having both for a moment. Two firewalls stack their rules, so a connection one allows can still be blocked by the other. [`scripts/common/Find-OtherFirewall.ps1`](../scripts/common/Find-OtherFirewall.ps1) does the search; Windows Defender Firewall is not reported.

## Shortcuts to programs outside the app folder

Scoop puts shortcuts only for files inside its app folder, so `Radmin-VPN`, `Samsung-Magician`, `PlanetSide-2-LaunchPad` and `WinMX` find the folder the installer used (through the program's uninstall entry) and link it into the app folder as a junction (`RadminVPN`, `SamsungMagician`, `LaunchPad`, `Winmx`); the shortcut in *Scoop Apps* points through it. Update and uninstall delete only the junction, before Scoop touches the app folder, never the files it points to. If the program is not found where its uninstall entry says, Scoop warns and installs without the shortcut. To get the shortcut for a copy installed before it was added, run `scoop update -f <package>` from an elevated shell: it reruns the installer over the existing copy.

## Programs that are running or have files open

`Tixati`, `Fopnu`, `DarkMX` and `WinMX` stop if the program is running or its data files are open in another program (the program itself, a backup or sync tool). Scoop's own check only looks for processes started from the app's folder in `~\scoop\apps`; [`scripts/common/Test-AppBusy.ps1`](../scripts/common/Test-AppBusy.ps1) also finds copies started from anywhere else, by process name, and tries to open every file in the data folder (`%APPDATA%\tixati`, `%APPDATA%\fopnu`, `%APPDATA%\darkmx`, the WinMX folder) exclusively. A fresh install is checked in `pre_install`; `scoop update` and `scoop uninstall` are checked in `pre_uninstall`, because Scoop runs that hook before it removes anything, while `pre_install` of the new version only runs after the old one is gone. Scoop runs the `pre_uninstall` of the manifest saved at install time, so the update check starts working once a version with it is installed (`scoop update <app> -f` does that). If the helper is missing, for example after `scoop bucket rm gesu`, the uninstall check only warns, so the app can still be removed.

`3X-UI` uses the same helper for its processes (`3x-ui`, `xray-windows-amd64`, `mtg-windows-amd64`) and its persisted `data` folder: on install a panel running anywhere would compete for port 2053, and on update or uninstall the running panel holds its files.

`TG-WS-Proxy` does the same for its tray app (`TgWsProxy`), which holds port 1443 and its persisted `TgWsProxy_data`.

## Components shared between packages

Some programs ship copies of other projects' files that this bucket has as packages of their own. The program keeps running from its own folder, and a script copies the files from the packages into it, so that `scoop update` of a component reaches every program that uses it:

| Script | Copies | Into | When |
|---|---|---|---|
| [`scripts/3x-ui/Start-3XUI.ps1`](../scripts/3x-ui/Start-3XUI.ps1) | Xray, mtg-multi, geo files | `3X-UI`'s persisted `bin` | each start of the panel |
| [`scripts/zapret/Sync-ZapretComponents.ps1`](../scripts/zapret/Sync-ZapretComponents.ps1) | `winws.exe` (zapret), `cygwin1.dll` (Cygwin-Runtime), WinDivert or WinDivert-hide | `zapret`, `zapret2`, `zapret-discord-youtube\bin` | `post_install` of each of these packages and of each component |

Copies, not links: a running program then holds only its own copies open, so the component packages update while it runs, and the program gets the new files at its next start (3X-UI) or at the next copy (the zapret packages, whose `winws` keeps them open while it runs). The zapret packages and their components install only globally, and the script copies only from the same Scoop folder: a binary that ends up in a service running as SYSTEM must never come from a folder a non-admin user can change.

## Paths in notes and messages

Notes never use Scoop's `$dir`, `$persist_dir` or `$original_dir`: Scoop expands them to full paths that contain the Windows user name (`C:\Users\<name>\scoop\...`), which then ends up in screenshots and pasted logs. Notes write the default location with an environment variable instead: `%USERPROFILE%\scoop\persist\<package>` or `%USERPROFILE%\scoop\apps\<package>\current`, and `%ProgramData%\scoop\...` for packages that install only globally. A command meant to be copied gets two lines, one for cmd with `%USERPROFILE%` and one for PowerShell with `$env:USERPROFILE`, because PowerShell does not expand `%VAR%` in arguments. These paths assume Scoop's default folders; with a custom `SCOOP` or `SCOOP_GLOBAL` they are elsewhere.

Messages from hooks and from the scripts they call (`warn`, `error`, `info`, `Write-Host`, `Write-Warning`) print real paths, so every path in them goes through `-replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'`, for example `'$($busyCheck -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%')'`. [`Test-AppBusy.ps1`](../scripts/common/Test-AppBusy.ps1) does the same for the processes and files it lists.

## Manifest names

Manifest names keep the product's capitalisation: UniGetUI builds the display name from the file name with [`FormatAsName`](https://github.com/Devolutions/UniGetUI/blob/b85288414fea52a1283a67599da5558d4818d606/src/UniGetUI.Core.Tools/Tools.cs#L320), which turns dashes into spaces and only upper-cases the first letter of each word (`NBT-Studio` → "NBT Studio", but `nbt-studio` → "Nbt Studio"). Scoop itself is case-insensitive, so `nbt-studio` works in commands too. Folders under `scripts/` are lowercase; they do not affect the display name.

## Licenses

Manifests give the license as an [SPDX](https://spdx.org/licenses/) identifier with a link to the license text, which UniGetUI shows next to the name. Links to GitHub use `blob/HEAD/`, so they follow the upstream default branch even if it is renamed. `NBT-Studio` stays `Unknown`: upstream has no license file.

[`licenses/`](../licenses) holds license texts that upstream does not publish as a file of its own, copied verbatim with their source:

| File | Notes |
|---|---|
| [`NetTime.txt`](../licenses/NetTime.txt) | Notice from the header of NetTime's source files (`NetTimeSource-314.zip` from SourceForge). It matches no SPDX license, so the manifest uses the custom identifier `LicenseRef-NetTime`. |
| [`Fopnu.txt`](../licenses/Fopnu.txt) | License agreement shown by the Fopnu 1.68 installer; Fopnu publishes no license file on its website. |

## File associations

Like the [`git` manifest](https://github.com/ScoopInstaller/Main/blob/bcff7c46a4ad0a7765b9f61260ab75440a3e69ea/bucket/git.json) in Scoop's [Main bucket](https://github.com/ScoopInstaller/Main), `NBT-Studio` ships [registry templates](../scripts/nbt-studio) instead of touching the registry on its own. `post_install` fills in the install path; after install, run:

```cmd
reg import "%USERPROFILE%\scoop\apps\NBT-Studio\current\install-associations.reg"
```

This makes NBT Studio the default app for `.nbt` and adds it to "Open with" for `.snbt`, `.dat`, `.dat_old`, `.mca`, `.mcr`, `.mcc`, `.mcstructure` and `.schematic` without changing their defaults. Paths point to `current`, so they survive updates. `scoop uninstall` imports [`uninstall-associations.reg`](../scripts/nbt-studio/uninstall-associations.reg) and removes the entries.

`Gale` does the same for `.r2z` profile files ([templates](../scripts/gale)), as its upstream MSI would: `reg import "%USERPROFILE%\scoop\apps\Gale\current\install-associations.reg"`.

`SumatraPDF` registers *SumatraPDF (Scoop)* for the file types upstream's installer handles (PDF, eBooks, comic book archives, DjVu, CHM, XPS and some images) in *Settings > Apps > Default apps* and in "Open with", without changing any default ([templates](../scripts/sumatrapdf)): `reg import "%USERPROFILE%\scoop\apps\SumatraPDF\current\install-associations.reg"`.

## Commits

Commit titles follow the format of ScoopInstaller's Main bucket ([Contribution Guidelines](https://github.com/ScoopInstaller/.github/blob/main/.github/CONTRIBUTING.md#for-scoop-buckets), checked there with [this regular expression](https://regex101.com/r/cn45r4/1)), which Excavator's `<app>: Update to version <version>` already matches. `<app>` is the manifest's name as in `bucket/` (`Bambu-Studio`, `x64dbg`).

| Change | Title | Example |
|---|---|---|
| New manifest | `<app>: Add version <version>` | `Nmap: Add version 7.993` |
| Change to one manifest | `<app>(@<version>): <short description>` | `Nmap@7.993: Use gesu/Npcap`, `Wireshark: Update to version 4.6.11` |
| Several related manifests | `<app(*)>: <short description>` | `zapret(*): Fix shims` |
| Maintenance (docs, scripts, workflows, not one manifest) | `(chore): <short description>` | `(chore): Add commit format to conventions` |

One manifest per commit, together with its package page, README row, icon and scripts; a README section or shared helper that several new packages need goes in with the first of them. Unlike Main, where the body is usually empty, the body here is detailed: what changed and why, the choices made and what was checked, wrapped at about 72 characters, then the attribution lines. Commits made before 28 November 2026 use older titles (`Add <App> (...)`, `<App>: <change>`).
