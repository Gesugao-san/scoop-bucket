# TODO

Packages planned for the bucket, not added yet. When one is added, remove it from here (its page in [`docs/packages/`](docs/packages/README.md) and the [README](README.md) take over).

## Interactive fiction: Twine and Twee

[Twine](https://en.wikipedia.org/wiki/Twine_(software)) is a tool for interactive, nonlinear stories; Twee is its plain-text source notation, compiled into a playable HTML story.

- [ ] **`Twine`**: Twine 2 ([klembot/twinejs](https://github.com/klembot/twinejs), GPL-3.0, Electron). Already in [extras/twine](https://github.com/ScoopInstaller/Extras/blob/master/bucket/twine.json) (2.12.1 when this was written): check what its manifest misses (data in `persist`, Scoop Apps shortcut, a copy installed outside Scoop) and note the difference in [`docs/compared.md`](docs/compared.md).
- [ ] **Twine 1**: the classic wxPython edition, development stopped ([tweecode/twine](https://github.com/tweecode/twine), [twinery.org](https://twinery.org)). 1.4.2 is the last official release; the GitHub repo mentions a 1.4.3, so check which is newest and where its Windows build lives. Mirror of 1.4.2: [IF Archive](https://ifarchive.org/indexes/if-archive/programming/twine). To decide: the package name (`Twine-1`?), whether it can be installed side by side with Twine 2, the license.
- [ ] **`Tweego`**: command-line Twee compiler by Thomas Michael Edwards, author of SugarCube ([motoslave.net/tweego](https://www.motoslave.net/tweego/), [tmedwards/tweego](https://github.com/tmedwards/tweego)). Compiles Twee into HTML with Twine 1 and Twine 2 story formats. To check: latest version, license, where the story formats go (bundled `storyformats/` vs. a folder in `persist`), `TWEEGO_PATH`.
- [ ] **Twee 3**: not a program but a [specification](https://github.com/iftechfoundation/twine-specs) of the Twee notation, so there is nothing to install by itself; Tweego supports it. To decide: whether other Twee 3 tools are worth a package (e.g. [Extwee](https://github.com/videlais/extwee)).
