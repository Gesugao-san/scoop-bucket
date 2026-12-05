# XNA-All

| | |
|---|---|
| Manifest | [`bucket/XNA-All.json`](../../bucket/XNA-All.json) |
| Upstream | Microsoft (proprietary) |
| Install | `scoop install -g gesu/XNA-All           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=XNA-All) (`unigetui://package?manager=scoop&source=gesu&id=XNA-All`) |

Every XNA Framework runtime Microsoft still offers, at once: a package that `depends` on [`XNA-3.0`](xna-3.0.md), [`XNA-3.1`](xna-3.1.md) and [`XNA-4`](xna-4.md) (4.0 Refresh). The versions install side by side, and a game needs the one it was built with. Each installs only what is missing. Part of [`Runtimes-All`](runtimes-all.md).

XNA 2.0 is not included: Microsoft removed its download (the [Download Center archive](https://legacyupdate.net/download-center/download/15537/microsoft-xna-framework-redistributable-2.0) marks it deleted). XNA 1.0 had no separate Windows redistributable.

**Global install only** (`scoop install -g`, elevated shell); Scoop installs the dependencies globally too. Like the other `*-All` packages, it downloads only the bucket's `LICENSE`, pinned to a commit. `scoop uninstall XNA-All` removes only this package.

[All packages](../../README.md#packages)
