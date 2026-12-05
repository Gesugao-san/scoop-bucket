# Extwee

| | |
|---|---|
| Manifest | [`bucket/Extwee.json`](../../bucket/Extwee.json) |
| Upstream | [videlais/extwee](https://github.com/videlais/extwee) (Dan Cox, MIT), [npm](https://www.npmjs.com/package/extwee) |
| Install | `scoop install gesu/Extwee` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Extwee) (`unigetui://package?manager=scoop&source=gesu&id=Extwee`) |

Compiler and decompiler for [Twee 3](https://github.com/iftechfoundation/twine-specs/blob/master/twee-3-specification.md), the plain-text notation of Twine stories, written in JavaScript: it compiles Twee 3 into Twine 2 HTML (with a story format's `format.js`) or Twine 1 HTML (with a Twine 1 format's `engine.js`, `header.html` and `code.js`), and decompiles Twine 2 HTML back into Twee 3. Without arguments it reads its settings from `extwee.config.json` in the current folder. It is the other Twee 3 compiler next to [`Tweego`](tweego.md), and still maintained; Twee 3 itself is a specification, not a program.

Downloads the package tarball from the npm registry (`extwee-2.4.3.tgz`) and uses the self-contained CLI bundle in it, `dist\extwee.cjs`, which needs only Node.js's built-in modules, so nothing else is downloaded at install time (no `npm install`). `checkver` reads the latest version from the registry; Excavator computes the hash. Checked on Linux with Node.js 22: compiling a Twee 3 file with Tweego's Harlowe 3 format and decompiling the result both work.

## Node.js

Extwee runs on [Node.js](https://nodejs.org) 18.18 or later found on the `PATH`. The package suggests [`NodeJS-LTS`](nodejs-lts.md) (or [`NodeJS`](nodejs.md)) instead of depending on one of them, because the two cannot be installed together and any Node.js on the `PATH` will do; it warns on install when none is found:

```powershell
scoop install gesu/NodeJS-LTS
```

## Commands and shortcuts

- `extwee`: `extwee.cmd`, written at install time, runs `node dist\extwee.cjs` with the arguments given; Scoop puts a shim for it on the `PATH`.

*Scoop Apps* gets an **Extwee** shortcut. `extwee` without arguments looks for `extwee.config.json` and fails without one, so the shortcut opens `Extwee-help.cmd`, a micro-launcher that shows the version and examples and waits for a key.

## Story formats

Extwee bundles none: give one with `-s <format.js>`. [`Tweego`](tweego.md) has the 2019 formats in `%USERPROFILE%\scoop\apps\Tweego\current\storyformats\<format>\format.js`, and newer ones come from each format's site.

## Conflicts

Scoop's official buckets have no Extwee (checked Main, Extras, Games, Versions, Nonportable and Java on 4 December 2026). A copy installed with `npm install -g extwee` is a separate `extwee.cmd` in `%APPDATA%\npm`; both work, and whichever comes first on the `PATH` answers.

[All packages](../../README.md#packages)
