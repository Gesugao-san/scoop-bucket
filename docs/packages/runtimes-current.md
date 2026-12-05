# Runtimes-Current

| | |
|---|---|
| Manifest | [`bucket/Runtimes-Current.json`](../../bucket/Runtimes-Current.json) |
| Upstream | Microsoft (proprietary) |
| Install | `scoop install -g gesu/Runtimes-Current           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Runtimes-Current) (`unigetui://package?manager=scoop&source=gesu&id=Runtimes-Current`) |

The short list next to [`Runtimes-All`](runtimes-all.md): only the newest line of each runtime that is still supported, for a fresh Windows where nothing old needs to run. A package that `depends` on the bucket's aliases, so it follows new lines on its own:

| Dependency | Installs now | What it is |
|---|---|---|
| [`VCRedist`](vcredist.md) | [`VCRedist-14`](vcredist-14.md) | Visual C++ 2015-2026 runtime, x64 and x86 (ARM64 too on ARM64) |
| [`DotNet`](dotnet.md) | [`DotNet-Desktop-11`](dotnet-desktop-11.md) | .NET 11 Desktop Runtime, with the plain runtime |
| [`NetFx`](netfx.md) | [`NetFx-4`](netfx-4.md) | .NET Framework 4.8.1 |

Left out, because they are for older programs or a niche: Visual C++ 2005 to 2013, the older .NET lines (an app built for .NET 8 does not run on 11 by default), .NET Framework 3.5, XNA and DirectX June 2010 (D3DX and XAudio 2.7 for old games), and [`VSTOR-2010`](vstor-2010.md): still the newest VSTO runtime, but only Office add-ins built with VSTO need it, and their installers usually bring it. Install those one by one, or [`Runtimes-All`](runtimes-all.md). Not included either: the ASP.NET Core Hosting Bundles ([`DotNet-AspNetCore`](dotnet-aspnetcore.md), for servers) and the WebView2 Runtime (two variants that exclude each other: [`WebView2-Runtime`](webview2-runtime.md), [`WebView2-Runtime-Debloated`](webview2-runtime-debloated.md)).

When a new line comes out (.NET 12, say), the alias moves to it and `scoop update -g *` installs it; the older line stays installed, since `scoop uninstall` of a runtime package never removes the runtime.

Like the other meta packages, it downloads one small file because Scoop installs nothing without a download: the bucket's `LICENSE`, pinned to a commit. `scoop uninstall Runtimes-Current` removes only this package.

**Global install only** (`scoop install -g`, elevated shell).

[All packages](../../README.md#packages)
