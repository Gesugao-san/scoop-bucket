# VSTOR-2010

| | |
|---|---|
| Manifest | [`bucket/VSTOR-2010.json`](../../bucket/VSTOR-2010.json) |
| Install | `scoop install -g gesu/VSTOR-2010` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VSTOR-2010) (`unigetui://package?manager=scoop&source=gesu&id=VSTOR-2010`) |

An alias of [`VSTOR-4`](vstor-4.md): a package with nothing of its own that `depends` on it, so that the old name keeps working after the package was renamed to `VSTOR-4` (versions are named by major, not by year). See [Aliases](../conventions.md#aliases).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall VSTOR-2010` removes only the alias: `VSTOR-4` stays.

**Before 7 December 2026** `gesu/VSTOR-2010` was the real package; see the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
