# DotNet-All

| | |
|---|---|
| Manifest | [`bucket/DotNet-All.json`](../../bucket/DotNet-All.json) |
| Upstream | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet) (MIT) |
| Install | `scoop install -g gesu/DotNet-All           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DotNet-All) (`unigetui://package?manager=scoop&source=gesu&id=DotNet-All`) |

Every .NET runtime line at once, each at its last release: a package that `depends` on [`DotNet-Desktop-11`](dotnet-desktop-11.md), [`DotNet-Desktop-10`](dotnet-desktop-10.md), [`DotNet-Desktop-9`](dotnet-desktop-9.md), [`DotNet-Desktop-8`](dotnet-desktop-8.md), [`DotNet-Desktop-7`](dotnet-desktop-7.md), [`DotNet-Desktop-6`](dotnet-desktop-6.md), [`DotNet-Desktop-5`](dotnet-desktop-5.md), [`DotNet-Desktop-3.1`](dotnet-desktop-3.1.md), [`DotNet-Desktop-3.0`](dotnet-desktop-3.0.md), [`DotNet-Runtime-2.1`](dotnet-runtime-2.1.md), [`DotNet-Runtime-2.2`](dotnet-runtime-2.2.md), [`DotNet-Runtime-2.0`](dotnet-runtime-2.0.md). Each of them installs only what Windows does not have yet. Useful on a fresh Windows, before old and new programs ask for their .NET one at a time; .NET Framework 4.x is part of Windows (see [`NetFx-4`](netfx-4.md) for older Windows).

**Global install only** (`scoop install -g`, elevated shell); Scoop installs the dependencies globally too. Like [`VCRedist-All`](vcredist-all.md), it downloads one small file to satisfy Scoop, which installs nothing without a download: the bucket's `LICENSE`, pinned to a commit. The runtimes update with their own packages; `scoop uninstall DotNet-All` removes only this package.

[All packages](../../README.md#packages)
