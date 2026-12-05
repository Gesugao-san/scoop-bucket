# Runtimes-All

| | |
|---|---|
| Manifest | [`bucket/Runtimes-All.json`](../../bucket/Runtimes-All.json) |
| Upstream | Microsoft (proprietary) |
| Install | `scoop install -g gesu/Runtimes-All           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Runtimes-All) (`unigetui://package?manager=scoop&source=gesu&id=Runtimes-All`) |

Every runtime in this bucket at once, all from Microsoft's official installers: a package that `depends` on [`VCRedist-All`](vcredist-all.md), [`DotNet-All`](dotnet-all.md), [`NetFx-All`](netfx-all.md), [`XNA-All`](xna-all.md), [`DirectX-June2010`](directx-june2010.md) and [`VSTOR-2010`](vstor-2010.md). Each installs only what Windows does not have yet. The unofficial [`VCRedist-AIO`](vcredist-aio.md) is not part of it. For only the newest supported runtimes, use [`Runtimes-Current`](runtimes-current.md).

Like the other `*-All` packages, it downloads one small file because Scoop installs nothing without a download: the bucket's `LICENSE`, pinned to a commit. `scoop uninstall Runtimes-All` removes only this package.

**Global install only** (`scoop install -g`, elevated shell): the runtime is installed for the whole machine. `scoop uninstall` leaves it in place, because other programs use it; remove it in *Settings > Apps > Installed apps*.

[All packages](../../README.md#packages)
