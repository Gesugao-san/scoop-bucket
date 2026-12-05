# Python-3

| | |
|---|---|
| Manifest | [`bucket/Python-3.json`](../../bucket/Python-3.json) |
| Upstream | [python.org](https://www.python.org) (Python Software Foundation, PSF-2.0) |
| Install | `scoop install gesu/Python-3` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Python-3) (`unigetui://package?manager=scoop&source=gesu&id=Python-3`) |

[Python](https://www.python.org) 3, the newest release, with pip, IDLE, the `py` launcher, Tkinter and the documentation: the same files the official installer puts on disk. UniGetUI's **Pip** source uses it. [`Python`](python.md) is an alias of this package, for those who look for the plain name. Python 2.7 is the separate package [`Python-2`](python-2.md); the two can be installed side by side.

Downloads the official installer for the machine's architecture (`python-<version>-amd64.exe`, `python-<version>.exe`, `python-<version>-arm64.exe`) and does not run it: the installer is a WiX bundle, which Scoop unpacks with `dark` (installed on demand as a Scoop helper), and each MSI inside with `lessmsi`. `path.msi` (it edits `PATH`), `pip.msi` and `appendpath.msi` (no files) are left out; pip is installed by `ensurepip` after install. Excavator reads the version from python.org's Windows downloads page and takes the hashes from the `.spdx.json` file next to each installer, which python.org publishes with SHA-256 checksums. Same files and hashes as Scoop's Main bucket ([`python`](https://github.com/ScoopInstaller/Main/blob/master/bucket/python.json), 3.15.2 as of December 2026).

## Commands and shortcuts

- `python`, `python3`, `pythonw`: the interpreter (the app folder is on the `PATH`, as with the installer's *Add to PATH*).
- `pip` and commands of packages installed with pip: from `Scripts`, also on the `PATH`.
- `py`: the Python launcher; `py -2` finds [`Python-2`](python-2.md) once both are registered (below).
- `idle`, `idle3`: the IDLE editor.

*Scoop Apps* gets **IDLE (Python 3)** and **Python 3** (the interactive interpreter).

## Settings and data

`pip install` puts packages into `Lib\site-packages` and their commands into `Scripts`; both are in `persist`, so they survive updates. A minor update (3.15 to 3.16) keeps them, but compiled modules are built for one minor version: reinstall them (`pip freeze` before, `pip install -r` after). `pip install --user` uses `%APPDATA%\Python\Python315` instead, outside Scoop. `post_install` keeps a `.keep` file in `Scripts`: pip moves the whole folder when it upgrades itself and every file is its own, which would break the persist junction.

## Registering with Windows (PEP 514)

The official installer registers Python under `HKCU\Software\Python\PythonCore\<version>` ([PEP 514](https://peps.python.org/pep-0514/)), which the `py` launcher, IDEs (PyCharm, Visual Studio) and some installers read. Unpacking skips that, so `pre_install` writes `install-pep-514.reg` and `uninstall-pep-514.reg` into the app folder from the bucket's templates in [`scripts/python`](../../scripts/python), pointing at the `current` folder so they stay valid across updates (`HKLM` for a global install). Import it once yourself:

```cmd
reg import "%USERPROFILE%\scoop\apps\Python-3\current\install-pep-514.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\Python-3\current\install-pep-514.reg"
```

`uninstall-pep-514.reg` removes the key again; do that before `scoop uninstall`.

## Conflicts

Scoop's Main bucket has [`python`](https://github.com/ScoopInstaller/Main/blob/master/bucket/python.json) (the same files; it writes the same `.reg` files from its own templates); `gesu/Python-3` has another name, so Scoop would install both side by side; the alias [`Python`](python.md) does share the name `python` with Main's. On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops when another Scoop app owns a `python`, `python3` or `pip` shim, and warns about copies outside Scoop on the `PATH`. Windows' own `python.exe` in `%LOCALAPPDATA%\Microsoft\WindowsApps` is a stub that opens the Microsoft Store; it is later in the user `PATH` than Scoop's folders, so this Python answers, but you may see the warning: turn the stub off in *Settings > Apps > Advanced app settings > App execution aliases*. A Python from python.org installed for all users with *Add to PATH* is on the system `PATH`, which comes first.

[All packages](../../README.md#packages)
