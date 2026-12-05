# Rodina-Demo

| | |
|---|---|
| Manifest | [`bucket/Rodina-Demo.json`](../../bucket/Rodina-Demo.json) |
| Upstream | [raptormeat.itch.io/rodina](https://raptormeat.itch.io/rodina) (Elliptic Games, demo free; full game on itch.io and [Steam](https://store.steampowered.com/app/314230/)) |
| Install | `scoop install gesu/Rodina-Demo` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Rodina-Demo) (`unigetui://package?manager=scoop&source=gesu&id=Rodina-Demo`) |

The free demo of Rodina 1.4: a space exploration game with a seamless, full-scale solar system, where you fly from deep space through the atmosphere to a planet's surface, explore procedural Xeno bases and fight on foot and in your ship. *Scoop Apps* gets **Rodina Demo**. Runs on Windows Vista and later with a DirectX 11 graphics card (the demo's README warns about Intel graphics).

## Download

itch.io hands out the demo only through a link that it makes on request and that expires after a minute, so a manifest cannot point at the file. The manifest's own download is a placeholder (the bucket's `LICENSE`, as aliases use), and `pre_install` asks itch.io for a fresh link (the same request as the page's *Download* button; no account needed), downloads `Rodina 1.4.zip` (128 MB) into Scoop's cache, checks it against the SHA-256 pinned in the manifest, and unpacks the game folder. A reinstall uses the cached zip. If itch.io ever serves a different file under the same version, the install stops instead of installing it.

The file is hosted on Cloudflare R2 (`*.r2.cloudflarestorage.com`) behind itch.io; both must be reachable. `checkver` reads the version from the file name on the itch.io page; there is no autoupdate, since a new version needs a new pinned hash.

## Prerequisites

The zip comes with a *Prerequisites - Install Me* folder (DirectX June 2010 and Visual C++ 2013 x86 setups). The package leaves it out and suggests this bucket's packages instead:

```powershell
scoop install -g gesu/DirectX-June2010 gesu/VCRedist-2013
```

## Saves

Where the demo keeps its saves has not been checked yet. If they turn out to be in the game folder, a later version of this package will persist them; until then, back them up before `scoop update` or `scoop uninstall`.

The full game (on itch.io with a Steam key, or on Steam as app 314230) is not packaged; the Steam demo is app 316050.

[All packages](../../README.md#packages)
