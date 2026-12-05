# SumatraPDF

| | |
|---|---|
| Manifest | [`bucket/SumatraPDF.json`](../../bucket/SumatraPDF.json) |
| Upstream | [sumatrapdfreader.org](https://www.sumatrapdfreader.org/free-pdf-reader) ([sumatrapdfreader/sumatrapdf](https://github.com/sumatrapdfreader/sumatrapdf), GPL-3.0 with BSD-2-Clause parts) |
| Install | `scoop install gesu/SumatraPDF` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=SumatraPDF) (`unigetui://package?manager=scoop&source=gesu&id=SumatraPDF`) |

Small, fast reader for PDF, ePub, MOBI, FB2, CHM, XPS, DjVu and comic book archives (CBZ, CBR, CB7, CBT), with tabs and a command palette. The manifest installs upstream's official portable zip for x64, x86 and ARM64; each holds a single `SumatraPDF-<version>-<64|32|arm64>.exe`, which `pre_install` renames to `SumatraPDF.exe`, so the *SumatraPDF* shortcut in Scoop Apps, the `SumatraPDF` command and the registry entries below keep the same path across updates.

Upstream's license: most of `src` is GPL-3.0 ([`COPYING`](https://github.com/sumatrapdfreader/sumatrapdf/blob/HEAD/COPYING)), `src/utils` and `src/mui` are Simplified BSD ([`COPYING.BSD`](https://github.com/sumatrapdfreader/sumatrapdf/blob/HEAD/COPYING.BSD)), and per [`AUTHORS`](https://github.com/sumatrapdfreader/sumatrapdf/blob/HEAD/AUTHORS) section 13 of the AGPL-3.0 applies too, through MuPDF.

`checkver` reads the version from upstream's [download page](https://www.sumatrapdfreader.org/download-free-pdf-viewer); upstream publishes no hashes, so Excavator computes them from the downloaded zips. Releases are tagged `<version>rel` on GitHub, but the downloads are linked only from `sumatrapdfreader.org`. Pre-release builds (3.7 as of November 2026) are not packaged.

## Data in persist

SumatraPDF runs in portable mode when its exe is neither the copy its own installer registered nor under Program Files, which is the case in Scoop's app folder; it then keeps its data next to the exe:

| Persisted | What it holds |
|---|---|
| `SumatraPDF-settings.txt` | All settings, the list of recently opened files with their page, zoom and view, and the session restored at the next start |
| `sumatrapdfcache` | Thumbnails for the *Frequently read* list on the start page |

Both live in `%USERPROFILE%\scoop\persist\SumatraPDF`, survive updates, and are deleted only by `scoop uninstall -p`.

`pre_install` creates `SumatraPDF-settings.txt` on the first install, because Scoop would otherwise create a folder with that name. It holds only `CheckForUpdates = false`: SumatraPDF's own update check would offer to download a new version outside Scoop; update with `scoop update SumatraPDF`. SumatraPDF fills in every other setting with its defaults when it first saves the file.

If a SumatraPDF installed with upstream's installer has its settings in `%LOCALAPPDATA%\SumatraPDF\SumatraPDF-settings.txt`, the first install copies that file instead (with the update check turned off) and says so, so the history and settings carry over. The installed copy keeps its own file; the two are not synced afterwards. Thumbnails are not copied, SumatraPDF makes them again.

Install per user. In a global install (`-g`) the app folder is in `%ProgramData%\scoop`, and a user who cannot write there gets SumatraPDF's fallback: settings in `%LOCALAPPDATA%\SumatraPDF`, outside Scoop's persist.

## File associations

As for [NBT Studio](nbt-studio.md) and [Gale](gale.md), the manifest ships [registry templates](../../scripts/sumatrapdf) instead of touching the registry on its own; `post_install` fills in the install path. After install, run:

```cmd
reg import "%USERPROFILE%\scoop\apps\SumatraPDF\current\install-associations.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\SumatraPDF\current\install-associations.reg"
```

This registers *SumatraPDF (Scoop)* the way upstream's installer registers SumatraPDF (`RegisterForDefaultPrograms` and `RegisterForOpenWith` in [`src/RegistryInstaller.cpp`](https://github.com/sumatrapdfreader/sumatrapdf/blob/3.6.1rel/src/RegistryInstaller.cpp)), for the same 30 extensions: `.pdf`, `.xps`, `.oxps`, `.cbz`, `.cbr`, `.cb7`, `.cbt`, `.djvu`, `.chm`, `.mobi`, `.epub`, `.azw`, `.azw3`, `.azw4`, `.fb2`, `.fb2z`, `.prc` and the images `.tif`, `.tiff`, `.jp2`, `.png`, `.jpg`, `.jpeg`, `.tga`, `.gif`, `.avif`, `.heic`, `.heif`, `.jfif`, `.webp`:

- one ProgID per extension (`SumatraPDF.Scoop.pdf` and so on) with upstream's icons from the exe (books for ePub, a comic for CB* archives, a document for the rest), *Print* and *Print to* for PDF;
- an entry under `RegisteredApplications`, so it shows up in *Settings > Apps > Default apps*;
- an "Open with" entry for each extension.

No default changes by itself: pick *SumatraPDF (Scoop)* in *Default apps* or through "Open with" > *Always*. All names end in `.Scoop`, so the entries do not clash with those of a SumatraPDF installed with upstream's installer (`SumatraPDF.pdf`, `Software\SumatraPDF`). Paths point to `current`, so they survive updates. For a global install the templates write to `HKEY_LOCAL_MACHINE`. `scoop uninstall` imports `uninstall-associations.reg` and removes the entries; Windows then asks which app to use for the types SumatraPDF opened by default.

Explorer's preview pane and PDF thumbnails (`PdfPreview.dll`, `PdfFilter.dll`) come only with upstream's installer; the portable zip has no such DLLs.

## Compared with extras/sumatrapdf

The [Extras](https://github.com/ScoopInstaller/Extras) bucket's [`sumatrapdf`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/sumatrapdf.json) (3.6.1 as of November 2026) installs the same three zips (same SHA-256), also renames the exe, persists the same two items and creates the settings file with `CheckForUpdates = false`. It differs in that:

- it has no file associations;
- it does not copy the settings of an installed SumatraPDF;
- its `checkver` reads the [version history](https://www.sumatrapdfreader.org/docs/Version-history) page, which now starts with the unreleased 3.7; this manifest reads the download page.

### Switching from extras/sumatrapdf

Scoop is case-insensitive, so `extras/sumatrapdf` and `gesu/SumatraPDF` share the app and persist folders and cannot be installed side by side. Close SumatraPDF, then:

```powershell
scoop uninstall sumatrapdf        # without -p: settings and thumbnails stay in the persist folder
scoop install gesu/SumatraPDF
```

The new install finds the settings already in persist and uses them as they are.

## Copies installed without Scoop

A SumatraPDF installed with upstream's installer (`%LOCALAPPDATA%\SumatraPDF` or `%ProgramFiles%\SumatraPDF`) runs alongside this one: the Scoop copy is portable, keeps its own settings and registers under its own names, so the manifest does not stop for it. Only the first install copies its settings (see above). `scoop update` and `scoop uninstall` stop while SumatraPDF from the app folder is running (Scoop's own check).

## Mirror

None found: upstream links its downloads only on `sumatrapdfreader.org` (the `/dl/rel/` links redirect to `files.sumatrapdfreader.org`); GitHub has the `3.6.1rel` tag but no file at the release download URL, and SourceForge has no copy. winget downloads from the same host.

[All packages](../../README.md#packages)
