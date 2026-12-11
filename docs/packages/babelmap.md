# BabelMap

| | |
|---|---|
| Manifest | [`bucket/BabelMap.json`](../../bucket/BabelMap.json) |
| Upstream | [babelstone.co.uk](https://www.babelstone.co.uk/Software/BabelMap.html) (Andrew West, freeware) |
| Install | `scoop install gesu/BabelMap   # conflicts with extras/babelmap` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=BabelMap) (`unigetui://package?manager=scoop&source=gesu&id=BabelMap`) |

[BabelMap](https://www.babelstone.co.uk/Software/BabelMap.html), Andrew West's Unicode character map: every Unicode block (Unicode 16 in version 16.0.0.x), search by character name or code point, font coverage analysis, composite fonts, and lookups for Han ideographs (radicals, readings) and other scripts. *BabelMap* shortcut in Scoop Apps, `BabelMap` on the `PATH`.

Portable: the zip holds a single 32-bit `BabelMap.exe`. Options are kept in the registry (`HKCU`), not next to the exe, so `persist` has nothing to keep and they survive uninstalls. BabelStone serves the newest build at an **unversioned URL** (`Download/BabelMap.zip`) and keeps no older ones (apart from BabelMap9X for Windows 9x), so the hash only holds until the next release: `checkver` reads the version from the BabelMap page, Excavator then re-hashes the zip, and in the hours between a release and that run `scoop install` stops with a hash mismatch. The author does not support third-party distributions; this package only downloads his own zip.

The same author's text editor, BabelPad, is not packaged yet. Other character maps in the bucket: [`Character-Map-UWP`](character-map-uwp.md) (modern, Store app) and [`Windows-Character-Map`](windows-character-map.md) (shortcut to the built-in one). Extras has [`babelmap`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/babelmap.json) with the same zip; see [compared](../compared.md).

[All packages](../../README.md#packages)
