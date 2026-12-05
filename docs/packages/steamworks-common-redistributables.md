# Steamworks-Common-Redistributables

| | |
|---|---|
| Manifest | [`bucket/Steamworks-Common-Redistributables.json`](../../bucket/Steamworks-Common-Redistributables.json) |
| Upstream | Valve's [App 228980](https://steamdb.info/app/228980/) (the original); here Microsoft, NVIDIA and OpenAL (proprietary) |
| Install | `scoop install -g gesu/Steamworks-Common-Redistributables           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Steamworks-Common-Redistributables) (`unigetui://package?manager=scoop&source=gesu&id=Steamworks-Common-Redistributables`) |

An **alias** of Steam's *Steamworks Common Redistributables*: a package with nothing of its own that installs, from official sources, every runtime that Steam can install for games, through this bucket's packages. It `depends` on [`Runtimes-All`](runtimes-all.md), [`OpenAL`](openal.md) and [`PhysX-All`](physx-all.md).

## What Steam's original is

*Steamworks Common Redistributables* ([App 228980](https://steamdb.info/app/228980/), type *Tool*) is not a program: it is a cache of runtime installers in `<library>\steamapps\common\Steamworks Shared\_CommonRedist`, one copy per Steam library, with an install script (`installscript.vdf`) for each runtime that Valve writes and keeps up to date. A game only ticks the runtimes it needs in the Steamworks admin panel; on the game's first start (*Running install script*) Steam runs those installers silently and records each success under `HKLM\SOFTWARE\Wow6432Node\Valve\Steam\Apps\CommonRedist\<runtime>\<version>`, so it does not run them again ([Steamworks docs](https://partner.steamgames.com/doc/features/common_redist)). Details in the [research note](../research/steamworks-common-redist.md).

Why an alias: the cache is installers only, several hundred MB per library, and Steam installs a runtime only when a game asks for it, on that game's first start, with Valve's choice of versions. This package installs them all at once, before any game, in their newest official builds, and keeps them updated with Scoop; it is also handy without Steam (GOG, other stores, old discs).

## Depot by depot

The 26 Windows depots of App 228980 (as SteamDB lists them) and what installs that runtime here:

| Steam depot | Here | Notes |
|---|---|---|
| VC 2005, 2008, 2010, 2012, 2013 | [`VCRedist-2005`](vcredist-2005.md) … [`VCRedist-2013`](vcredist-2013.md) | Microsoft's last standalone installers; Windows Update may bring newer builds, which the packages leave alone |
| VC 2015, 2017, 2019, 2022 | [`VCRedist-14`](vcredist-14.md) | One runtime since 2015: the newest v14 build replaces all four |
| DirectX Jun 2010 | [`DirectX-June2010`](directx-june2010.md) | Same package |
| .NET 3.5, .NET 3.5 Client Profile | [`NetFx-3.5`](netfx-3.5.md) | A Windows feature on current Windows; the Client Profile is a subset of the full 3.5 |
| .NET 4.0, 4.0 Client Profile, 4.5.2, 4.6, 4.7, 4.8 | [`NetFx-4`](netfx-4.md) | 4.8.1 is an in-place update of every 4.x (built into Windows 11) |
| XNA 3.0, 3.1, 4.0 | [`XNA-3.0`](xna-3.0.md), [`XNA-3.1`](xna-3.1.md), [`XNA-4`](xna-4.md) | 4.0 is the 4.0 Refresh |
| OpenAL 2.0.7.0 | [`OpenAL`](openal.md) | Same version |
| PhysX System Software 8.09.04, 9.12.1031, 9.13.1220, 9.14.0702 | [`PhysX`](physx.md) | One cumulative runtime, 9.26.0703, covers all four |

On top of Steam, it also installs what `Runtimes-All` adds: every [.NET](dotnet-all.md) line from 2.0 to 11, [VSTO 2010](vstor-2010.md), and [`PhysX-Legacy`](physx-legacy.md) for games from before 2008.

## What it does not do

- It does not touch Steam: no `Steamworks Shared` folder, no download of App 228980, and no `CommonRedist` registry keys. A game started afterwards still runs its install scripts once; each installer finds its runtime already installed and finishes quickly. Whether Steam counts an installer that reports *a newer version is installed* as done, or runs it again on every launch, is not tested.
- It does not remove Steam's cache: deleting `Steamworks Shared` frees space, but Steam downloads it again when a game needs it.
- It is not the unofficial all-in-one [`VCRedist-AIO`](vcredist-aio.md), which cannot be installed together with the `VCRedist-*` packages this one pulls in.

**Global install only** (`scoop install -g`, elevated shell); Scoop installs the dependencies globally too. Like the `*-All` packages, it downloads only the bucket's `LICENSE`, pinned to a commit. `scoop uninstall Steamworks-Common-Redistributables` removes only this package: the runtimes and their packages stay.

[All packages](../../README.md#packages)
