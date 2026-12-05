# x96dbg

| | |
|---|---|
| Manifest | [`bucket/x96dbg.json`](../../bucket/x96dbg.json) |
| Upstream | see [`x64dbg`](x64dbg.md) |
| Install | `scoop install gesu/x96dbg` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=x96dbg) (`unigetui://package?manager=scoop&source=gesu&id=x96dbg`) |

An alias of [`x64dbg`](x64dbg.md): a package with nothing of its own that `depends` on it, so that `x96dbg`, the name of x64dbg's launcher (`x96dbg.exe`, which opens x64dbg or x32dbg to match the file you pick), finds the debugger too. The command `x96dbg` and the **x96dbg** shortcut come from `x64dbg` either way.

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall x96dbg` removes only the alias.

[All packages](../../README.md#packages)
