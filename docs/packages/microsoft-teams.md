# Microsoft-Teams

| | |
|---|---|
| Manifest | [`bucket/Microsoft-Teams.json`](../../bucket/Microsoft-Teams.json) |
| Upstream | [microsoft.com/microsoft-teams](https://www.microsoft.com/microsoft-teams/download-app) (Microsoft, proprietary) |
| Install | `scoop install gesu/Microsoft-Teams` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Microsoft-Teams) (`unigetui://package?manager=scoop&source=gesu&id=Microsoft-Teams`) |

New Microsoft Teams for the current user: chats, meetings and calls with work, school and personal Microsoft accounts. For every user of the machine at once, use [`Microsoft-Teams-Provisioned`](microsoft-teams-provisioned.md) instead; only one of the two can be installed.

## Why it is not portable

Classic Teams (1.x, Electron) is retired; new Teams ships only as an MSIX package (`MSTeams`, package family `MSTeams_8wekyb3d8bbwe`). It cannot run from a plain folder: it needs the package identity that Windows gives it when the package is registered, and it renders through the Edge WebView2 Runtime (built into Windows 11; the MSIX declares Windows 10 1809 as its minimum). So this package does what Microsoft's `MSTeamsSetup.exe` does: it registers Microsoft's signed MSIX for the current user with `Add-AppxPackage`, without admin rights ([`scripts/microsoft-teams/Invoke-Teams.ps1`](../../scripts/microsoft-teams/Invoke-Teams.ps1)). Windows checks the package's signature and keeps its own copy in `%ProgramFiles%\WindowsApps`; Scoop then deletes the MSIX from the app folder (its cache keeps the download). Teams shows up in Settings > Apps and in the Start menu as *Microsoft Teams*.

The *Microsoft Teams* shortcut in Scoop Apps opens `Microsoft-Teams.cmd`, a micro-launcher written at install time that starts the app by its ID (`shell:AppsFolder\MSTeams_8wekyb3d8bbwe!MSTeams`), since an MSIX app has no exe a shortcut could point to. Its icon is built from the PNGs inside the MSIX ([`New-IconFromArchive.ps1`](../../scripts/common/New-IconFromArchive.ps1)). A console window flashes for a moment when it starts.

## WebView2 Runtime

Teams renders through the Microsoft Edge WebView2 Runtime (Evergreen); the MSIX asks for 128.0.2739.67 or later. Windows 11 has it built in, and on Windows 10 Edge or Office have usually installed it. `pre_install` reads the runtime's version (`pv`) from `EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}` (per machine, 32- and 64-bit registry views, and per user) but when Microsoft's `BrowserExecutableFolder` policy (`*`, machine-wide) gives every app a Fixed Version runtime, as [`WebView2-Runtime`](webview2-runtime.md) and [`WebView2-Runtime-Debloated`](webview2-runtime-debloated.md) do, it checks the version of that runtime's `msedgewebview2.exe` instead, since that is what Teams loads. It stops if the runtime it checks is missing or older, pointing to [Microsoft's Evergreen installer](https://go.microsoft.com/fwlink/p/?LinkId=2124703) and to `WebView2-Runtime`. Those packages also grant AppContainers the read rights Microsoft requires. The package does not depend on [`extras/webview2`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/webview2.json) on purpose: that is a Fixed Version runtime that sets `WEBVIEW2_BROWSER_EXECUTABLE_FOLDER` for the whole account, overriding WebView2 for every app, and Teams' sandboxed part (`MSTeamsRemoteModuleContainer`, an AppContainer) may not be able to read a folder in the Scoop directory. Not tested on Windows.

## Download and updates

`checkver` reads Microsoft's Teams build configuration (`config.teams.microsoft.com/config/v1/MicrosoftTeams/...`, the same feed the Evergreen module uses), channel `WebView2Canary`, which despite its name is the general release of new Teams for work and school; its `buildLink` gives the version and the download host. The manifest downloads the versioned MSIX for the machine's architecture (x64, x86 or ARM64, about 270 to 290 MB) from `teamsinstaller.public.onecdn.static.microsoft`. Microsoft publishes a base64 SHA-256 only for x64 (`dcatFileHash`, matched on 2026-12-04), so autoupdate does not extract hashes: Excavator downloads the files and the monthly [hash check](../automation.md#checking-hashes) watches them. The consumer channel `WebView2` (`MicrosoftTeams-x64.msix`, *Microsoft Teams (free)*) has been frozen at 25290 since October 2025; personal accounts now use the same `MSTeams` app, so the manifest does not follow it. No mirrors are known.

Teams updates itself in the background, so the installed copy is often newer than this package. On install and update the script compares versions: an older Teams is upgraded in place (a running Teams is closed for that), a same or newer one is left alone, since an MSIX cannot be downgraded. `scoop update` therefore never breaks a self-updated Teams.

## Settings and data

Sign-in, cache, settings and logs live in `%LOCALAPPDATA%\Packages\MSTeams_8wekyb3d8bbwe`, which Windows manages; Scoop's `persist` cannot cover it. It survives `scoop update`, but `scoop uninstall` removes the package and Windows deletes that folder with it, so Teams asks you to sign in again after a reinstall. Chats, files and meeting recordings are kept in your Microsoft account, not on the PC.

## Copies installed without Scoop

A Teams installed with `MSTeamsSetup.exe`, from the Microsoft Store or with winget is the same `MSTeams` package, so this package takes it over without asking: Scoop tracks it from then on, it is upgraded only if older, and `scoop uninstall` removes it. No [override](../conventions.md#programs-installed-outside-scoop) is needed. If Teams is also provisioned for all users (by an administrator, `teamsbootstrapper.exe` or [`Microsoft-Teams-Provisioned`](microsoft-teams-provisioned.md)), `scoop uninstall` removes it only for you, and Windows may install it for you again; the uninstall message says so. The install stops if `Microsoft-Teams-Provisioned` is installed through Scoop.

## Other packages

Scoop's Extras bucket had classic Teams (`extras/microsoft-teams`, 1.8), now in its `deprecated/` folder; new Teams is in none of Scoop's official buckets (checked on 2026-12-04).

[All packages](../../README.md#packages)
