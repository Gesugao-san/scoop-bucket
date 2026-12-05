# XNA

| | |
|---|---|
| Manifest | [`bucket/XNA.json`](../../bucket/XNA.json) |
| Upstream | see the target package |
| Install | `scoop install -g gesu/XNA           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=XNA) (`unigetui://package?manager=scoop&source=gesu&id=XNA`) |

An alias with nothing of its own: it `depends` on [`XNA-4`](xna-4.md), the newest XNA Framework, 4.0 Refresh (Microsoft ended XNA in 2013). It exists so that the plain name installs the newest version, like `NetFx-4` stands for the newest 4.x. [`XNA-All`](xna-all.md) installs 3.0 and 3.1 too.

**Global install only** (`scoop install -g`, elevated shell); Scoop installs `XNA-4` globally too. Like the `*-All` packages, it downloads only the bucket's `LICENSE`, pinned to a commit. `scoop uninstall XNA` removes only the alias: `XNA-4` and the runtime stay.

[All packages](../../README.md#packages)
