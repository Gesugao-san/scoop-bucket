# Twine

| | |
|---|---|
| Manifest | [`bucket/Twine.json`](../../bucket/Twine.json) |
| Install | `scoop install gesu/Twine` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Twine) (`unigetui://package?manager=scoop&source=gesu&id=Twine`) |

An alias of [`Twine-2`](twine-2.md): a package with nothing of its own that `depends` on it, so that the name without a version gives the newest one. See [Aliases](../conventions.md#aliases).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall Twine` removes only the alias: `Twine-2` stays.

**Before 7 December 2026** `gesu/Twine` was the real package; see the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
