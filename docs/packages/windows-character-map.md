# Windows-Character-Map

| | |
|---|---|
| Manifest | [`bucket/Windows-Character-Map.json`](../../bucket/Windows-Character-Map.json) |
| Upstream | Part of Windows (`%SystemRoot%\\System32\\charmap.exe`, Microsoft) |
| Install | `scoop install gesu/Windows-Character-Map` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Windows-Character-Map) (`unigetui://package?manager=scoop&source=gesu&id=Windows-Character-Map`) |

A Scoop Apps shortcut, *Character Map (Windows)*, to the Character Map built into Windows (`charmap.exe`). The program itself is part of Windows and cannot be packaged; this package only makes it show up among the apps Scoop has installed, like the other Scoop Apps shortcuts in this bucket.

Like an [alias](../conventions.md#aliases), it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `pre_install` stops if `charmap.exe` is missing (Windows editions without it) and writes a micro-launcher, `Windows-Character-Map.cmd`, that starts `%SystemRoot%\System32\charmap.exe`; `post_install` gives the shortcut charmap's own icon and makes it start minimised, so the launcher's console does not flash. `scoop uninstall` removes the shortcut; Windows keeps Character Map.

A modern replacement is [`Character-Map-UWP`](character-map-uwp.md); [BabelMap](https://www.babelstone.co.uk/Software/BabelMap.html), the most complete Unicode character map, is planned (`TODO.md`).

[All packages](../../README.md#packages)
