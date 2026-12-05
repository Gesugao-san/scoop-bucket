# SunVox

| | |
|---|---|
| Manifest | [`bucket/SunVox.json`](../../bucket/SunVox.json) |
| Upstream | [warmplace.ru](https://warmplace.ru/soft/sunvox/) (Alexander Zolotov, freeware) |
| Install | `scoop install gesu/SunVox` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=SunVox) (`unigetui://package?manager=scoop&source=gesu&id=SunVox`) |

SunVox: a modular synthesizer with a pattern-based sequencer (a tracker): you connect synth and effect modules on a canvas and play them from patterns. The zip comes with curves, effects, instruments and example songs. Free on desktop systems (the Android and iOS versions are paid); you may pass copies on freely, and there are no restrictions on what you make with it.

Downloads the zip from warmplace.ru, which holds the builds for every system SunVox runs on (about 40 MB). `pre_install` keeps only the Windows build for this machine and the shared folders. Upstream publishes no hash.

- **64-bit Windows**: **SunVox** and **SunVox (OpenGL)** (OpenGL graphics) in *Scoop Apps*.
- **32-bit Windows**: **SunVox** and **SunVox (lo-fi)** (16-bit fixed-point engine, for old and slow computers).

GUI only, so there are no commands on the PATH. Also for Vista and XP: the 32-bit build still runs there.

## Settings and data

SunVox reads `sunvox_config.ini` next to its exe first, then in `%APPDATA%`. `pre_install` creates an empty one next to the exe on first install, so the Preferences window saves there, and it is persisted in `%USERPROFILE%\scoop\persist\SunVox`. A config already in `%APPDATA%` is not used any more; copy it into the persist folder to keep it. `sunvox clearall` (what upstream's `reset_sunvox.bat` runs) resets the settings.

Save songs somewhere of your own: the app folder, examples included, is replaced on every update. `scoop update` stops while SunVox from this package runs.

[All packages](../../README.md#packages)
