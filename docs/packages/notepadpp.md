# NotepadPP

| | |
|---|---|
| Manifest | [`bucket/NotepadPP.json`](../../bucket/NotepadPP.json) |
| Upstream | [notepad-plus-plus.org](https://notepad-plus-plus.org) ([notepad-plus-plus/notepad-plus-plus](https://github.com/notepad-plus-plus/notepad-plus-plus), GPL-3.0 or later) |
| Install | `scoop install gesu/NotepadPP` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=NotepadPP) (`unigetui://package?manager=scoop&source=gesu&id=NotepadPP`) |

Notepad++: a source code editor and Notepad replacement for Windows, with syntax highlighting and folding for over 80 languages, tabs, split view, macros, regular-expression search across files and a plugin system (Plugins Admin). The name writes `++` as `PP`, as [`DismPP`](dismpp.md) does.

Downloads the portable zip from the GitHub release for x64, x86 or ARM64; autoupdate takes the hashes from upstream's `npp.<version>.checksums.sha256`. The command is `notepad++`.

## Settings and data

The portable zip carries `doLocalConf.xml`, so Notepad++ keeps everything next to its exe instead of `%APPDATA%\Notepad++`. Persisted in `%USERPROFILE%\scoop\persist\NotepadPP`: `config.xml`, `session.xml` (open files), `shortcuts.xml`, `stylers.xml`, `nativeLang.xml`, `userDefineLang.xml`, and the `backup`, `plugins`, `themes` and `userDefineLangs` folders. `pre_install` creates the missing files on first install (Notepad++ fills them in) and `stylers.xml` from `stylers.model.xml`.

Plugins installed with Plugins Admin land in the persisted `plugins` folder. On every update, the plugins bundled with the new version are copied into it first, so they stay current; plugins you added are kept.

Settings of an installed copy (`%APPDATA%\Notepad++`) are not copied over. To take them along, copy the files listed above from there into the persist folder while Notepad++ is closed.

## Updates

Notepad++'s own updater (WinGUp) stays off: the portable zip ships `disableNppAutoUpdate.xml`, and `pre_install` creates it if a later zip drops it. Update with `scoop update NotepadPP`; it stops while this copy of Notepad++ runs. *Scoop Apps* gets **Notepad++**.

## Conflicts

A fresh install stops while another Scoop app owns the `notepad++` command (such as `extras/notepadplusplus`), and warns about a `notepad++.exe` on the PATH installed without Scoop; the installed Notepad++ and this one can live side by side, but use separate settings.

[All packages](../../README.md#packages)
