# VSTOR

| | |
|---|---|
| Manifest | [`bucket/VSTOR.json`](../../bucket/VSTOR.json) |
| Install | `scoop install -g gesu/VSTOR` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VSTOR) (`unigetui://package?manager=scoop&source=gesu&id=VSTOR`) |

An alias of [`VSTOR-4`](vstor-4.md): a package with nothing of its own that `depends` on it, so that the name without a version gives the newest one. See [Aliases](../conventions.md#aliases).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall VSTOR` removes only the alias: `VSTOR-4` stays.

[All packages](../../README.md#packages)
