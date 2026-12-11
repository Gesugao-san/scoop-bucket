# wureset-script

| | |
|---|---|
| Manifest | [`bucket/wureset-script.json`](../../bucket/wureset-script.json) |
| Install | `scoop install gesu/wureset-script` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=wureset-script` |

An alias of [`Reset-Windows-Update-Tool-10`](reset-windows-update-tool-10.md): the batch (script) edition of Reset Windows Update Tool. A package with nothing of its own that `depends` on it, named after `wureset`, the short name upstream uses for its tools and site, so that searching for `wureset` finds every edition: [`wureset`](wureset.md) (the plain name, compiled), [`wureset-exe`](wureset-exe.md), [`wureset-script`](wureset-script.md), [`wureset-lite`](wureset-lite.md) and [`wureset-wsus`](wureset-wsus.md).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit. `scoop uninstall wureset-script` removes only the alias: `Reset-Windows-Update-Tool-10` stays.

Scoop ignores the bucket in app names: a package of the same name in another bucket would be the same app to Scoop. None was found in Scoop's Main or Extras when this alias was added.

[All packages](../../README.md#packages)
