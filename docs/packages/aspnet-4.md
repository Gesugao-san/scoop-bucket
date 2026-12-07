# AspNet-4

| | |
|---|---|
| Manifest | [`bucket/AspNet-4.json`](../../bucket/AspNet-4.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/aspnet/overview) (part of Windows) |
| Install | `scoop install -g gesu/AspNet-4           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=AspNet-4) (`unigetui://package?manager=scoop&source=gesu&id=AspNet-4`) |

**ASP.NET 4.8** for IIS: the part of *.NET Framework 4.8 Advanced Services* that runs ASP.NET sites on .NET Framework 4.x (Web Forms, MVC 5, Web API 2, ASMX services) in IIS. It is a Windows feature: the package turns on `NetFx4Extended-ASPNET45`, `IIS-ASPNET45`, `IIS-NetFxExtensibility45` and the ISAPI extensions and filters with DISM, and `depends` on [`IIS`](iis.md), which it installs first. Its only download is the bucket's `LICENSE`.

The name follows Windows' own (*ASP.NET 4.8*); the feature IDs still say 4.5, the version that introduced them. Sites built for ASP.NET 4.5 to 4.8 run on it.

This is not ASP.NET Core: for ASP.NET Core sites, use [`DotNet-AspNetCore`](dotnet-aspnetcore.md).

**Global install only** (`scoop install -g`, elevated shell). `scoop uninstall` leaves the feature on; turn it off in *Turn Windows features on or off* under *.NET Framework 4.8 Advanced Services*.

**Before 7 December 2026** this package was `AspNet-4.8`. `AspNet-4.8` is now an alias of this package. See the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
