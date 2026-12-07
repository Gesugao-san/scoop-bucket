# Firefox-Nightly

| | |
|---|---|
| Manifest | [`bucket/Firefox-Nightly.json`](../../bucket/Firefox-Nightly.json) |
| Upstream | [mozilla.org](https://www.mozilla.org/firefox/) ([mozilla-firefox/firefox](https://github.com/mozilla-firefox/firefox), MPL-2.0) |
| Install | `scoop install gesu/Firefox-Nightly` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Firefox-Nightly) (`unigetui://package?manager=scoop&source=gesu&id=Firefox-Nightly`) |

[Firefox Nightly](https://www.mozilla.org/firefox/), daily builds from mozilla-central, in English (en-US); x64, x86 and ARM64. Unpacked from Mozilla's installer (`core`) on archive.mozilla.org, with hashes from Mozilla's checksums files. Firefox's own updater is turned off with `distribution\policies.json` (`DisableAppUpdate`), because it would change files inside Scoop's version folder: `scoop update` does the updates. Other languages: install a language pack from addons.mozilla.org.

## Profile and data

Bookmarks, history, open tabs, extensions, passwords and settings are in `%USERPROFILE%\scoop\persist\Firefox-Nightly\profile`, opened with `-profile`, so they survive updates and stay apart from other Firefox channels and an installed Firefox. `distribution` (enterprise policies) is persisted too, and files in `persist\Firefox-Nightly\addition` are copied into the app folder on every install, as in Extras.

**Moving in.** On the first install, if `profile` is empty, the package copies the profile named `default-nightly` from `%APPDATA%\Mozilla\Firefox\profiles.ini`, the one Firefox Nightly installed by Mozilla uses, into it; the original stays where it is. Everything comes along, passwords included (a primary password stays the same). If any Firefox is running, the copy is skipped with a warning: close it and run `scoop update Firefox-Nightly -f`.

**Coming from `versions/firefox-nightly`**: Scoop sees the same app name, so `scoop uninstall firefox-nightly` and `scoop install gesu/Firefox-Nightly` keep using the same persist folder: nothing to move. The *Firefox Nightly Profile Manager* shortcut opens Firefox's profile manager (`-P`) if you need another profile.

The *Scoop Apps* shortcut **Firefox Nightly** and the command `firefox-nightly` open that profile.

## Default browser

To open links from other programs in this profile, register it as a browser, then pick **Firefox Nightly (Scoop)** in *Settings > Apps > Default apps*. Nothing changes until you pick it:

```cmd
reg import "%USERPROFILE%\scoop\apps\Firefox-Nightly\current\install-default-browser.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\Firefox-Nightly\current\install-default-browser.reg"
```

Do not use the browser's own *Make default* button: it registers the exe without the profile folder. `scoop uninstall` removes the registration again.

## Other buckets

`versions/firefox-nightly`: same download and persist folders. Here: the shortcut and command open the persisted profile directly (`-profile`) instead of registering a *Scoop* profile and asking you to make it the default; Firefox's updater is off; copies an installed Firefox's profile; registers as a browser. Same app name, so only one of them can be installed.

[All packages](../../README.md#packages)
