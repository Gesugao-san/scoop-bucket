# IIS

| | |
|---|---|
| Manifest | [`bucket/IIS.json`](../../bucket/IIS.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/iis/) (part of Windows) |
| Install | `scoop install -g gesu/IIS           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=IIS) (`unigetui://package?manager=scoop&source=gesu&id=IIS`) |

**Internet Information Services (IIS) 10**, the web server built into Windows. It is a Windows feature, not a download: the package turns it on with DISM, from the files of the Windows image, like [`NetFx-3.5`](netfx-3.5.md) does for .NET Framework 3.5. Its only download is the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without one.

## What is turned on

The set Windows ticks by default under *Internet Information Services*, plus common extras:

| Group | Features |
|---|---|
| Common HTTP features | Static content, default document, directory browsing, HTTP errors |
| Health and diagnostics | HTTP logging |
| Performance | Static and dynamic content compression |
| Security | Request filtering, URL authorization, Windows authentication |
| Application development | WebSockets |
| Management tools | IIS Management Console (IIS Manager) |

`/All` also turns on what these need (the Windows Process Activation Service and its configuration API). DISM does nothing for a feature that is already on, so installing over an IIS turned on by hand only adds what is missing. Exit code 3010 means a restart is needed.

**Global install only** (`scoop install -g`, elevated shell). *Scoop Apps* gets **IIS Manager** (`inetmgr`). The default web site serves `%SystemDrive%\inetpub\wwwroot` on `http://localhost/`; logs go to `%SystemDrive%\inetpub\logs`.

For sites: [`AspNet-4.8`](aspnet-4.8.md) adds ASP.NET on .NET Framework 4.8, and [`DotNet-AspNetCore`](dotnet-aspnetcore.md) the ASP.NET Core runtimes with their IIS module.

`scoop uninstall` leaves IIS on: other packages and your sites may rely on it. Turn it off in *Turn Windows features on or off* (`optionalfeatures`), or `dism /Online /Disable-Feature /FeatureName:IIS-WebServerRole`.

[All packages](../../README.md#packages)
