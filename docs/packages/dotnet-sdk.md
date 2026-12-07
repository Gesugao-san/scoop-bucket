# DotNet-SDK

| | |
|---|---|
| Manifest | [`bucket/DotNet-SDK.json`](../../bucket/DotNet-SDK.json) |
| Install | `scoop install -g gesu/DotNet-SDK` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DotNet-SDK) (`unigetui://package?manager=scoop&source=gesu&id=DotNet-SDK`) |

An alias of [`DotNet-SDK-11`](dotnet-sdk-11.md): a package with nothing of its own that `depends` on it, so that the name without a version gives the newest .NET SDK line. When a new line comes out, the alias moves to it. See [Aliases](../conventions.md#aliases).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall DotNet-SDK` removes only the alias: `DotNet-SDK-11` stays.

**Same name as Main's.** Scoop ignores the bucket in app names, so this alias and [`main/dotnet-sdk`](https://github.com/ScoopInstaller/Main/blob/master/bucket/dotnet-sdk.json) are one app to Scoop: while one is installed, installing the other says it is already installed. Main's copy also sets `DOTNET_ROOT`, which hides the machine-wide runtimes from programs; see [`DotNet-SDK-11`](dotnet-sdk-11.md#conflicts).

**Before 7 December 2026** `gesu/DotNet-SDK` was the real package; see the [changelog](../../CHANGELOG.md#2026-12-07-dotnet-sdk-is-now-dotnet-sdk-11).

[All packages](../../README.md#packages)
