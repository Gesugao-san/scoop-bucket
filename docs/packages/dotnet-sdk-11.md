# DotNet-SDK-11

| | |
|---|---|
| Manifest | [`bucket/DotNet-SDK-11.json`](../../bucket/DotNet-SDK-11.json) |
| Upstream | [dotnet.microsoft.com](https://dotnet.microsoft.com/download) ([dotnet/sdk](https://github.com/dotnet/sdk), MIT) |
| Install | `scoop install -g gesu/DotNet-SDK-11` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DotNet-SDK-11) (`unigetui://package?manager=scoop&source=gesu&id=DotNet-SDK-11`) |

The [.NET SDK](https://learn.microsoft.com/dotnet/core/sdk) 11.0, the newest supported line since November 2026 ([`DotNet-SDK`](dotnet-sdk.md) is an alias of it): `dotnet new`, `build`, `run`, `test`, `publish`, `dotnet tool` and the rest of the CLI, together with the matching .NET, ASP.NET Core and Windows Desktop runtimes, which the SDK installer brings along. UniGetUI's **.NET Tool** source needs it (`dotnet tool install -g`).

Uses Microsoft's official installer (`dotnet-sdk-<version>-win-x64.exe`, `-win-x86.exe`, `-win-arm64.exe`), like the runtime packages ([`DotNet-Desktop-11`](dotnet-desktop-11.md) and the others): it installs into `%ProgramFiles%\dotnet` next to them, so a single `dotnet` host sees every SDK and runtime. A copy unpacked into the Scoop folder would not work here: the machine-wide `dotnet.exe` from those runtimes is on the system `PATH`, which comes first, and it does not look for SDKs in a Scoop folder. The hashes are the SHA-512 sums from Microsoft's `releases.json`; Excavator follows the newest line marked *active* in `releases-index.json` (it skips previews), so the package moves to 12.0 when that is released.

## How it installs

Global install only, from an elevated shell. If an SDK of the same line with this version or newer is already in `%ProgramFiles%\dotnet\sdk` (installed by Visual Studio, winget or by hand), nothing is installed and Scoop only records the package; otherwise the installer runs silently (`/install /quiet /norestart`). SDKs of different versions live side by side, so an update adds the new one and leaves the old one, as Microsoft's installer does; remove old ones in *Settings > Apps*. `scoop uninstall` leaves the SDK in place.

*Scoop Apps* gets a **.NET SDK 11** shortcut to `DotNet-SDK-11.cmd`, a micro-launcher that shows the version and common commands. The commands come from `%ProgramFiles%\dotnet` on the system `PATH`, not from Scoop's shims.

## Settings and data

.NET tools from `dotnet tool install -g` go to `%USERPROFILE%\.dotnet\tools`, which the SDK adds to the `PATH` on first use; NuGet's package cache is `%USERPROFILE%\.nuget\packages`. Both are outside Scoop. The SDK sends usage telemetry to Microsoft unless `DOTNET_CLI_TELEMETRY_OPTOUT` is set to `1`.

## Conflicts

Scoop's Main bucket has [`dotnet-sdk`](https://github.com/ScoopInstaller/Main/blob/master/bucket/dotnet-sdk.json), which unpacks the zip into Scoop and sets `DOTNET_ROOT`; Scoop treats it and `gesu/DotNet-SDK-11` as the same app. With the machine-wide runtimes from this bucket installed, Main's copy is not the one `dotnet` runs.

**Before 7 December 2026** this package was `DotNet-SDK`, which is now an alias of it. See the [changelog](../../CHANGELOG.md#2026-12-07-dotnet-sdk-is-now-dotnet-sdk-11).

[All packages](../../README.md#packages)
