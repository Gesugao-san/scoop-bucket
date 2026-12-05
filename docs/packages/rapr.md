# Rapr

| | |
|---|---|
| Manifest | [`bucket/Rapr.json`](../../bucket/Rapr.json) |
| Upstream | see [`DriverStore-Explorer`](driverstore-explorer.md) |
| Install | `scoop install gesu/Rapr` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Rapr) (`unigetui://package?manager=scoop&source=gesu&id=Rapr`) |

An alias of [`DriverStore-Explorer`](driverstore-explorer.md): a package with nothing of its own that `depends` on it, so that `Rapr`, the name of its exe (`Rapr.exe`) and of the project ([RAPR](https://github.com/lostindark/DriverStoreExplorer)), finds Driver Store Explorer too. The command is `rapr` either way.

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall Rapr` removes only the alias.

[All packages](../../README.md#packages)
