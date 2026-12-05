# Python-2

| | |
|---|---|
| Manifest | [`bucket/Python-2.json`](../../bucket/Python-2.json) |
| Upstream | [python.org](https://www.python.org/downloads/release/python-2718/) (Python Software Foundation, PSF-2.0) |
| Install | `scoop install gesu/Python-2` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Python-2) (`unigetui://package?manager=scoop&source=gesu&id=Python-2`) |

Python 2.7.18, the last release of Python 2 (April 2020). Python 2 reached its end of life on 1 January 2020 and gets no more fixes, security fixes included: install it only for code that still needs it (old build scripts, tools and games written for 2.7). For anything else use [`Python-3`](python-3.md).

Downloads the official MSIs (`python-2.7.18.amd64.msi` and `python-2.7.18.msi`; there is no ARM64 build, and Scoop runs the x86 one there under emulation) and unpacks them with `lessmsi`. python.org publishes only MD5 sums for 2.7; they match, and the manifest has the SHA-256 of the same files. No `checkver`: there will be no newer version.

## Commands and shortcuts

Only names with a 2 go on the `PATH`, so `python` and `pip` stay with [`Python-3`](python-3.md) and both can be installed:

- `python2`: the interpreter.
- `pip2`: `python2 -m pip` (pip 19.2.3, from `ensurepip`; `python2 -m pip install -U "pip<21"` gets the last pip for 2.7).
- `idle2`: the IDLE editor.

Commands of packages installed with `pip2` land in the app's `Scripts` folder, which is not on the `PATH`; run them as `python2 -m <module>`. *Scoop Apps* gets **IDLE (Python 2)** and **Python 2**.

## Visual C++ runtime

Python 2.7 is built with Visual C++ 2008 and the MSI carries its own copy of the runtime (`msvcr90.dll` 9.0.30729.1 with its manifest) next to `python.exe`, so it runs without anything else. Per the bucket's rule for legacy software, the newest compatible runtime is suggested: [`VCRedist-2008`](vcredist-2008.md) (`scoop install -g gesu/VCRedist-2008`) puts 9.0.30729.6161 into WinSxS, and Windows' publisher policy then loads that one instead of the private copy. Compiling C extensions with `pip2` needs the matching compiler, which Microsoft no longer offers for download.

## Settings and data

`Lib\site-packages` and `Scripts` are in `persist`.

## Registering with Windows (PEP 514)

The official installer registers Python under `HKCU\Software\Python\PythonCore\<version>` ([PEP 514](https://peps.python.org/pep-0514/)), which the `py` launcher, IDEs (PyCharm, Visual Studio) and some installers read. Unpacking skips that, so `pre_install` writes `install-pep-514.reg` and `uninstall-pep-514.reg` into the app folder from the bucket's templates in [`scripts/python`](../../scripts/python), pointing at the `current` folder so they stay valid across updates (`HKLM` for a global install). Import it once yourself:

```cmd
reg import "%USERPROFILE%\scoop\apps\Python-2\current\install-pep-514.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\Python-2\current\install-pep-514.reg"
```

`uninstall-pep-514.reg` removes the key again; do that before `scoop uninstall`.

## Conflicts

Scoop's [Versions bucket](https://github.com/ScoopInstaller/Versions) has [`python27`](https://github.com/ScoopInstaller/Versions/blob/master/bucket/python27.json), a different app name. It puts the whole folder on the `PATH`, so its `python` and `pip` compete with Python 3's; it also writes `HKCU\Software\Python\PythonCore\2.7` on its own at install. On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops when another Scoop app owns a `python2` or `pip2` shim, and warns about copies outside Scoop.

[All packages](../../README.md#packages)
