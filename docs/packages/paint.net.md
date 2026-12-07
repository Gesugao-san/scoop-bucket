# Paint.NET

| | |
|---|---|
| Manifest | [`bucket/Paint.NET.json`](../../bucket/Paint.NET.json) |
| Install | `scoop install gesu/Paint.NET` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Paint.NET) (`unigetui://package?manager=scoop&source=gesu&id=Paint.NET`) |

An alias of [`Paint.NET-5`](paint.net-5.md): a package with nothing of its own that `depends` on it, so that the name without a version gives the newest one. See [Aliases](../conventions.md#aliases).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall Paint.NET` removes only the alias: `Paint.NET-5` stays.

**Before 7 December 2026** `gesu/Paint.NET` was the real package; see the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
