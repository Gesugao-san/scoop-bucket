# KeePass

| | |
|---|---|
| Manifest | [`bucket/KeePass.json`](../../bucket/KeePass.json) |
| Upstream | [keepass.info](https://keepass.info/) (Dominik Reichl, GPL-2.0 or later; files on [SourceForge](https://sourceforge.net/projects/keepass/files/KeePass%202.x/)) |
| Install | `scoop install gesu/KeePass` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=KeePass) (`unigetui://package?manager=scoop&source=gesu&id=KeePass`) |

> **[`KeePassXC`](keepassxc.md) is the default here.** It has browser integration, an SSH agent, TOTP and passkeys built in, without plugins. Use KeePass when you need a plugin KeePassXC has no equivalent for.

KeePass Password Safe 2, the original KeePass, of which KeePassXC is a reimplementation. It runs on .NET Framework 4.x (part of Windows 10 and 11) and is extended with plugins; the one that matters for SSH is [KeeAgent](https://lechnology.com/software/keeagent/), which offers the keys in a database to Windows' OpenSSH agent and to Pageant, as KeePassXC does on its own. KeePass and KeePassXC read and write the same `.kdbx` databases, so both can be installed and used on the same files (not open for writing at once).

The package installs upstream's portable zip (`KeePass-<version>.zip`), not the installer. `KeePass` is on the `PATH` (for its [command line](https://keepass.info/help/base/cmdline.html), e.g. `KeePass "%USERPROFILE%\Documents\Passwords.kdbx"`), and the shortcut *KeePass* is in *Scoop Apps*.

## Settings and plugins

The portable edition keeps its settings in `KeePass.config.xml` next to `KeePass.exe`, as long as it can write there. That file, `Plugins` and `Languages` are persisted:

```
%USERPROFILE%\scoop\persist\KeePass
```

- **Plugins:** put `.plgx` or `.dll` files into `Plugins` there and restart KeePass. KeePass compiles `.plgx` plugins into `%LOCALAPPDATA%\KeePass\PluginCache`, outside the Scoop folder.
- **Languages:** put `.lngx` files from [keepass.info/translations.html](https://keepass.info/translations.html) into `Languages`.
- **First install:** the zip has no `KeePass.config.xml`, and for a persisted file it cannot find, Scoop would create a folder by that name. So `pre_install` writes one: a copy of `%APPDATA%\KeePass\KeePass.config.xml` when there is one (the settings of upstream's installer copy, or of [Extras' `keepass`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/keepass.json), which unpacks the installer); otherwise the empty configuration KeePass itself writes. The original stays where it was.
- **Hard link:** Scoop persists a file as a hard link, but KeePass saves its settings by writing a new file and swapping it in (*Tools > Options > Advanced > Use file transactions for writing configuration settings*, on by default), which leaves the copy in the persist folder behind. `pre_uninstall`, which Scoop runs before every update and uninstall, therefore copies the newer `KeePass.config.xml` from the app folder over the persisted one. Between updates the copy in the persist folder may be older than what KeePass uses; for a backup of the settings, copy `%USERPROFILE%\scoop\apps\KeePass\current\KeePass.config.xml`.
- **Global install:** in `%ProgramData%\scoop\apps`, ordinary users cannot write next to `KeePass.exe`, so KeePass falls back to `%APPDATA%\KeePass` for them, as the installer edition does.

Coming from Extras' `keepass`: it has the same app name and persists `Plugins` and `Languages` in the same folder, so `scoop uninstall keepass` and `scoop install gesu/KeePass` keep the plugins, and the settings are copied from `%APPDATA%\KeePass` as above.

## Programs installed outside Scoop

A fresh install stops (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)):

- when upstream's installer copy is installed (found by its uninstall entry, *KeePass Password Safe 2.x*): its settings stay in `%APPDATA%\KeePass`, which this copy does not use after the first install, and the two would compete for the `.kdbx` association and the autostart entry. `$env:GESU_ALLOW_EXISTING = '1'` only lets both copies exist side by side; it does not take the installer copy over. To move, uninstall it as in [Moving from a standalone install](../migrating.md): the settings are copied in on install as described above, and plugins and languages go into the persist folder by hand;
- when KeePass runs from anywhere ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)); `scoop update` and `scoop uninstall` check this in `pre_uninstall`.

## Updates

`checkver` reads the RSS feed of the `KeePass 2.x` folder on SourceForge, where upstream publishes its files (keepass.info links there), and takes the newest `KeePass-<version>.zip`. The SHA-1 SourceForge lists for 2.62 matches the downloaded zip; the SHA-256 in the manifest comes from that download. Upstream also publishes hashes and OpenPGP signatures on [keepass.info/integrity.html](https://keepass.info/integrity.html): for 2.62 the SHA-256 there matches the manifest, and the zip's signature (`integrity/v2/KeePass-2.62.zip.asc`) is good, made by Dominik Reichl's key `D950 4428 3EE9 48D9 11E8  B606 A4F7 62DC 58C6 F98E` (`integrity/DominikReichl.asc`). Autoupdate cannot read the hash from that page, because it prints hashes in groups of eight digits separated by spaces; Excavator takes the hash from the download instead. No mirror: SourceForge is upstream's own download host.

[All packages](../../README.md#packages)
