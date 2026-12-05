# DotNet-AspNetCore

| | |
|---|---|
| Manifest | [`bucket/DotNet-AspNetCore.json`](../../bucket/DotNet-AspNetCore.json) |
| Upstream | see [`DotNet-AspNetCore-11`](dotnet-aspnetcore-11.md) |
| Install | `scoop install -g gesu/DotNet-AspNetCore           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DotNet-AspNetCore) (`unigetui://package?manager=scoop&source=gesu&id=DotNet-AspNetCore`) |

An alias of the newest ASP.NET Core package, [`DotNet-AspNetCore-11`](dotnet-aspnetcore-11.md): a package with nothing of its own that `depends` on it, like [`DotNet`](dotnet.md) for the Desktop runtimes. When a newer line comes out, the alias moves to it and the older line stays installed. Its only download is the bucket's `LICENSE`, pinned to a commit. `scoop uninstall DotNet-AspNetCore` removes only the alias.

[All packages](../../README.md#packages)
