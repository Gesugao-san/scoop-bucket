# Steam

| | |
|---|---|
| Manifest | [`bucket/Steam.json`](../../bucket/Steam.json) |
| Upstream | [store.steampowered.com](https://store.steampowered.com/about/) (Valve, freeware) |
| Install | `scoop install gesu/Steam` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Steam) (`unigetui://package?manager=scoop&source=gesu&id=Steam`) |

Steam: Valve's game store, library, launcher and community client. *Scoop Apps* gets **Steam**; the command is `steam`. Games installed through Steam, the [`Spacewar`](spacewar.md) and [`PlanetSide-2`](planetside-2.md) packages included, work with it as with any Steam.

## How the package installs it

Downloads Valve's `SteamSetup.exe` and unpacks it (7-Zip) instead of running it: it is an NSIS installer around Steam's bootstrapper (`Steam.exe`), which downloads the client into its own folder on first start and keeps it updated from then on. So:

- the first start downloads Steam (a few hundred MB);
- Steam updates itself; the package version (`2.10.91.91`) is that of Valve's bootstrapper, which last changed in May 2024. Valve publishes it under one address with no version, so the hash is pinned and the bucket's hash check notices when Valve replaces it;
- Valve's `uninstall.exe` is left out: it deletes Steam's whole folder, which here would reach into the persisted games.

## Settings and data

Persisted in `%USERPROFILE%\scoop\persist\Steam`:

- `steamapps`: games of the default library (can be large); libraries on other drives stay where they are and are kept in this folder's `libraryfolders.vdf`;
- `config`: accounts and remembered logins, controller settings;
- `userdata`: per-account data (screenshots, local saves of many games, settings);
- `skins`.

`scoop uninstall Steam` keeps all of it; `scoop uninstall -p Steam` deletes it, games of the default library included. Steam also writes `HKCU\Software\Valve\Steam` and the `steam://` link handler, which stay after uninstall (harmless; Valve's uninstaller would remove them). `scoop update` and `scoop uninstall` stop while Steam runs: quit it with *Steam > Exit*.

## Moving from Valve's setup

A Steam installed with Valve's setup (*Steam* in the Uninstall list) owns the same registry keys and `steam://` links, so a fresh install stops. To move: quit Steam, copy `steamapps`, `userdata` and `config` from its folder (`%ProgramFiles(x86)%\Steam` by default) into `%USERPROFILE%\scoop\persist\Steam`, uninstall it in *Settings > Apps*, then install this package; games and logins carry over. Libraries on other drives (`D:\SteamLibrary` and the like) need no copying. `$env:GESU_ALLOW_EXISTING = '1'` lets both copies exist side by side instead (the one started last answers `steam://` links); that is not a takeover.

[All packages](../../README.md#packages)
