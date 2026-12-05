# FastStone-Image-Viewer

| | |
|---|---|
| Manifest | [`bucket/FastStone-Image-Viewer.json`](../../bucket/FastStone-Image-Viewer.json) |
| Upstream | [faststone.org](https://www.faststone.org/FSViewerDetail.htm) (FastStone Soft, freeware for personal and educational use) |
| Install | `scoop install gesu/FastStone-Image-Viewer` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=FastStone-Image-Viewer) (`unigetui://package?manager=scoop&source=gesu&id=FastStone-Image-Viewer`) |

FastStone Image Viewer: a fast image browser and viewer with a full-screen mode, EXIF and RAW support, basic editing (crop, resize, colours, red-eye, text), batch conversion and renaming, comparison of up to four images, slideshows and printing. Free for personal and educational use; commercial use needs a licence from FastStone.

Downloads FastStone's portable zip (`FSViewer<version without dots>.zip` from `faststonesoft.net`, linked from the download page). FastStone publishes no hash; autoupdate hashes the download. Same file and hash as Scoop's Extras bucket ([`fsviewer`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/fsviewer.json), 8.5 as of December 2026), under another app name; Extras lists the license as *Unknown*.

## Settings and data

The portable build keeps its settings in `FSSettings.db` and the folder history in `HisFolderList.db` next to the exe; both are in `persist`, and `pre_install` creates them empty on first install, because Scoop would otherwise create folders of those names. Settings of an installed copy (in the registry and `%APPDATA%`) are not copied over. `scoop update` stops while the viewer runs. *Scoop Apps* gets **FastStone Image Viewer**.

## Conflicts

Do not install `extras/fsviewer` next to it: both write the same two files into their own folders, but use the same file associations if you set them.

[All packages](../../README.md#packages)
