# NetFx-3

| | |
|---|---|
| Manifest | [`bucket/NetFx-3.json`](../../bucket/NetFx-3.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/dotnet/framework/install/dotnet-35-windows) (proprietary) |
| Install | `scoop install -g gesu/NetFx-3           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=NetFx-3) (`unigetui://package?manager=scoop&source=gesu&id=NetFx-3`) |

An alias of [`NetFx-3.5`](netfx-3.5.md): a package with nothing of its own that `depends` on it. It exists for the naming rule [`NetFx-4`](netfx-4.md) follows, where a name without a full version stands for the newest release of that line: the newest .NET Framework 3.x is 3.5 SP1, which also carries 2.0 and 3.0, and the Windows feature behind it is called `NetFx3`. A separate 3.0 package will never exist, since current Windows installs 2.0, 3.0 and 3.5 together.

`NetFx-3.5` stays the package that does the work, under the name people search for; [`NetFx-All`](netfx-all.md) depends on it directly. Like the `*-All` packages, this one downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download.

**Global install only** (`scoop install -g`, elevated shell); Scoop installs `NetFx-3.5` globally too. `scoop uninstall NetFx-3` removes only the alias: `NetFx-3.5` and the Windows feature stay.

[All packages](../../README.md#packages)
