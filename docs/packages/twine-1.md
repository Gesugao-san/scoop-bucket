# Twine-1

| | |
|---|---|
| Manifest | [`bucket/Twine-1.json`](../../bucket/Twine-1.json) |
| Upstream | [tweecode/twine](https://github.com/tweecode/twine) (Chris Klimas and contributors, GPL-3.0) |
| Install | `scoop install gesu/Twine-1` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Twine-1) (`unigetui://package?manager=scoop&source=gesu&id=Twine-1`) |

Twine 1, the classic desktop edition of [Twine](https://en.wikipedia.org/wiki/Twine_(software)) written in Python with wxPython: stories are maps of passages in a `.tws` file, built into HTML with the Jonah, Sugarcane or Responsive story formats (and others added to `targets`). Development has stopped; [`Twine`](twine.md) (Twine 2) is its successor, and both can be installed side by side (shortcuts *Twine 1* and *Twine*). Kept for old `.tws` projects and the Twine 1 story formats. To compile stories written as text, see [`Tweego`](tweego.md), which also supports Twine 1 formats.

Downloads `twine-1.4.3-win.exe` from the GitHub release and unpacks it without running it. 1.4.3 (tag `v1.4.3`, built on 1 January 2022) is the last build of Twine 1; [twinery.org](https://twinery.org)'s last official release was 1.4.2, kept on the [IF Archive](https://ifarchive.org/indexes/if-archive/programming/twine). Upstream publishes no checksums; the hash was computed from the download. No `checkver`: nothing new will come.

## Dependencies

Twine 1 is a 32-bit py2exe build: it carries its own Python 2.7 and wxPython 2.9.5. The bundled `python27.dll` is already **2.7.18**, the last Python 2 release, so there is no newer Python 2 to give it, and a separate Python cannot replace it (the program is frozen into `library.zip`).

Python 2.7 and wxPython 2.9 are built with Visual Studio 2008 and load the **Visual C++ 2008 runtime** (`Microsoft.VC90.CRT`, x86) from the side-by-side store. Twine 1's own installer does not provide it: the `vcredist_x86.exe` inside it is the Visual C++ **2013** runtime (12.0.40664), which this package deletes as useless. The package suggests [`VCRedist-2008`](vcredist-2008.md), the last 2008 runtime (9.0.30729.6161, whose policy files serve programs built against older 9.0 builds), and warns on install if no 9.0 x86 runtime is in `%WINDIR%\WinSxS`. It cannot `depend` on it, because the runtime installs only globally:

```powershell
scoop install -g gesu/VCRedist-2008   # elevated shell
```

Many Windows installations already have a 2008 runtime from other programs.

## Data

- Settings: `HKCU\Software\Twine` in the registry (wxPython's `wx.Config('Twine')`, [`app.py`](https://github.com/tweecode/twine/blob/master/app.py)): last folder, recent files, preferences.
- Stories: `.tws` files wherever you save them; built stories as `.html` next to them.

Nothing is kept in the program folder, so there is no `persist`; `scoop uninstall --purge` leaves the settings in the registry.

Unlike Twine 1's own installer, this package does not register `.tws` files with Windows: open them with *File > Open Story* in Twine 1.

## Conflicts

No official Scoop bucket has Twine 1. Twine 1's own installer (for all users) registers *Twine 1.4.3 (remove only)* in `HKLM` and opens `.tws` files with its copy. Both copies work and share the settings in the registry, so the manifest only warns when that copy is installed; remove it in *Settings > Apps* if you want only this one.

Twine 2 ([`Twine`](twine.md)) is not a conflict: it keeps its data in other places.

[All packages](../../README.md#packages)
