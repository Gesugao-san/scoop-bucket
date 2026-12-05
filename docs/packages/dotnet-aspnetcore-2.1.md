# DotNet-AspNetCore-2.1

| | |
|---|---|
| Manifest | [`bucket/DotNet-AspNetCore-2.1.json`](../../bucket/DotNet-AspNetCore-2.1.json) |
| Upstream | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/2.1) ([dotnet/aspnetcore](https://github.com/dotnet/aspnetcore), MIT) |
| Install | `scoop install -g gesu/DotNet-AspNetCore-2.1           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DotNet-AspNetCore-2.1) (`unigetui://package?manager=scoop&source=gesu&id=DotNet-AspNetCore-2.1`) |

The **ASP.NET Core 2.1 Hosting Bundle** at 2.1.30, the last release of the 2.1 line, from Microsoft's official installer: the .NET runtime and the ASP.NET Core runtime for x64 and x86, and the **ASP.NET Core Module** (ANCM V1, `aspnetcore.dll`), which lets IIS run ASP.NET Core sites. ASP.NET Core 2.1 is out of support since 2021-08-21. Programs that bring their own web server on ASP.NET Core (Kestrel) need the runtime too, IIS or not. Every line installs side by side with the others; [`DotNet-AspNetCore-All`](dotnet-aspnetcore-all.md) installs them all, and [`DotNet-AspNetCore`](dotnet-aspnetcore.md) the newest.

**Global install only** (`scoop install -g`, elevated shell): the runtimes go into the machine-wide .NET folders, like those of the [`DotNet-Desktop-*`](dotnet-desktop-11.md) packages, which do not include ASP.NET Core.

The installer script looks for the newest `2.1.*` folder in `%ProgramFiles%\dotnet\shared\Microsoft.AspNetCore.App`. If it is this version or newer and, when IIS is on, the ASP.NET Core Module is there too, Scoop installs nothing and only records the package. Otherwise it runs the bundle with `/install /quiet /norestart`; when only the module is missing (IIS was turned on after the runtime came), with `/repair`, which adds it. Then it restarts IIS (`iisreset`) so IIS loads the module. If you turn [`IIS`](iis.md) on later, run `scoop update -f -g DotNet-AspNetCore-2.1`. The installer is deleted afterwards; Scoop's cache keeps a copy.

The download and its SHA-512 come from Microsoft's release metadata ([`releases.json`](https://builds.dotnet.microsoft.com/dotnet/release-metadata/2.1/releases.json)), which `checkver` and autoupdate read too.

`scoop uninstall` leaves the runtimes in place; remove them in *Settings > Apps > Installed apps* (*Microsoft .NET … Windows Server Hosting*).

[All packages](../../README.md#packages)
