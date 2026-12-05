# KeePassXC

| | |
|---|---|
| Manifest | [`bucket/KeePassXC.json`](../../bucket/KeePassXC.json) |
| Upstream | [keepassxc.org](https://keepassxc.org/) ([keepassxreboot/keepassxc](https://github.com/keepassxreboot/keepassxc), GPL-2.0 or GPL-3.0) |
| Install | `scoop install gesu/KeePassXC` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=KeePassXC) (`unigetui://package?manager=scoop&source=gesu&id=KeePassXC`) |

Cross-platform, community-driven password manager for KeePass databases (`.kdbx`), a fork of KeePassX. Besides passwords it keeps TOTP codes, passkeys, attachments and SSH keys, unlocks databases with a key file or a YubiKey (challenge-response), and fills logins in browsers through the [KeePassXC-Browser](https://keepassxc.org/download/#browser) extension. `keepassxc-cli` is on the `PATH`; the shortcut *KeePassXC* is in *Scoop Apps*.

The package installs upstream's portable zip, for x64 and ARM64 (there is no 32-bit build). For beta builds there is [`KeePassXC-Beta`](keepassxc-beta.md); only one of the two can be installed.

## Settings

The zip contains an empty `.portable` file, which makes KeePassXC keep its settings next to the executable, in `config\` (`keepassxc.ini`, `keepassxc_local.ini` and the browser integration's JSON files). That folder is persisted:

```
%USERPROFILE%\scoop\persist\KeePassXC\config
```

Databases are wherever you save them; Scoop never touches them, and `scoop uninstall -p` deletes only the settings.

On a fresh install with an empty persist folder, the settings of a copy from upstream's MSI (or of KeePassXC run without `.portable`), `%APPDATA%\KeePassXC\keepassxc.ini` and `%LOCALAPPDATA%\KeePassXC\keepassxc_local.ini`, are copied into it; the originals stay.

A global install (`scoop install -g`) lives in `%ProgramData%\scoop\apps`, which ordinary users cannot write to. KeePassXC enables portable mode only when it can write to `.portable`, so for them it falls back to its usual settings in `%APPDATA%` and `%LOCALAPPDATA%`: each user gets settings of their own, and the persisted folder is used only when KeePassXC runs elevated.

[Extras' `keepassxc`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/keepassxc.json) persists the same folder under the same app name, so switching keeps the settings:

```powershell
scoop uninstall keepassxc
scoop install gesu/KeePassXC
```

## Visual C++ runtime

Unlike upstream's MSI, the zip does not include the Visual C++ runtime (`vcruntime140.dll`, `msvcp140.dll`). The package suggests [`VCRedist-14`](vcredist-14.md) and warns on install if the runtime for its architecture is missing from `HKLM\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes`. `VCRedist-14` installs only globally, so it cannot be a `depends`:

```powershell
scoop install -g gesu/VCRedist-14   # elevated shell
```

Almost every Windows PC already has the runtime from some other program; then nothing needs to be done.

## Browser integration and autostart

*Settings > Browser Integration* writes a JSON file per browser into `config\` and points `HKCU\Software\{Google\Chrome, Chromium, Mozilla, Microsoft\Edge}\NativeMessagingHosts\org.keepassxc.keepassxc_browser` at it. The JSON names `keepassxc-proxy.exe` by the folder KeePassXC was started from; started from the *Scoop Apps* shortcut, that is `...\apps\KeePassXC\current`, which survives updates. With *Update native messaging manifest files at startup* (the *Advanced* tab of that page), KeePassXC also rewrites the paths whenever browser integration starts. Vivaldi and Brave use Chrome's key, Tor Browser uses Firefox's; other browsers need *Use a custom browser configuration location* in the same settings page.

*Settings > General > Automatically launch KeePassXC at system startup* writes the value `KeePassXC` under `HKCU\Software\Microsoft\Windows\CurrentVersion\Run`, also with the `current` path.

`scoop uninstall` (not `scoop update`) removes the autostart value and the four browser keys when they point into this package's folders; entries of another copy are left alone. The JSON files stay with the persisted settings.

While a browser is connected to KeePassXC, it keeps `keepassxc-proxy.exe` running from the app folder, so `scoop update` and `scoop uninstall` stop until both KeePassXC and the browser are closed.

## SSH agent

*Settings > SSH Agent* lets KeePassXC add the SSH keys stored in a database to an agent while the database is unlocked, and remove them when it locks. On Windows it talks to either:

- the OpenSSH agent built into Windows: start the *OpenSSH Authentication Agent* service once, from an elevated PowerShell:

  ```powershell
  Set-Service ssh-agent -StartupType Automatic
  Start-Service ssh-agent
  ```

  Windows' `ssh.exe` (and Git for Windows when configured with `core.sshCommand` set to it) then use the keys;
- Pageant, for [`PuTTY`](putty.md) and programs that speak its protocol: enable *Use Pageant* in the same settings page.

## Programs installed outside Scoop

A fresh install stops (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)):

- when upstream's MSI copy is installed (found by its uninstall entry). Scoop cannot take it over, and two copies would fight over the browser integration, the autostart entry and KeePassXC's single-instance lock. There is no override: uninstall it in *Settings > Apps* first; its settings are copied as described above;
- when `KeePassXC-Beta` is installed;
- when KeePassXC, `keepassxc-proxy` or `keepassxc-cli` runs from anywhere ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)); `scoop update` and `scoop uninstall` check this in `pre_uninstall`.

## Updates

`checkver` follows upstream's latest GitHub release; `autoupdate` takes the hash from the `.DIGEST` file upstream publishes next to each zip. The SHA-256 of 2.8.0 was checked against it and by downloading both zips.

Mirror: SourceForge's automatic copy of the GitHub releases ([keepassxc.mirror](https://sourceforge.net/projects/keepassxc.mirror/)), not run by the developers (see [Installing from a mirror](../mirrors.md)):

```powershell
.\bin\Use-Mirror.ps1 gesu/KeePassXC sourceforge
```

The UniGetUI icon and screenshots already exist under the ID `keepassxc` (shared with Extras' package), so this package needs no pull request there.

[All packages](../../README.md#packages)
