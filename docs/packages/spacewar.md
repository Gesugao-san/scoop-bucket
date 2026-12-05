# Spacewar

| | |
|---|---|
| Manifest | [`bucket/Spacewar.json`](../../bucket/Spacewar.json) |
| Upstream | [Steam app 480](https://steamdb.info/app/480/) (Valve, free) |
| Install | `scoop install gesu/Spacewar` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Spacewar) (`unigetui://package?manager=scoop&source=gesu&id=Spacewar`) |

Spacewar: the example game of Valve's Steamworks SDK, a small two-player space shooter in the spirit of the 1962 original. Steam lists it as app 480 and anyone can install it for free; Steamworks developers use its app ID for testing (achievements, stats, lobbies and so on), which is why it also turns up in other games' setups. This package does what `steam://run/480` does, with install and uninstall through Scoop.

It works like [`PlanetSide-2`](planetside-2.md): the download is a tiny launcher script from this bucket, pinned to a commit, and Steam does the rest.

- `scoop install gesu/Spacewar` checks that Steam is installed, then opens Steam's install dialog (`steam://install/480`), where you choose the library; the download continues in Steam. If Spacewar is already installed in Steam, Scoop just starts keeping track of it.
- The `Spacewar` command and the **Spacewar** shortcut in *Scoop Apps* start it through Steam (`steam://rungameid/480`).
- `scoop uninstall Spacewar` asks Steam to remove it (`steam://uninstall/480`); Steam asks you to confirm.
- Steam keeps it updated, so the version is `steam` and Scoop has nothing to update.

[All packages](../../README.md#packages)
