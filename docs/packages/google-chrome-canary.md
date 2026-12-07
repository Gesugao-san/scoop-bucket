# Google-Chrome-Canary

| | |
|---|---|
| Manifest | [`bucket/Google-Chrome-Canary.json`](../../bucket/Google-Chrome-Canary.json) |
| Upstream | [google.com/chrome](https://www.google.com/chrome/) (Google, freeware) |
| Install | `scoop install gesu/Google-Chrome-Canary` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Google-Chrome-Canary) (`unigetui://package?manager=scoop&source=gesu&id=Google-Chrome-Canary`) |

[Google Chrome Canary](https://www.google.com/chrome/), the canary channel, unpacked from Google's offline installer (`Chrome-bin`), the same files the installer would put into Program Files; x64, ARM64. Google publishes no portable build, so this copy has no Google Update: it never updates itself, `scoop update` does. The version and download links come from Google's update service; the package only moves to a version that Google ships for every architecture it installs (32-bit builds lag behind, so x86 is left out).

## Profile and data

Bookmarks, history, open tabs, extensions and settings are in `%USERPROFILE%\scoop\persist\Google-Chrome-Canary\User Data`, passed to Chrome with `--user-data-dir`, so they survive updates and stay apart from the other Chrome channels and from an installed Chrome.

**Moving in.** On the first install, if that folder is empty, the package copies the profile of Google Chrome Canary installed by Google (`%LOCALAPPDATA%\Google\Chrome SxS\User Data`) into it, without caches; the original stays where it is. If that Chrome is running, the copy is skipped with a warning: close it and run `scoop update Google-Chrome-Canary -f`. **Saved passwords and cookies may not carry over**: Chrome encrypts them with a key tied to its installed copy (app-bound encryption), which this copy cannot use; turn on Chrome sync in the installed copy first and sign in here to get them back.

The *Scoop Apps* shortcut **Google Chrome Canary** and the command `chrome-canary` open that profile.

## Default browser

To open links from other programs in this profile, register it as a browser, then pick **Google Chrome Canary (Scoop)** in *Settings > Apps > Default apps*. Nothing changes until you pick it:

```cmd
reg import "%USERPROFILE%\scoop\apps\Google-Chrome-Canary\current\install-default-browser.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\Google-Chrome-Canary\current\install-default-browser.reg"
```

Do not use the browser's own *Make default* button: it registers the exe without the profile folder. `scoop uninstall` removes the registration again.

## Other buckets

`versions/googlechrome-canary`: same download; no `--user-data-dir`, so the profile folder is whatever Chrome picks for an unpacked copy (possibly the stable channel's) and its architectures can disagree on the version. Different app name, so both can be installed.

[All packages](../../README.md#packages)
