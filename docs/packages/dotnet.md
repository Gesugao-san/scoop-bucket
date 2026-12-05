# DotNet

| | |
|---|---|
| Manifest | [`bucket/DotNet.json`](../../bucket/DotNet.json) |
| Upstream | see the target package |
| Install | `scoop install -g gesu/DotNet           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DotNet) (`unigetui://package?manager=scoop&source=gesu&id=DotNet`) |

An alias with nothing of its own: it `depends` on [`DotNet-Desktop-11`](dotnet-desktop-11.md), the newest .NET line, the Desktop Runtime 11 (which carries the plain runtime too). It exists so that the plain name installs the newest version, like `NetFx-4` stands for the newest 4.x. When a newer line comes out, the alias moves to it and the older line stays installed, since lines install side by side. [`DotNet-All`](dotnet-all.md) installs every line.

**Global install only** (`scoop install -g`, elevated shell); Scoop installs `DotNet-Desktop-11` globally too. Like the `*-All` packages, it downloads only the bucket's `LICENSE`, pinned to a commit. `scoop uninstall DotNet` removes only the alias: `DotNet-Desktop-11` and the runtime stay.

[All packages](../../README.md#packages)
