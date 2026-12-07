# Twine-2

| | |
|---|---|
| Manifest | [`bucket/Twine-2.json`](../../bucket/Twine-2.json) |
| Upstream | [twinery.org](https://twinery.org) ([klembot/twinejs](https://github.com/klembot/twinejs), Chris Klimas, GPL-3.0) |
| Install | `scoop install gesu/Twine-2` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Twine-2) (`unigetui://package?manager=scoop&source=gesu&id=Twine-2`) |

[Twine](https://en.wikipedia.org/wiki/Twine_(software)) 2, a tool for interactive, nonlinear stories: a story is a map of passages joined by links, written in a story format's markup (Harlowe by default, SugarCube, Snowman or Chapbook), and published as a single HTML file that plays in any browser. This is the desktop (Electron) edition of the app that also runs [in the browser](https://twinery.org/2). For the classic Twine 1, see [`Twine-1`](twine-1.md); for compiling stories written as text files, [`Tweego`](tweego.md).

Downloads the official installer from the GitHub release (`Twine-2.12.1-Windows.exe`, electron-builder NSIS) and unpacks the app from it (`$PLUGINSDIR\app-64.7z`) without running it. Upstream builds Windows for x64 only ([`electron-builder.config.js`](https://github.com/klembot/twinejs/blob/2.12.1/electron-builder.config.js)); on ARM64 Windows it runs emulated. Upstream publishes no checksums, so autoupdate hashes the download itself. No mirror: twinery.org links to the same GitHub release.

## Shortcuts

*Scoop Apps* gets a **Twine** shortcut.

## Data

Twine keeps everything outside its program folder ([`story-directory.ts`](https://github.com/klembot/twinejs/blob/2.12.1/src/electron/main-process/story-directory.ts), [`json-file.ts`](https://github.com/klembot/twinejs/blob/2.12.1/src/electron/main-process/json-file.ts)), so nothing needs `persist`: the data survives updates, and `scoop uninstall --purge` does not delete it.

- `Documents\Twine\Stories`: the story library, one HTML file per story. *Twine > Set Story Library Folder* moves it.
- `Documents\Twine\Backups`: automatic backups of the library.
- `%APPDATA%\Twine`: preferences (`prefs.json`, `app-prefs.json`) and the story formats you added (`story-formats.json`).

A copy installed with Twine's own installer uses the same folders, so moving to this package keeps the stories and settings as they are.

*Twine > Check for Updates* only compares the version with twinery.org and opens the download page; update with `scoop update Twine-2` instead.

## Conflicts

Scoop's [Extras](https://github.com/ScoopInstaller/Extras) bucket has [`twine`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/twine.json) too (see [Compared with other buckets](../compared.md)). Scoop treats `extras/twine` and `gesu/Twine-2` as the same app: run `scoop uninstall twine` first, then install the other one. The data stays, since neither keeps it in the Scoop folder.

Before installing, the manifest stops if Twine 2 is installed with its own installer (an uninstall entry named `Twine 2.x.y`, per user or for all users): both copies would share `Documents\Twine` and `%APPDATA%\Twine`. There is no override, as Scoop cannot take over that copy. Remove it in *Settings > Apps* first; the stories and settings stay, and this copy uses them ([Moving from a standalone install](../migrating.md)). Twine 1's installer registers `Twine 1.4.3 (remove only)`, which is not a conflict: Twine 1 keeps its settings in the registry and its stories wherever you save them.

**Before 7 December 2026** this package was `Twine`. `Twine` is now an alias of this package. See the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
