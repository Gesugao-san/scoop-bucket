# PhysX-All

| | |
|---|---|
| Manifest | [`bucket/PhysX-All.json`](../../bucket/PhysX-All.json) |
| Upstream | [NVIDIA](https://www.nvidia.com/en-us/drivers/physx-system-software/) (proprietary) |
| Install | `scoop install -g gesu/PhysX-All           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=PhysX-All) (`unigetui://package?manager=scoop&source=gesu&id=PhysX-All`) |

Every NVIDIA PhysX runtime at once: a package that `depends` on [`PhysX`](physx.md) (SDK 2.7.1 and later) and [`PhysX-Legacy`](physx-legacy.md) (SDK 2.7.0 and earlier), which install side by side. Part of [`Steamworks-Common-Redistributables`](steamworks-common-redistributables.md).

**Global install only** (`scoop install -g`, elevated shell); Scoop installs the dependencies globally too. Like the other `*-All` packages, it downloads only the bucket's `LICENSE`, pinned to a commit. `scoop uninstall PhysX-All` removes only this package.

[All packages](../../README.md#packages)
