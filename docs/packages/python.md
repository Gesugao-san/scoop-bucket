# Python

| | |
|---|---|
| Manifest | [`bucket/Python.json`](../../bucket/Python.json) |
| Upstream | [python.org](https://www.python.org) (Python Software Foundation, PSF-2.0) |
| Install | `scoop install gesu/Python` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Python) (`unigetui://package?manager=scoop&source=gesu&id=Python`) |

An alias of [`Python-3`](python-3.md): a package with nothing of its own that `depends` on it, so that `Python`, the name people search for, gives the newest Python 3. Python 2.7 is [`Python-2`](python-2.md); with both names carrying their major version, neither is "the" Python by accident. The same scheme as [`NetFx`](netfx.md) and [`DotNet`](dotnet.md).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall Python` removes only the alias: `Python-3` and its packages stay.

**Same name as Main's.** Scoop ignores the bucket in app names, so this alias and [`main/python`](https://github.com/ScoopInstaller/Main/blob/master/bucket/python.json) are one app to Scoop: while one is installed, installing the other says it is already installed. `Python-3` itself has its own name and checks for Main's `python` shims.

**Before 5 December 2026** (about an hour after it was added), `gesu/Python` was the real package; see the [changelog](../../CHANGELOG.md#2026-12-05-python-is-now-python-3).

[All packages](../../README.md#packages)
