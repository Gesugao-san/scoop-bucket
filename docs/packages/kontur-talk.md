# Kontur.Talk

| | |
|---|---|
| Manifest | [`bucket/Kontur-Talk.json`](../../bucket/Kontur-Talk.json) |
| Upstream | [kontur.ru/talk](https://kontur.ru/talk) (SKB Kontur, proprietary, [license agreement](https://kontur.ru/talk/oferta)) |
| Install | `scoop install gesu/Kontur-Talk` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Kontur-Talk) (`unigetui://package?manager=scoop&source=gesu&id=Kontur-Talk`) |

Desktop client of Kontur.Talk (*Толк*), SKB Kontur's platform for video meetings, webinars, team chats and whiteboards: it signs in to a `*.ktalk.ru` space or to an on-premise server, and adds what the browser version lacks, such as drawing on a shared screen and remote control of another participant's desktop. It is an Electron app (`ktalk.exe`); command `ktalk`, *Kontur.Talk* shortcut in Scoop Apps.

## Download and updates

The [download page](https://app.ktalk.ru/download/app) links `app.ktalk.ru/system/dist/download/<kind>`, which redirects to versioned files on `st.ktalk.host/ktalk-app/windows/`: a per-user NSIS installer for Windows 10 and 11 (`ktalk.<version>-win.exe`, built with electron-builder) and MSIs for x64 and ARM64. The manifest uses the NSIS installer: it holds both the x64 and the ARM64 app archive (`$PLUGINSDIR\app-64.7z`, `app-arm64.7z`), and upstream publishes its SHA-512 in `latest.yml`, while the MSIs have no published hash. Scoop downloads the installer (about 275 MB, both architectures) and unpacks only the archive for the machine, without running anything. There is no 32-bit build; Windows 7 and 8 get a separate, older installer (3.7.3 as of December 2026), which this manifest does not cover.

`checkver` reads `version:` from `app.ktalk.ru/system/dist/v2/windows/latest.yml`, the feed the app's own updater uses (it redirects to `st.ktalk.host/ktalk-app/windows/latest.yml`); autoupdate takes the hash from that file. No mirrors are known: `app.ktalk.ru` only redirects to `st.ktalk.host`.

The app has its own updater (electron-updater). It downloads an update only when the user agrees or turns on automatic download in its settings (off by default), and then runs Kontur's installer, which installs a second, per-user copy outside Scoop. Decline those updates and keep automatic download off; update with `scoop update Kontur-Talk`. The updater cannot be turned off from outside: the app's `app.asar` is protected by Electron's integrity check, so it cannot be patched.

## Settings and data

Sign-in, settings, logs and cache live in `%APPDATA%\ktalk` (Electron's user data folder, named after the app). Scoop does not persist them: they survive updates and `scoop uninstall`, and also `scoop uninstall -p`. A copy installed with Kontur's own installer uses the same folder, so moving to Scoop keeps the sign-in: uninstall that copy, then install this package. The app accepts `--user-data-path=<folder>`, which could keep everything in Scoop's persist folder, but the manifest does not use it: `ktalk://` links and autostart start the app without that switch, so they would open a second instance with an empty profile.

## Links and autostart

On every start the app registers `ktalk://` links for the current user (`HKCU\Software\Classes\ktalk`), pointing to the `ktalk.exe` it was started from: through the Scoop Apps shortcut that is the `current` folder, which stays valid across updates. *Start with Windows* in its settings adds the `Kontur.Talk` value to `HKCU\Software\Microsoft\Windows\CurrentVersion\Run` in the same way. `scoop uninstall` removes both if they point into this package (the autostart entry through [`Remove-AppHooks.ps1`](../../scripts/common/Remove-AppHooks.ps1)); `scoop update` leaves them. Until the first start, meeting links open in the browser.

## Copies installed without Scoop

A fresh install stops if Kontur.Talk is installed with Kontur's own installer: an uninstall entry named *Толк* (or *Толк &lt;version&gt;*) from *SKB Kontur*, per user (NSIS) or per machine (MSI); the Outlook add-in has a different name and does not count. Both copies would share `%APPDATA%\ktalk` and take `ktalk://` links and autostart from each other. Remove *Толк* in Settings > Apps first; its data stays and this package uses it. There is no [override](../conventions.md#programs-installed-outside-scoop): Scoop cannot take over either installer's copy.

## Other packages

Kontur.Talk is not in Scoop's Main or Extras buckets (checked in December 2026). The Arch User Repository has [`kontur-talk`](https://aur.archlinux.org/packages/kontur-talk), built from the Linux `.deb` on the same server.

[All packages](../../README.md#packages)
