# KeePassXC-Beta

| | |
|---|---|
| Manifest | [`bucket/KeePassXC-Beta.json`](../../bucket/KeePassXC-Beta.json) |
| Upstream | [keepassxreboot/keepassxc](https://github.com/keepassxreboot/keepassxc) (GPL-2.0 or GPL-3.0) |
| Install | `scoop install gesu/KeePassXC-Beta` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=KeePassXC-Beta) (`unigetui://package?manager=scoop&source=gesu&id=KeePassXC-Beta`) |

The beta builds of [KeePassXC](keepassxc.md): the newest release upstream publishes, beta or stable. Upstream ships betas before minor releases (`2.8.0-beta1` came before 2.8.0); between them there is nothing newer than the stable release, so today this package installs 2.8.0, the same as `KeePassXC`. Back up your databases before trying a beta: a beta may write a database format or settings the stable release does not read yet.

Everything else (portable settings in persist, the Visual C++ runtime, browser integration, autostart, SSH agent, the checks for upstream's MSI and for running copies, cleanup on uninstall) works as in [`KeePassXC`](keepassxc.md).

## Differences from KeePassXC

- **Version check:** `checkver` reads the newest entry of upstream's GitHub release list (`/releases`, not `/releases/latest`) and takes the version from its x64 zip, so it follows the betas (`2.8.0-beta1`), and a newer stable release too. Upstream's betas have `.DIGEST` files like the releases.
- **Settings:** kept in `%USERPROFILE%\scoop\persist\KeePassXC-Beta\config`, apart from the stable package's. A fresh install copies `keepassxc.ini` and `keepassxc_local.ini` from `KeePassXC`'s persist folder when it has them, otherwise from `%APPDATA%` and `%LOCALAPPDATA%`.
- **Shortcut:** *KeePassXC Beta* in *Scoop Apps*.
- **Mirror:** none. SourceForge's copy (`keepassxc.mirror`), the mirror of `KeePassXC`, skips the betas (it has no `2.8.0-beta1` folder).

## Only one of the two

`KeePassXC` and `KeePassXC-Beta` both add `keepassxc-cli` and register the same browser integration and autostart entry, so a fresh install of one stops while the other is installed (as `simplewall` and `simplewall-beta` do). To switch to the beta, uninstall the stable package; the beta copies its settings on install:

```powershell
scoop uninstall KeePassXC
scoop install gesu/KeePassXC-Beta
```

Going back does not copy anything, because settings written by a beta may not suit the older release. To take them along anyway, copy them before installing:

```cmd
scoop uninstall KeePassXC-Beta
mkdir "%USERPROFILE%\scoop\persist\KeePassXC\config"
copy "%USERPROFILE%\scoop\persist\KeePassXC-Beta\config\keepassxc*.ini" "%USERPROFILE%\scoop\persist\KeePassXC\config"
scoop install gesu/KeePassXC
```

```powershell
scoop uninstall KeePassXC-Beta
New-Item -ItemType Directory -Force "$env:USERPROFILE\scoop\persist\KeePassXC\config" | Out-Null
Copy-Item "$env:USERPROFILE\scoop\persist\KeePassXC-Beta\config\keepassxc*.ini" "$env:USERPROFILE\scoop\persist\KeePassXC\config"
scoop install gesu/KeePassXC
```

Neither Scoop's Extras nor its Versions bucket carries KeePassXC's betas.

[All packages](../../README.md#packages)
