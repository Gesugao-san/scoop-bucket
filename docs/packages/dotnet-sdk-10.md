# DotNet-SDK-10

| | |
|---|---|
| Manifest | [`bucket/DotNet-SDK-10.json`](../../bucket/DotNet-SDK-10.json) |
| Upstream | [dotnet.microsoft.com](https://dotnet.microsoft.com/download) ([dotnet/sdk](https://github.com/dotnet/sdk), MIT) |
| Install | `scoop install -g gesu/DotNet-SDK-10` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DotNet-SDK-10) (`unigetui://package?manager=scoop&source=gesu&id=DotNet-SDK-10`) |

The [.NET SDK](https://learn.microsoft.com/dotnet/core/sdk) 10.0, the long-term support (LTS) line released in November 2025 and supported until November 2028; the newest line is [`DotNet-SDK-11`](dotnet-sdk-11.md) (alias [`DotNet-SDK`](dotnet-sdk.md)). Projects that target `net10.0` or pin a 10.0 SDK in `global.json` need it, for example the samples of the [BRUTAL](https://github.com/ahwootech/BRUTAL) game framework. It brings `dotnet new`, `build`, `run`, `test`, `publish`, `dotnet tool` and the rest of the CLI, together with the matching .NET, ASP.NET Core and Windows Desktop runtimes, which the SDK installer brings along. UniGetUI's **.NET Tool** source needs it (`dotnet tool install -g`).

Uses Microsoft's official installer (`dotnet-sdk-<version>-win-x64.exe`, `-win-x86.exe`, `-win-arm64.exe`), like the runtime packages ([`DotNet-Desktop-10`](dotnet-desktop-10.md) and the others): it installs into `%ProgramFiles%\dotnet` next to them, so a single `dotnet` host sees every SDK and runtime. A copy unpacked into the Scoop folder would not work here: the machine-wide `dotnet.exe` from those runtimes is on the system `PATH`, which comes first, and it does not look for SDKs in a Scoop folder. The hashes are the SHA-512 sums from Microsoft's `releases.json`; Excavator follows the newest SDK of the 10.0 line in `releases-index.json` (newest feature band, `10.0.4xx` today); the package stays on 10.0.

## How it installs

Global install only, from an elevated shell. If an SDK of the same line with this version or newer is already in `%ProgramFiles%\dotnet\sdk` (installed by Visual Studio, winget or by hand), nothing is installed and Scoop only records the package; otherwise the installer runs silently (`/install /quiet /norestart`). SDKs of different versions live side by side (this package and `DotNet-SDK-11` can both be installed), so an update adds the new one and leaves the old one, as Microsoft's installer does; remove old ones in *Settings > Apps*. `scoop uninstall` leaves the SDK in place.

*Scoop Apps* gets a **.NET SDK 10** shortcut to `DotNet-SDK-10.cmd`, a micro-launcher that shows the version and common commands. The commands come from `%ProgramFiles%\dotnet` on the system `PATH`, not from Scoop's shims.

## Settings and data

.NET tools from `dotnet tool install -g` go to `%USERPROFILE%\.dotnet\tools`, which the SDK adds to the `PATH` on first use; NuGet's package cache is `%USERPROFILE%\.nuget\packages`. Both are outside Scoop. The SDK sends usage telemetry to Microsoft unless `DOTNET_CLI_TELEMETRY_OPTOUT` is set to `1`.

## Conflicts

Scoop's Versions bucket has [`dotnet10-sdk`](https://github.com/ScoopInstaller/Versions/blob/master/bucket/dotnet10-sdk.json), which unpacks the zip into Scoop and sets `DOTNET_ROOT`; it is a different app from `gesu/DotNet-SDK-10`. With the machine-wide runtimes from this bucket installed, its copy is not the one `dotnet` runs.

[All packages](../../README.md#packages)
