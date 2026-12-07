# DotNet-Desktop

| | |
|---|---|
| Manifest | [`bucket/DotNet-Desktop.json`](../../bucket/DotNet-Desktop.json) |
| Install | `scoop install -g gesu/DotNet-Desktop` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DotNet-Desktop) (`unigetui://package?manager=scoop&source=gesu&id=DotNet-Desktop`) |

An alias of [`DotNet-Desktop-11`](dotnet-desktop-11.md): a package with nothing of its own that `depends` on it, so that the name without a version gives the newest one. See [Aliases](../conventions.md#aliases).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall DotNet-Desktop` removes only the alias: `DotNet-Desktop-11` stays.

[All packages](../../README.md#packages)
