# TODO

Packages planned for the bucket, not added yet. When one is added, remove it from here (its page in [`docs/packages/`](docs/packages/README.md) and the [README](README.md) take over).

## Interactive fiction: Twine and Twee

[Twine](https://en.wikipedia.org/wiki/Twine_(software)) is a tool for interactive, nonlinear stories; Twee is its plain-text source notation, compiled into a playable HTML story.

- [ ] **`Twine`**: Twine 2 ([klembot/twinejs](https://github.com/klembot/twinejs), GPL-3.0, Electron). Already in [extras/twine](https://github.com/ScoopInstaller/Extras/blob/master/bucket/twine.json) (2.12.1 when this was written): check what its manifest misses (data in `persist`, Scoop Apps shortcut, a copy installed outside Scoop) and note the difference in [`docs/compared.md`](docs/compared.md).
- [ ] **Twine 1**: the classic wxPython edition, development stopped ([tweecode/twine](https://github.com/tweecode/twine), [twinery.org](https://twinery.org)). 1.4.2 is the last official release; the GitHub repo mentions a 1.4.3, so check which is newest and where its Windows build lives. Mirror of 1.4.2: [IF Archive](https://ifarchive.org/indexes/if-archive/programming/twine). To decide: the package name (`Twine-1`?), whether it can be installed side by side with Twine 2, the license.
- [ ] **`Tweego`**: command-line Twee compiler by Thomas Michael Edwards, author of SugarCube ([motoslave.net/tweego](https://www.motoslave.net/tweego/), [tmedwards/tweego](https://github.com/tmedwards/tweego)). Compiles Twee into HTML with Twine 1 and Twine 2 story formats. To check: latest version, license, where the story formats go (bundled `storyformats/` vs. a folder in `persist`), `TWEEGO_PATH`.
- [ ] **Twee 3**: not a program but a [specification](https://github.com/iftechfoundation/twine-specs) of the Twee notation, so there is nothing to install by itself; Tweego supports it. To decide: whether other Twee 3 tools are worth a package (e.g. [Extwee](https://github.com/videlais/extwee)).

## Hardware tools

- [ ] **Hard Disk Sentinel**: HDD/SSD health monitor ([hdsentinel.com](https://www.hdsentinel.com/), proprietary). All editions, one package each: Standard, Pro, Pro Portable and Trial. To decide: names (`Hard-Disk-Sentinel`, `-Pro`, `-Pro-Portable`, `-Trial`?), which editions are installers and which are archives, where the licence key and settings live (`persist`), whether they can be installed side by side.

## Android tools

- [ ] **QFIL**: Qualcomm Flash Image Loader (part of QPST, proprietary). Decided: built from the user's own copy of the file, with its signature checked. Waiting for that file. FLOSS alternatives already in the bucket: [`QDL`](docs/packages/qdl.md), [`EDLClient`](docs/packages/edlclient.md).
- [ ] **LibUsbDotNet**: .NET wrapper for libusb ([LibUsbDotNet/LibUsbDotNet](https://github.com/LibUsbDotNet/LibUsbDotNet)). Asked to look at next to [`libusb`](docs/packages/libusb.md) (already in the bucket). To decide: whether a package makes sense at all, since it is a library for developers (NuGet), not a program.

## Games

- [ ] **EasyAntiCheat_EOS**: Epic's anti-cheat service for games on Epic Online Services (proprietary). To check: where a standalone installer comes from (games normally ship and install it themselves), whether it can be installed and updated outside a game, global install (`-g`, it is a service).
- [ ] **`EVE-Console`**: portable build of [kernoeve/EveConsole](https://github.com/kernoeve/EveConsole) for EVE Online. Asked for despite security issues found while researching it: re-check them, and state them on the package page and in `notes`.
