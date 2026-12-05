# NetFx-All

| | |
|---|---|
| Manifest | [`bucket/NetFx-All.json`](../../bucket/NetFx-All.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/dotnet/framework/install/) (proprietary) |
| Install | `scoop install -g gesu/NetFx-All           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=NetFx-All) (`unigetui://package?manager=scoop&source=gesu&id=NetFx-All`) |

Every .NET Framework that current Windows can run, at once: a package that `depends` on [`NetFx-3.5`](netfx-3.5.md) (3.5 SP1 with 2.0 and 3.0, a Windows feature) and [`NetFx-4`](netfx-4.md) (the newest 4.x, now 4.8.1, an in-place update of every 4.x). Each does nothing where Windows already has it. Part of [`Runtimes-All`](runtimes-all.md).

.NET Framework 1.0 and 1.1 are not included: Microsoft no longer serves 1.1 and does not support it on Windows 8 and later, and 1.1 programs usually run on 3.5 ([research](../research/netfx-1.1.md)). .NET 5 and later, the successor, is [`DotNet-All`](dotnet-all.md).

**Global install only** (`scoop install -g`, elevated shell); Scoop installs the dependencies globally too. Like the other `*-All` packages, it downloads only the bucket's `LICENSE`, pinned to a commit. `scoop uninstall NetFx-All` removes only this package.

[All packages](../../README.md#packages)
