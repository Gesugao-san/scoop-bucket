# DotNet-AspNetCore-All

| | |
|---|---|
| Manifest | [`bucket/DotNet-AspNetCore-All.json`](../../bucket/DotNet-AspNetCore-All.json) |
| Upstream | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet) (MIT) |
| Install | `scoop install -g gesu/DotNet-AspNetCore-All           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DotNet-AspNetCore-All) (`unigetui://package?manager=scoop&source=gesu&id=DotNet-AspNetCore-All`) |

Installs every ASP.NET Core Hosting Bundle package of this bucket, 2.0 to 11, each at the last release of its line: [`DotNet-AspNetCore-11`](dotnet-aspnetcore-11.md), [`DotNet-AspNetCore-10`](dotnet-aspnetcore-10.md), [`DotNet-AspNetCore-9`](dotnet-aspnetcore-9.md), [`DotNet-AspNetCore-8`](dotnet-aspnetcore-8.md), [`DotNet-AspNetCore-7`](dotnet-aspnetcore-7.md), [`DotNet-AspNetCore-6`](dotnet-aspnetcore-6.md), [`DotNet-AspNetCore-5`](dotnet-aspnetcore-5.md), [`DotNet-AspNetCore-3.1`](dotnet-aspnetcore-3.1.md), [`DotNet-AspNetCore-3.0`](dotnet-aspnetcore-3.0.md), [`DotNet-AspNetCore-2.2`](dotnet-aspnetcore-2.2.md), [`DotNet-AspNetCore-2.1`](dotnet-aspnetcore-2.1.md), [`DotNet-AspNetCore-2.0`](dotnet-aspnetcore-2.0.md). Each of them installs only what Windows does not have yet; they update separately. Like the other `*-All` packages, its only download is the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall DotNet-AspNetCore-All` leaves them installed.

It is not part of [`Runtimes-All`](runtimes-all.md): the Hosting Bundles are for servers and programs with their own web server, not for desktop programs.

[All packages](../../README.md#packages)
