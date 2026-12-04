# TODO

Packages planned for the bucket, not added yet. When one is added, remove it from here (its page in [`docs/packages/`](docs/packages/README.md) and the [README](README.md) take over).

## Interactive fiction: Twine and Twee

[Twine](https://en.wikipedia.org/wiki/Twine_(software)) is a tool for interactive, nonlinear stories; Twee is its plain-text source notation, compiled into a playable HTML story.

- [ ] **`Twine`**: Twine 2 ([klembot/twinejs](https://github.com/klembot/twinejs), GPL-3.0, Electron, NSIS installer; 2.12.1 on 4 Dec 2026). Already in [extras/twine](https://github.com/ScoopInstaller/Extras/blob/master/bucket/twine.json), which only unpacks it and adds a shortcut: this package adds the check for a copy installed outside Scoop. Stories stay where Twine keeps them (`Documents\Twine`); verify where its preferences and story formats live. Row in [`docs/compared.md`](docs/compared.md).
- [ ] **`Twine-1`**: classic Twine 1, development stopped ([tweecode/twine](https://github.com/tweecode/twine), GPL-3.0). Decided: version 1.4.3, the last build (tag `v1.4.3`, 1 Jan 2022: `twine-1.4.3-win.exe`, 32-bit NSIS installer with Python 2.7 and wxPython 2.9). 1.4.2 on the [IF Archive](https://ifarchive.org/indexes/if-archive/programming/twine) is an older version, not a mirror. Settings live in the registry (`HKCU\Software\Twine`) and stories wherever the user saves them, so no `persist`. To check: whether the bundled `vcredist_x86.exe` (2013) is really needed or Python's own runtime suffices; whether it runs side by side with `Twine`.
- [ ] **`Tweego`**: command-line Twee compiler by Thomas Michael Edwards, author of SugarCube ([tmedwards/tweego](https://github.com/tmedwards/tweego), BSD-2-Clause; 2.1.1 from 2020, no commits since 2021). Download from GitHub Releases (`tweego-2.1.1-windows-x64.zip`, also `x86`); [motoslave.net/tweego](https://www.motoslave.net/tweego/) as a mirror. Supports Twee 3. Decided: keep the story formats bundled in the zip (2019: Harlowe 1–3, SugarCube 1–2, Snowman 1–2, Chapbook 1, Paperthin) and add a `storyformats` folder in `persist`, put on `TWEEGO_PATH`, for newer formats.
- [ ] **`Extwee`**: Twee 3 compiler and decompiler ([videlais/extwee](https://github.com/videlais/extwee), MIT; 2.4.3 on npm, Node.js 18.18 or later). Decided to add it for [Twee 3](https://github.com/iftechfoundation/twine-specs/blob/master/twee-3-specification.md) (a specification, nothing to install by itself). To decide: how to install an npm-only package with Scoop (`depends` on Node.js and `npm install` into `$dir`, or a bundled build if upstream ships one).

## Development

- [ ] **`NodeJS`** and **`NodeJS-LTS`**: [Node.js](https://nodejs.org/) (MIT), the current branch and the LTS branch, one package each; they cannot be installed together (both provide `node`, `npm` and `npx`). Needed by `Extwee`, which depends on `NodeJS-LTS`. Decided: global npm packages (`npm install -g`) and the npm cache stay where npm puts them by default (`%APPDATA%\npm`, `%LOCALAPPDATA%\npm-cache`), not in `persist` as in main/nodejs. To check: nodejs.org was blocked for research on 4 Dec 2026; main/nodejs and main/nodejs-lts both showed 26.14.0 that day, so find out whether 26 is LTS already or one checkver is wrong; the check for a copy installed outside Scoop (the official MSI).

## Hardware tools

- [ ] **Hard Disk Sentinel**: HDD/SSD health monitor ([hdsentinel.com](https://www.hdsentinel.com/), proprietary). All editions, one package each: Standard, Pro, Pro Portable and Trial. To decide: names (`Hard-Disk-Sentinel`, `-Pro`, `-Pro-Portable`, `-Trial`?), which editions are installers and which are archives, where the licence key and settings live (`persist`), whether they can be installed side by side.

## Android tools

- [ ] **QFIL**: Qualcomm Flash Image Loader (part of QPST, proprietary). Decided: built from the user's own copy of the file, with its signature checked. Waiting for that file. FLOSS alternatives already in the bucket: [`QDL`](docs/packages/qdl.md), [`EDLClient`](docs/packages/edlclient.md).
- [ ] **LibUsbDotNet**: .NET wrapper for libusb ([LibUsbDotNet/LibUsbDotNet](https://github.com/LibUsbDotNet/LibUsbDotNet)). Asked to look at next to [`libusb`](docs/packages/libusb.md) (already in the bucket). To decide: whether a package makes sense at all, since it is a library for developers (NuGet), not a program.

## Games

- [ ] **EasyAntiCheat_EOS**: Epic's anti-cheat service for games on Epic Online Services (proprietary). To check: where a standalone installer comes from (games normally ship and install it themselves), whether it can be installed and updated outside a game, global install (`-g`, it is a service).
- [ ] **`EVE-Console`**: portable build of [kernoeve/EveConsole](https://github.com/kernoeve/EveConsole) for EVE Online. Asked for despite security issues found while researching it: re-check them, and state them on the package page and in `notes`.
