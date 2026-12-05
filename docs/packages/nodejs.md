# NodeJS

| | |
|---|---|
| Manifest | [`bucket/NodeJS.json`](../../bucket/NodeJS.json) |
| Upstream | [nodejs.org](https://nodejs.org) ([nodejs/node](https://github.com/nodejs/node), OpenJS Foundation, MIT) |
| Install | `scoop install gesu/NodeJS` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=NodeJS) (`unigetui://package?manager=scoop&source=gesu&id=NodeJS`) |

[Node.js](https://nodejs.org), the JavaScript runtime built on V8, with npm and npx: the newest stable release line: the Current line while one is out, otherwise the newest LTS line. [`NodeJS-LTS`](nodejs-lts.md) is the other line; only one of the two can be installed. On 4 December 2026 the newest stable line, 26 (*Lithium*), was also the LTS line, and the next one, 27, was out only as alphas (stable planned for 22 April 2027 in the [release schedule](https://github.com/nodejs/Release/blob/main/schedule.json)): so both packages had the same version, 26.14.0, until then.

Downloads the official 7z archives from nodejs.org (`node-v<version>-win-x64.7z` and `-win-arm64.7z`; there is no 32-bit Windows build any more). Excavator picks the first version in `index.json` without a pre-release suffix (it skips alphas such as `v27.0.0-alpha.0.2.0`); autoupdate takes the hashes from the release's `SHASUMS256.txt`. Used by [`Extwee`](extwee.md).

## Commands

`node`, `npm` and `npx` (`npm.cmd`, `npx.cmd` and their `.ps1` versions), from the app folder put on the `PATH` (`env_add_path`). No shortcut in Scoop Apps: Node.js is a console runtime, and `node` without arguments opens its interactive prompt.

## npm: global packages and cache

Global packages (`npm install -g`) go to `%APPDATA%\npm` and the npm cache to `%LOCALAPPDATA%\npm-cache`, as with the official installer, not into `persist` as in Main's manifests. The zip has no builtin npm config, so npm would otherwise put global packages next to `node.exe`, inside the version's folder, and lose them on every update: `post_install` writes `node_modules\npm\npmrc` with `prefix=${APPDATA}\npm`, the line the official installer ships. It also adds `%APPDATA%\npm` to the user `PATH` (in new consoles), so the commands of global packages work.

Both folders are outside the Scoop folder: they survive updates and switching between `NodeJS` and `NodeJS-LTS`, and are shared with any other Node.js on the machine. `scoop uninstall` leaves them, and leaves `%APPDATA%\npm` on the user `PATH`; remove it in *Settings > System > About > Advanced system settings > Environment Variables* if no Node.js is left.

## Conflicts

- **The other line.** A fresh install stops while `NodeJS-LTS` (or `main/nodejs-lts`, the same app to Scoop) is installed: both put `node`, `npm` and `npx` on the `PATH`. Run `scoop uninstall nodejs-lts` first; global packages stay.
- **Main's manifest of the same name.** [`main/nodejs`](https://github.com/ScoopInstaller/Main/blob/master/bucket/nodejs.json) is the same app to Scoop (see [Compared with other buckets](../compared.md)): uninstall it first. Its global packages are in its `persist` folder (`bin`); reinstall them with `npm install -g`.
- **The official installer.** The MSI puts its `node` on the system `PATH`, which comes before the user `PATH`, so it would answer instead of this one: a fresh install stops while *Node.js* is in *Settings > Apps*. Remove it first (global packages in `%APPDATA%\npm` stay and are used by this package), or run `$env:GESU_ALLOW_EXISTING = '1'` in the same shell to install anyway.

[All packages](../../README.md#packages)
