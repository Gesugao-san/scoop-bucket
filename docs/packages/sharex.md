# ShareX

| | |
|---|---|
| Manifest | [`bucket/ShareX.json`](../../bucket/ShareX.json) |
| Upstream | [getsharex.com](https://getsharex.com/) ([ShareX/ShareX](https://github.com/ShareX/ShareX), GPL-3.0 or later) |
| Install | `scoop install gesu/ShareX` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=ShareX) (`unigetui://package?manager=scoop&source=gesu&id=ShareX`) |

Screen capture and screen recording tool: regions, windows, scrolling capture, GIF and video recording (with the bundled `ffmpeg.exe`), OCR, a color picker and ruler, an image editor with annotations and effects, and uploads to dozens of image, file and URL-shortening services or to your own server, all tied to hotkeys and after-capture workflows. The shortcut *ShareX* is in *Scoop Apps*; `ShareX` is also on the `PATH` for its command line (`ShareX -RectangleRegion`, `ShareX -workflow "..."`).

The package installs upstream's portable zip. ShareX is built only for x64; the zip is a self-contained .NET app, so it needs no .NET runtime installed. Per-user install only: `scoop install -g` stops, because the persisted folder would be in `%ProgramData%\scoop`, which ordinary users cannot write to.

## Settings and data

The zip contains an empty `Portable` file, which makes ShareX keep everything next to `ShareX.exe`, in `ShareX\`: `ApplicationConfig.json`, `HotkeysConfig.json`, `UploadersConfig.json`, the history (`History.db`), image effects, logs, automatic backups of the settings, and the screenshots themselves (`ShareX\Screenshots`). That folder is persisted:

```
%USERPROFILE%\scoop\persist\ShareX\ShareX
```

`scoop uninstall -p ShareX` deletes it, screenshots included. To keep screenshots elsewhere, set *Application settings > Paths > Use custom screenshots folder*.

With the `Portable` file present, ShareX ignores `PersonalPath.cfg` and the `PersonalPath` policy, so [Extras' `sharex`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/sharex.json) persists an empty `PersonalPath.cfg` for nothing; it persists the same `ShareX` folder under the same app name, so switching keeps the data:

```powershell
scoop uninstall sharex
scoop install gesu/ShareX
```

(Extras also gives the license as `GPL-3.0-only`; ShareX's sources say *version 3 or any later version*.)

On a fresh install with an empty persist folder, the data of a ShareX installed without Scoop is copied in by [`scripts/sharex/Copy-StandaloneData.ps1`](../../scripts/sharex/Copy-StandaloneData.ps1). The folder is found the way ShareX finds it: the `PersonalPath` policy under `HKLM\` or `HKCU\SOFTWARE\ShareX`, then `PersonalPath.cfg` in `Documents\ShareX` (or in `%LOCALAPPDATA%\ShareX`, where older versions kept it), then `Documents\ShareX` itself. Everything is copied except `Screenshots`, `Logs` and `Backup`, which stay where they are; the originals are never changed. Past screenshots stay in the old folder, and new ones go to the persisted one unless *Use custom screenshots folder* points elsewhere (a copied `ApplicationConfig.json` keeps that setting).

## Updates inside ShareX

In portable mode ShareX's own update check only opens the download page. Turn it off in *Application settings > General > Automatically check for updates*; `scoop update ShareX` does the updating.

## Integration

*Application settings > Integration* (start with Windows, the *Upload with ShareX* and *Edit with ShareX* context menu entries, *Send To*, the `.sxcu` and `.sxie` file types, browser extension support for Chrome and Firefox) writes entries under `HKCU\Software` and shortcuts into the user's Startup and SendTo folders, all pointing to the `ShareX.exe` it runs from. Started from *Scoop Apps*, that is `%USERPROFILE%\scoop\apps\ShareX\current`, which survives updates.

`scoop uninstall` (not `scoop update`) removes these entries and shortcuts with [`scripts/sharex/Remove-Integration.ps1`](../../scripts/sharex/Remove-Integration.ps1), but only those that point into this package's folder; entries of another copy are left alone.

## Programs installed outside Scoop

A fresh install stops (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)):

- when ShareX from upstream's installer (Inno Setup, found by its uninstall entry `82E6AC09-0FEF-4390-AD9F-0DD3F5561EFC_is1`) or the [Steam edition](https://store.steampowered.com/app/400040/ShareX/) (`Steam App 400040`) is installed. Scoop cannot take either over, and two copies would fight over the single-instance lock, the hotkeys, the context menu and autostart. There is no override: uninstall it first (*Settings > Apps*, or in Steam); its data is copied as described above. The Microsoft Store edition is not detected;
- when ShareX or its browser host `ShareX_NativeMessagingHost` runs from anywhere ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)): a second ShareX would only hand its arguments to the running one. `scoop update` and `scoop uninstall` check this in `pre_uninstall`.

## Updates

`checkver` follows upstream's latest GitHub release. `autoupdate` gives no hash source: for GitHub release downloads Scoop takes the SHA-256 from the asset's `digest` in GitHub's API. Upstream also lists the SHA-256 of each file in the release notes; for 22.5.0 it matches the downloaded zip.

Mirror: SourceForge's automatic copy of the GitHub releases ([sharex.mirror](https://sourceforge.net/projects/sharex.mirror/)), not run by the developers; same SHA-256 as GitHub for 22.5.0 (see [Installing from a mirror](../mirrors.md)):

```powershell
.\bin\Use-Mirror.ps1 gesu/ShareX sourceforge
```

The UniGetUI icon and screenshots already exist under the ID `sharex` (shared with Extras' package), so this package needs no pull request there.

[All packages](../../README.md#packages)
