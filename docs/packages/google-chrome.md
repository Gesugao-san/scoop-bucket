# Google-Chrome

| | |
|---|---|
| Manifest | [`bucket/Google-Chrome.json`](../../bucket/Google-Chrome.json) |
| Upstream | [google.com/chrome](https://www.google.com/chrome/) (Google, freeware) |
| Install | `scoop install gesu/Google-Chrome` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Google-Chrome) (`unigetui://package?manager=scoop&source=gesu&id=Google-Chrome`) |

[Google Chrome](https://www.google.com/chrome/), unpacked from Google's offline installer (`Chrome-bin`), the same files the installer would put into Program Files; x64, x86, ARM64. Google publishes no portable build, so this copy has no Google Update: it never updates itself, `scoop update` does. The version and download links come from Google's update service; the package only moves to a version that Google ships for every architecture it installs.

## Profile and data

Bookmarks, history, open tabs, extensions and settings are in `%USERPROFILE%\scoop\persist\Google-Chrome\User Data`, passed to Chrome with `--user-data-dir`, so they survive updates and stay apart from the other Chrome channels and from an installed Chrome.

**Moving in.** On the first install, if that folder is empty, the package copies the profile of Google Chrome installed by Google (`%LOCALAPPDATA%\Google\Chrome\User Data`) into it, without caches; the original stays where it is. If that Chrome is running, the copy is skipped with a warning: close it and run `scoop update Google-Chrome -f`. **Saved passwords and cookies may not carry over**: Chrome encrypts them with a key tied to its installed copy (app-bound encryption), which this copy cannot use; turn on Chrome sync in the installed copy first and sign in here to get them back.

The *Scoop Apps* shortcut **Google Chrome** and the command `chrome` open that profile.

## Default browser

To open links from other programs in this profile, register it as a browser, then pick **Google Chrome (Scoop)** in *Settings > Apps > Default apps*. Nothing changes until you pick it:

```cmd
reg import "%USERPROFILE%\scoop\apps\Google-Chrome\current\install-default-browser.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\Google-Chrome\current\install-default-browser.reg"
```

Do not use the browser's own *Make default* button: it registers the exe without the profile folder. `scoop uninstall` removes the registration again.

## Other buckets

`extras/googlechrome`: same download; it passes no `--user-data-dir`, so its profile is the installed Chrome's `%LOCALAPPDATA%` folder, and it does not copy or register anything. Different app name, so both can be installed.

[All packages](../../README.md#packages)
