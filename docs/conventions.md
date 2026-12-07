# Conventions

Rules that several manifests in this bucket follow.

## Packages in other buckets

This bucket keeps its own manifest even when Scoop's official buckets have the same program. [Compared with other buckets](compared.md) has one row per such package: what this manifest does differently, and what the other one has that this one lacks, both stated plainly. A new package with a counterpart elsewhere gets its row in the same commit, and a change that adds or removes a difference updates the row. The package page keeps the details and how to switch.

## Programs installed outside Scoop

Non-portable packages (`NetTime`, `TinyWall`, `Radmin-VPN`, `Samsung-Magician`, `PlanetSide-2-LaunchPad`, `WinMX`) check before installing whether the program is already installed on the system without Scoop, and stop instead of silently taking it over (a later `scoop uninstall` would remove that copy too). `scoop update` is not affected. For `Radmin-VPN`, `Samsung-Magician`, `PlanetSide-2-LaunchPad` and `WinMX`, whose installers can install over an existing copy, run `$env:GESU_ALLOW_EXISTING = '1'` in the same shell to let Scoop take over; the variable stays set until you close the shell or run `Remove-Item Env:GESU_ALLOW_EXISTING`. `NetTime` and `TinyWall` have no such override: their regular installers register their own service (`NetTimeSvc`, `TinyWall`), which a Scoop copy cannot share. [Moving from a standalone install](migrating.md) walks through removing the old copy and keeping its data.

`Gale` is portable, but stops too if upstream's MSI copy is installed (two copies would fight over the `ror2mm://` links), with no override: Scoop cannot take over an MSI install.

`Kontur-Talk` is portable too, and stops if Kontur's own installer (per-user NSIS or the MSI) has installed it: both copies would share `%APPDATA%\ktalk` and take `ktalk://` links and autostart from each other. No override either; the data stays when that copy is removed, and the Scoop copy uses it.

`zapret-discord-youtube` is portable too, but stops if a `zapret` service from another copy (Flowseal's zip unpacked elsewhere) is installed: two copies would fight over the traffic. `GESU_ALLOW_EXISTING` lets it install anyway; its service manager's *Install Service* then replaces that service.

`platform-tools` stops a fresh install while `adb` from Scoop's Main bucket is installed: both put `adb` and `fastboot` on the `PATH`. `GESU_ALLOW_EXISTING` lets both be installed; the one installed last owns the shims.

`Android-CLI` stops a fresh install while Google's own copy is installed (by `install.cmd`, `install_admin.cmd` or winget): both answer `android`. `GESU_ALLOW_EXISTING` lets both be installed; the one first on the `PATH` wins.

`Deno`, `FFmpeg-yt-dlp`, `yt-dlp` and `yt-dlp-nightly` are portable command-line tools that register nothing, so a copy installed without Scoop (pip, winget, an install script, an unpacked zip) found on the `PATH` only gets a warning: both work, and the one first on the `PATH` answers. A fresh install stops only while another Scoop app owns a shim of the same name, since Scoop overwrites the shim with the app installed last and uninstalling either one deletes it. [`scripts/common/Find-CommandConflict.ps1`](../scripts/common/Find-CommandConflict.ps1) does both checks.

## Firewalls

`simplewall`, `Fort-Firewall`, `Portmaster` and `TinyWall` warn on a fresh install when another third-party firewall is found (installed, its service present, or for the portable simplewall, running or installed with Scoop from any bucket); they do not stop, since replacing one firewall with another means having both for a moment. Two firewalls stack their rules, so a connection one allows can still be blocked by the other. [`scripts/common/Find-OtherFirewall.ps1`](../scripts/common/Find-OtherFirewall.ps1) does the search; Windows Defender Firewall is not reported.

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
| [`scripts/zapret/Sync-ZapretComponents.ps1`](../scripts/zapret/Sync-ZapretComponents.ps1) | `winws.exe` (zapret), `winws2.exe` with `zapret-lib.lua` and `zapret-antidpi.lua` (zapret2), `cygwin1.dll` (Cygwin-Runtime), WinDivert or WinDivert-hide | `zapret`, `zapret2`, `zapret-discord-youtube\bin`, `zapret-discord-youtube-rc\bin` and `\lua` | `post_install` of each of these packages and of each component |

Copies, not links: a running program then holds only its own copies open, so the component packages update while it runs, and the program gets the new files at its next start (3X-UI) or at the next copy (the zapret packages, whose `winws` keeps them open while it runs). The zapret packages and their components install only globally, and the script copies only from the same Scoop folder: a binary that ends up in a service running as SYSTEM must never come from a folder a non-admin user can change.

## Paths in notes and messages

Notes never use Scoop's `$dir`, `$persist_dir` or `$original_dir`: Scoop expands them to full paths that contain the Windows user name (`C:\Users\<name>\scoop\...`), which then ends up in screenshots and pasted logs. Notes write the default location with an environment variable instead: `%USERPROFILE%\scoop\persist\<package>` or `%USERPROFILE%\scoop\apps\<package>\current`, and `%ProgramData%\scoop\...` for packages that install only globally. A command meant to be copied gets two lines, one for cmd with `%USERPROFILE%` and one for PowerShell with `$env:USERPROFILE`, because PowerShell does not expand `%VAR%` in arguments. A line with a command holds the command alone, so it can be copied whole: a label (`In cmd:`, `In PowerShell:`) or an explanation goes on its own line above it, never after the command, where the shell would read it as more arguments (`(cmd)` or `(Open Git Bash here)` after `reg import` breaks it in both shells). These paths assume Scoop's default folders; with a custom `SCOOP` or `SCOOP_GLOBAL` they are elsewhere.

Messages from hooks and from the scripts they call (`warn`, `error`, `info`, `Write-Host`, `Write-Warning`) print real paths, so every path in them goes through `-replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'`, for example `'$($busyCheck -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%')'`. [`Test-AppBusy.ps1`](../scripts/common/Test-AppBusy.ps1) does the same for the processes and files it lists.

## Manifest names

Manifest names keep the product's capitalisation: UniGetUI builds the display name from the file name with [`FormatAsName`](https://github.com/Devolutions/UniGetUI/blob/b85288414fea52a1283a67599da5558d4818d606/src/UniGetUI.Core.Tools/Tools.cs#L320), which turns dashes into spaces and only upper-cases the first letter of each word (`NBT-Studio` → "NBT Studio", but `nbt-studio` → "Nbt Studio"). Scoop itself is case-insensitive, so `nbt-studio` works in commands too. A suffix for another release channel of the same program takes the case of the base name: `System-Informer-Canary` and `MTKClient-Git`, but `simplewall-beta`, because upstream writes *simplewall* in lowercase. UniGetUI shows both forms alike ("Simplewall Beta"), so the rule only keeps file names and commands consistent. Folders under `scripts/` are lowercase; they do not affect the display name.

## Release channels

When a program gets a second package for another release channel:

1. The name without a suffix follows stable releases: `scoop install gesu/<Product-Name>` gives what upstream calls finished.
2. The suffix is upstream's own word for the channel, as in Scoop's [Versions](https://github.com/ScoopInstaller/Versions) bucket: `-beta` (`7zip-beta`), `-nightly` (`neovim-nightly`), `-canary`, `-dev` (`chromium-dev`), `-rc`, `-preview`. Here: `System-Informer-Canary`, `simplewall-beta`.
3. A package built from the repository's current code, when upstream has no word for it, takes `-git` (here `MTKClient-Git`), as `prismlauncher-git` in Versions and the version-control packages of Arch's AUR. Not `-dev`: in Versions that is upstream's own dev channel, and in Debian it names a package of headers for building.
4. The suffix takes the case of the base name ([Manifest names](#manifest-names)).

How [ScoopInstaller/Versions](https://github.com/ScoopInstaller/Versions) names such packages, counted by the end of the name on 2026-12-01 (651 manifests, all lowercase):

| Suffix | Packages | Examples |
|---|---|---|
| `-nightly` | 79 | `neovim-nightly`, `bottom-nightly`, `docker-nightly` |
| `-beta` | 54 | `7zip-beta`, `bambu-studio-beta`, `android-studio-beta` |
| `-dev` | 27 | `chromium-dev`, `googlechrome-dev`, `gimp-dev`, `godot-dev`, `zig-dev` |
| `-rc` | 18 | `godot-rc`, `arduino-ide-rc` |
| `-alpha` | 9 | `python-alpha`, `godot-alpha` |
| `-canary` | 8 | `discord-canary`, `bun-canary` |
| `-latest` | 8 | `cursor-latest`, `clion-latest` |
| `-preview` | 6 | `windows-terminal-preview`, `dotnet-sdk-preview` |
| `-insiders` | 2 | `vscode-insiders`, `azuredatastudio-insiders` |
| `-master` | 2 | `yt-dlp-master`, `ki-editor-master` (upstream's own builds of its master branch) |
| `-git` | 1 | `prismlauncher-git` (upstream's CI builds after each merge) |
| `-main`, `-head`, `-edge` | 0 | |

Most are upstream's own channel names; `-dev` there is the dev channel of Chrome, Edge, Dart, GIMP and the like, not a build of the latest commits. Of the manifests opened (`prismlauncher-git`, `yt-dlp-master`, `ki-editor-master`, `neovim-nightly`, `bottom-nightly`), none builds from a commit's source code the way `MTKClient-Git` does; `-git` is the closest match. The counts go by name only, and the meaning of `-dev` comes from the well-known projects in the list, not from reading each of the 27 manifests.

A rename that breaks installed copies goes in the [CHANGELOG](../CHANGELOG.md), in the same commit, and the old manifest moves to [`deprecated/`](../deprecated): Scoop then marks old installs *Deprecated* and `scoop info` shows that manifest's `notes` with what to do. Renaming a published package otherwise leaves its installed copies with *Manifest removed*; a name reused for something else (as `MTKClient` was on 2026-12-01) leaves them without updates, since Scoop only updates to a higher version.

## Aliases

Scoop has no package aliases (`scoop alias` only adds commands to Scoop itself). In this bucket an *alias* is a metapackage that installs another package under a second name and has nothing of its own, like [`Python`](../bucket/Python.json), which installs `Python-3`.

**Several major versions.** When several major versions of a program are worth keeping and can be installed side by side (Python 2 and 3, Arduino IDE 1 and 2, Paint.NET 3 and 5), each is a real package with the major version in its name, `<Name>-<major>` (`Python-2`, `Python-3`), and the plain name `<Name>` is an alias of the newest one. Users who just want the program install `<Name>`; scripts and users who need a fixed line install `<Name>-<major>`. When a new major version becomes the newest, the alias moves to it: that is a breaking change (see [`CHANGELOG.md`](../CHANGELOG.md)). This is different from [release channels](#release-channels), which are one program's stable, beta or nightly builds of the same line.

**Every level of the version.** The rule applies at each level: when a major version has several minor lines (`DotNet-Runtime-2.0`, `-2.1`, `-2.2`), `<Name>-<major>` is an alias of the newest minor (`DotNet-Runtime-2` installs `DotNet-Runtime-2.2`), and `<Name>` is an alias of the newest of all. The number in the name is the program's own major version, not a year from its marketing name (`VCRedist-12`, not `VCRedist-2013`), unless the year is the only version upstream has (`MiFlash-2020`). Years in product names skip and do not match the versions: Visual C++ 2013 is 12.0, there is no 2014 ("Visual Studio 14" was only the preview of 2015) and no 13, and 2015 to 2026 are all 14.x, one binary-compatible line, so one `VCRedist-14`.

**Renames.** When a real package is renamed to follow this rule, its old name stays as an alias of the new one, so scripts and old instructions keep working. The old package's install does not turn into the alias by itself (the alias's `1.0` is lower than the installed version, so `scoop update` leaves it), so every rename gets a [`CHANGELOG.md`](../CHANGELOG.md) entry with the steps to move over, including `persist`.

**Other second names**, such as a name users search for: only when it really helps, since every alias is one more name in `scoop list` and in search.

**How an alias looks:**

- `version`: `1.0`, and no `checkver` or `autoupdate` (nothing to update; the target updates itself).
- `description`: starts with `Alias of <Target>:`, then what the user gets.
- `homepage`: the alias's own page in `docs/packages/` (it explains the alias and links to the target), `license`: the target's.
- `url` and `hash`: Scoop needs a download, so the bucket's `LICENSE` at a fixed commit (`https://raw.githubusercontent.com/Gesugao-san/scoop-bucket/<commit>/LICENSE`), as in `Python.json`.
- `depends`: `gesu/<Target>`. No `bin`, `shortcuts` or `persist`: the target has them.
- `notes`: that it is an alias, which package does the work, and that `scoop uninstall <Alias>` leaves the target installed (`scoop uninstall <Target>` removes the program).
- In the README, the alias has no row of its own: it is folded into its target's row as adjacent links, one per name, so the row reads as the full name and each part opens its package: [`Python`](packages/python.md)[`-3`](packages/python-3.md), [`DotNet-Runtime`](packages/dotnet-runtime.md)[`-2`](packages/dotnet-runtime-2.md)[`.2`](packages/dotnet-runtime-2.2.md). An alias that is not a prefix of its target's name (`DotNet`, an old name such as `VCRedist-2013`) is named in the row's *About*. Every alias still has its own short page in `docs/packages/`.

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

`Notepad3` registers *Notepad3 (Scoop)* the same way for the 272 types upstream's installer handles, and has a second template for an *Edit with Notepad3* context menu entry ([templates](../scripts/notepad3)): `reg import "%USERPROFILE%\scoop\apps\Notepad3\current\install-associations.reg"` and `...\install-context-menu.reg`. Replacing Windows Notepad needs HKLM and undoing Windows 11's own filter, so it is a script instead (`Set-NotepadReplacement.ps1`, see the [package page](packages/notepad3.md#replacing-windows-notepad)).

## Commits

Commit titles follow the format of ScoopInstaller's Main bucket ([Contribution Guidelines](https://github.com/ScoopInstaller/.github/blob/main/.github/CONTRIBUTING.md#for-scoop-buckets), checked there with [this regular expression](https://regex101.com/r/cn45r4/1)), which Excavator's `<app>: Update to version <version>` already matches. `<app>` is the manifest's name as in `bucket/` (`Bambu-Studio`, `x64dbg`).

| Change | Title | Example |
|---|---|---|
| New manifest | `<app>: Add version <version>` | `Nmap: Add version 7.993` |
| Change to one manifest | `<app>(@<version>): <short description>` | `Nmap@7.993: Use gesu/Npcap`, `Wireshark: Update to version 4.6.11` |
| Several related manifests | `<app(*)>: <short description>` | `zapret(*): Fix shims` |
| Maintenance (docs, scripts, workflows, not one manifest) | `(chore): <short description>` | `(chore): Add commit format to conventions` |

One manifest per commit, together with its package page, README row, icon and scripts; a README section or shared helper that several new packages need goes in with the first of them. Unlike Main, where the body is usually empty, the body here is detailed: what changed and why, the choices made and what was checked, wrapped at about 72 characters, then the attribution lines. Commits made before 28 November 2026 use older titles (`Add <App> (...)`, `<App>: <change>`).
