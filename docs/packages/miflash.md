# MiFlash

| | |
|---|---|
| Manifest | [`bucket/MiFlash.json`](../../bucket/MiFlash.json) |
| Install | `scoop install gesu/MiFlash` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=MiFlash) (`unigetui://package?manager=scoop&source=gesu&id=MiFlash`) |

An alias of [`MiFlash-2022`](miflash-2022.md): a package with nothing of its own that `depends` on it, so that the name without a version gives the newest one. See [Aliases](../conventions.md#aliases).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall MiFlash` removes only the alias: `MiFlash-2022` stays.

**Warning:** MiFlash 2022 was never published on Xiaomi's own servers; the last official build is gesu/MiFlash-2020.

**Before 7 December 2026** `gesu/MiFlash` was the real package; see the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
