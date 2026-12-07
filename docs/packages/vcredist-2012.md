# VCRedist-2012

| | |
|---|---|
| Manifest | [`bucket/VCRedist-2012.json`](../../bucket/VCRedist-2012.json) |
| Install | `scoop install -g gesu/VCRedist-2012` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VCRedist-2012) (`unigetui://package?manager=scoop&source=gesu&id=VCRedist-2012`) |

An alias of [`VCRedist-11`](vcredist-11.md): a package with nothing of its own that `depends` on it, so that the old name keeps working after the package was renamed to `VCRedist-11` (versions are named by major, not by year). See [Aliases](../conventions.md#aliases).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall VCRedist-2012` removes only the alias: `VCRedist-11` stays.

**Before 7 December 2026** `gesu/VCRedist-2012` was the real package; see the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
