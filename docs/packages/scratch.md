# Scratch

| | |
|---|---|
| Manifest | [`bucket/Scratch.json`](../../bucket/Scratch.json) |
| Upstream | [scratch.mit.edu/download](https://scratch.mit.edu/download) (Scratch Foundation, [scratch-desktop](https://github.com/scratchfoundation/scratch-desktop), AGPL-3.0) |
| Install | `scoop install gesu/Scratch   # conflicts with extras/scratch` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Scratch) (`unigetui://package?manager=scoop&source=gesu&id=Scratch`) |

Scratch 3, the Scratch Foundation's block-based programming editor for kids, as the official offline desktop app (*Scratch app*): the same editor as on [scratch.mit.edu](https://scratch.mit.edu), with its extensions (micro:bit, LEGO and others through Scratch Link), sprites, sounds and tutorials, without an account or a connection. [`TurboWarp`](turbowarp.md) is a faster modified editor for the same `.sb3` files.

**Portable.** The download is an electron-builder NSIS setup (32-bit only, as upstream ships it; it runs on 64-bit Windows). Scoop unpacks the setup, then the app archive inside it, so the setup never runs: no registry entries, no *Settings > Apps* entry, no admin rights, and `.sb3` files are not associated with Scratch (open them from *File > Load from your computer*). `checkver` follows the redirect of upstream's unversioned link (`Scratch Setup.exe`), as the Extras manifest does.

**Your data.** Settings and the project-recovery cache live in Electron's folder, `%APPDATA%\Scratch`, not in the app folder, so they survive updates and `scoop uninstall` and nothing is persisted. Projects are saved wherever you choose.

A copy from upstream's installer or the Microsoft Store can stay; the install warns about one registered in *Settings > Apps*, and both share `%APPDATA%\Scratch`. `scoop update` and `scoop uninstall` stop while Scratch is running ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)).

**Extras.** `extras/scratch` installs the same file the same way. This manifest adds the check for a copy from upstream's installer and the stop while Scratch runs, removes upstream's uninstaller folder (`$R0`) too, and states the license (AGPL-3.0, per the app's `package.json`) instead of *Freeware*. Both are named `scratch`, so only one can be installed: `scoop uninstall scratch` first (nothing is persisted, so nothing is lost).

[All packages](../../README.md#packages)
