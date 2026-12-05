# Microsoft-Teams-Provisioned

| | |
|---|---|
| Manifest | [`bucket/Microsoft-Teams-Provisioned.json`](../../bucket/Microsoft-Teams-Provisioned.json) |
| Upstream | [microsoft.com/microsoft-teams](https://www.microsoft.com/microsoft-teams/download-app) (Microsoft, proprietary; [bulk install guide](https://learn.microsoft.com/microsoftteams/new-teams-bulk-install-client)) |
| Install | `scoop install -g gesu/Microsoft-Teams-Provisioned   # global, from an elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Microsoft-Teams-Provisioned) (`unigetui://package?manager=scoop&source=gesu&id=Microsoft-Teams-Provisioned`) |

New Microsoft Teams for every user of the machine, present and future. **Global install only** (`scoop install -g`, elevated shell); updates and uninstall need admin too. For the current user only, without admin rights, use [`Microsoft-Teams`](microsoft-teams.md); only one of the two can be installed.

## How it installs

Teams ships only as an MSIX package; why it cannot be portable is on the [`Microsoft-Teams`](microsoft-teams.md#why-it-is-not-portable) page. This package downloads the same versioned MSIX plus Microsoft's `teamsbootstrapper.exe` and runs the bootstrapper's offline provisioning, `teamsbootstrapper.exe -p -o <msix>`, which is Microsoft's supported way to install new Teams machine-wide: it provisions the package for all users and sets up Teams' interop with Office, which the plain MSIX lacks ([`scripts/microsoft-teams/Invoke-Teams.ps1`](../../scripts/microsoft-teams/Invoke-Teams.ps1)). The bootstrapper answers with JSON; a failure (for example *MSIX installer is not supported on your windows operating system version* on Windows Server 2019 and older) stops the install with its message. Scoop then deletes the MSIX from the app folder (its cache keeps the download) and keeps `teamsbootstrapper.exe`, which `scoop uninstall` runs as `teamsbootstrapper.exe -x` to remove Teams for every user.

The *Microsoft Teams* shortcut in Scoop Apps opens `Microsoft-Teams-Provisioned.cmd`, a micro-launcher that starts the app by its ID, with an icon built from the MSIX, as in `Microsoft-Teams`.

## WebView2 Runtime

Teams renders through the Microsoft Edge WebView2 Runtime (Evergreen); the MSIX asks for 128.0.2739.67 or later. Windows 11 has it built in, and on Windows 10 Edge or Office have usually installed it. `pre_install` reads the runtime's version (`pv`) from `EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}` (per machine, 32- and 64-bit registry views, and per user) but when Microsoft's `BrowserExecutableFolder` policy (`*`, machine-wide) gives every app a Fixed Version runtime, as [`WebView2-Runtime`](webview2-runtime.md) and [`WebView2-Runtime-Debloated`](webview2-runtime-debloated.md) do, it checks the version of that runtime's `msedgewebview2.exe` instead, since that is what Teams loads. It stops if the runtime it checks is missing or older, pointing to [Microsoft's Evergreen installer](https://go.microsoft.com/fwlink/p/?LinkId=2124703) and to `WebView2-Runtime`. Those packages also grant AppContainers the read rights Microsoft requires. The package does not depend on [`extras/webview2`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/webview2.json) on purpose: that is a Fixed Version runtime that sets `WEBVIEW2_BROWSER_EXECUTABLE_FOLDER` for the whole account, overriding WebView2 for every app, and Teams' sandboxed part (`MSTeamsRemoteModuleContainer`, an AppContainer) may not be able to read a folder in the Scoop directory. Not tested on Windows.

## Download and updates

Version and downloads come from Microsoft's Teams build configuration, as described on the [`Microsoft-Teams`](microsoft-teams.md#download-and-updates) page. The bootstrapper is downloaded from its fixed address (`statics.teams.cdn.office.net/production-teamsprovision/lkg/teamsbootstrapper.exe`, 1.0.2508703 on 2026-12-04, 32-bit, runs on every architecture); Microsoft has no versioned link for it. If Microsoft replaces it between two Teams releases, its hash no longer matches until the next Teams version, which Excavator re-hashes; the monthly [hash check](../automation.md#checking-hashes) opens an issue in that case.

Teams updates itself, so the provisioned copy is often newer than this package. An older provisioned Teams is upgraded, a same or newer one is left alone; an MSIX cannot be downgraded.

## Settings and data

Each user's sign-in, cache and settings are in their own `%LOCALAPPDATA%\Packages\MSTeams_8wekyb3d8bbwe`. `scoop uninstall` removes Teams for every user, and Windows deletes those folders with it; chats and files stay in the Microsoft accounts.

## Copies installed without Scoop

A Teams already provisioned by an administrator or by `teamsbootstrapper.exe` is the same package, so this package takes it over without asking: Scoop tracks it from then on, and `scoop uninstall` removes it for every user. No [override](../conventions.md#programs-installed-outside-scoop) is needed. The install stops if the current user has `Microsoft-Teams` installed through Scoop; other users' per-user Scoop installs cannot be seen from here.

## Other packages

New Teams is in none of Scoop's official buckets (checked on 2026-12-04); Extras' classic `microsoft-teams` (1.8) is deprecated.

[All packages](../../README.md#packages)
