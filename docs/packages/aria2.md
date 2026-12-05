# aria2

| | |
|---|---|
| Manifest | [`bucket/aria2.json`](../../bucket/aria2.json) |
| Upstream | [aria2.github.io](https://aria2.github.io/) ([aria2/aria2](https://github.com/aria2/aria2), GPL-2.0-or-later) |
| Install | `scoop install gesu/aria2` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=aria2) (`unigetui://package?manager=scoop&source=gesu&id=aria2`) |

aria2: a command-line downloader for HTTP/HTTPS, FTP, SFTP, BitTorrent and Metalink that splits a download over several connections and mirrors. Command `aria2c`; *Scoop Apps* gets **aria2**, a micro-launcher (`aria2-help.cmd`) that shows a few common commands and `aria2c --help`.

## Scoop's download helper

The name is `aria2`, lowercase like [`7zip`](7zip.md), because Scoop looks for its download helper by that app name: with this package installed, Scoop downloads with aria2 (several connections per file) and falls back to its own downloader when aria2 fails. `scoop config aria2-enabled false` turns that off; `scoop config aria2-warning-enabled false` silences the warning Scoop prints about it. Scoop runs aria2 with `--no-conf`, so a personal config does not change how Scoop downloads.

Since Scoop ignores case and bucket in app names, `gesu/aria2` and `main/aria2` are one app: remove one before installing the other.

## Version

Downloads the official Windows build from the GitHub release (x64 and x86). The last release is 1.37.0 (November 2023); the version carries upstream's build number (`1.37.0-1`), as in Scoop's Main bucket. Upstream publishes no hash.

## Settings and data

aria2 reads `%USERPROFILE%\.aria2\aria2.conf` when you run it yourself, outside Scoop; the package does not create it.

## Conflicts

A fresh install stops while another Scoop app owns the `aria2c` command, and warns about an `aria2c.exe` on the PATH installed without Scoop.

[All packages](../../README.md#packages)
