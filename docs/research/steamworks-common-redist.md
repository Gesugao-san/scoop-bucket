# Steamworks Common Redistributables

Research of 5 December 2026: what Steam's *Steamworks Common Redistributables* is, how Steam uses it, and how it lines up with this bucket's runtime packages.

## What it is

A *Tool* app on Steam, [App ID 228980](https://steamdb.info/app/228980/) (last update 7 July 2026 on SteamDB), also called *Steamworks Shared* or *CommonRedist*. It is not a program and cannot be started: it is a cache of Microsoft's (and NVIDIA's, OpenAL's) installers that Valve keeps, so that games can ask for a runtime instead of shipping their own installer. A game opts into a runtime in the Steamworks admin panel, and Steam installs it only if needed, on 64-bit Windows both the 64-bit and 32-bit builds ([Steamworks: Common Redistributables](https://partner.steamgames.com/doc/features/common_redist)).

Files live in `<library>\steamapps\common\Steamworks Shared\_CommonRedist\<runtime>\<version>\`, each with Valve's `installscript.vdf`. Each Steam library with such games gets its own copy; on the user's PC four libraries held about 3.2 GB of it in total.

## How Steam runs it

On a game's first start (*Running install script*), the Steam Client Service runs every install script the game's depots name, for example `_CommonRedist\vcredist\2012\installscript.vdf`, with the installer's silent switches (VC++ 2012: `/quiet /norestart`). A script whose installer exits with 0 writes a `HasRunKey` under

- `HKLM\SOFTWARE\Wow6432Node\Valve\Steam\Apps\CommonRedist\<runtime>\<version>` (64-bit Windows; without `Wow6432Node` on 32-bit),

and is not run again while that key exists. Deleting the key, or single subkeys, makes Steam run the installer again on the next start ([Steamworks docs](https://partner.steamgames.com/doc/features/common_redist), [install scripts](https://partner.steamgames.com/doc/sdk/installscripts)). An installer that keeps returning a non-zero code makes the script run on every launch. Steam logs these runs in its `logs` folder, one line per installer with `[AppID 228980]` and the exit code.

Deleting the `Steamworks Shared` folder, or "uninstalling" the app in BCU, only frees space: the installed runtimes stay, and Steam downloads the cache again when a game needs it.

## Depots and this bucket

26 Windows depots on SteamDB ([depots](https://steamdb.info/app/228980/depots/), sizes as listed there), against the packages here:

| Steam depot | Size | In this bucket |
|---|---|---|
| VC 2005, 2008, 2010, 2012, 2013 | 5.6–18.4 MiB each | [`VCRedist-2005`](../packages/vcredist-2005.md) … [`VCRedist-2013`](../packages/vcredist-2013.md) |
| VC 2015, 2017, 2019, 2022 | 24.5–28.4 MiB each | [`VCRedist-14`](../packages/vcredist-14.md) (one v14 runtime, newest build, replaces them all) |
| DirectX Jun 2010 | 98.2 MiB | [`DirectX-June2010`](../packages/directx-june2010.md) |
| .NET 3.5, 3.5 Client Profile | 231.5, 255.6 MiB | [`NetFx-3.5`](../packages/netfx-3.5.md) (Windows feature; Client Profile is a subset) |
| .NET 4.0, 4.0 Client Profile, 4.5.2, 4.6, 4.7, 4.8 | 41–112 MiB | [`NetFx-4`](../packages/netfx-4.md) (4.8.1, an in-place update of every 4.x) |
| XNA 3.0, 3.1, 4.0 | 6.7–7.6 MiB | [`XNA-3.0`](../packages/xna-3.0.md), [`XNA-3.1`](../packages/xna-3.1.md), [`XNA-4`](../packages/xna-4.md) |
| OpenAL 2.0.7.0 | 0.8 MiB | [`OpenAL`](../packages/openal.md) (2.0.7.0) |
| PhysX System Software 8.09.04, 9.12.1031, 9.13.1220, 9.14.0702 | 25–57 MiB | **none yet** |

So [`Runtimes-All`](../packages/runtimes-all.md) plus `OpenAL` covers everything Steam can install except NVIDIA PhysX System Software, which Steam keeps in four versions because older games want a specific one.

## Notes

- The bucket's packages do not write Steam's `CommonRedist` keys. A game started after them still runs its scripts once; each installer should find its runtime installed and exit quickly. Not tested: whether a script whose installer reports "a newer version is installed" counts as done or runs again on every launch.

[Back to the research index](README.md)
