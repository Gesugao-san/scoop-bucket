# NetFx

| | |
|---|---|
| Manifest | [`bucket/NetFx.json`](../../bucket/NetFx.json) |
| Upstream | see the target package |
| Install | `scoop install -g gesu/NetFx           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=NetFx) (`unigetui://package?manager=scoop&source=gesu&id=NetFx`) |

An alias with nothing of its own: it `depends` on [`NetFx-4`](netfx-4.md), the newest .NET Framework (4.8.1, an in-place update of every 4.x). It exists so that the plain name installs the newest version, like `NetFx-4` stands for the newest 4.x. [`NetFx-3`](netfx-3.md) is the alias for 3.x; [`NetFx-All`](netfx-all.md) installs both lines.

**Global install only** (`scoop install -g`, elevated shell); Scoop installs `NetFx-4` globally too. Like the `*-All` packages, it downloads only the bucket's `LICENSE`, pinned to a commit. `scoop uninstall NetFx` removes only the alias: `NetFx-4` and the runtime stay.

[All packages](../../README.md#packages)
