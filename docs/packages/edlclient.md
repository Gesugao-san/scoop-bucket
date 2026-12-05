# EDLClient

| | |
|---|---|
| Manifest | [`bucket/EDLClient.json`](../../bucket/EDLClient.json) |
| Upstream | [bkerler/edl](https://github.com/bkerler/edl) (Bjoern Kerler, GPL-3.0) |
| Install | `scoop install gesu/EDLClient              # builds with uv, needs internet; installs gesu/EDLClient-Loaders` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=EDLClient) (`unigetui://package?manager=scoop&source=gesu&id=EDLClient`) |

EDLClient (`edl`, the *Qualcomm Sahara / Firehose Attack Client* by the author of [`MTKClient`](mtkclient.md)) talks to Qualcomm phones and boards in EDL mode (USB `05c6:9008`): it uploads a Firehose loader, then reads, writes and erases partitions, LUNs and whole flash, prints the GPT, runs Firehose XML, peeks and pokes memory and can set the OEM unlock flag (`edl modules oemunlock enable`). It is a FLOSS alternative to QFIL; [`QDL`](qdl.md) is Qualcomm's own open-source flasher for flat builds. Commands: `edl`, `qc_diag` (Qualcomm DIAG), `sierrakeygen` (Sierra Wireless modems), and the helper tools as `edl_boottodwnload`, `edl_enableadb`, `edl_fhloaderparse` and `edl_beagle_to_loader` (prefixed, since the plain names say little outside edl). The *EDLClient* shortcut in Scoop Apps opens a micro-launcher (`EDLClient.cmd`, written by `post_install`) with examples and the USB options, and waits for a key.

## Build

**Tracks `master`, not releases**: the last release, 3.52.1, is far behind `master`, whose `pyproject.toml` says 3.62. The version is that version plus the UTC time of the newest commit (`3.62-20261126.1825`), and the URL is pinned to that commit; `checkver` reads `pyproject.toml` and asks the GitHub API for the commit. There is no Windows build, so the installer runs [`uv`](https://github.com/astral-sh/uv) (a dependency), as for `MTKClient`: `uv sync --frozen` installs the dependency versions pinned in upstream's `uv.lock` into `venv` in the app folder, on a private CPython 3.14 that uv downloads into the same folder (not added to the `PATH` or the registry). That Python is x64 also on ARM64 (emulated), because the bundled `libusb-1.0.dll` is x64 only; there is no 32-bit package. Install therefore needs internet access to PyPI and to GitHub (python-build-standalone).

Two differences from [`MTKClient-Git`](mtkclient-git.md), which is built the same way:

- `pylzma` is left out (`--no-install-package pylzma`). It is listed as a dependency, but it has no wheels, only a source package that needs a C compiler, and nothing in edl imports it (checked with a search of the source at the pinned commit).
- The install stays editable (uv's default). edl finds its loaders in `Loaders` next to the `edlclient` package, which only exists like that in the source folder.

## Loaders

The `Loaders` submodule (bkerler/Loaders, ~230 MB) is not in GitHub's archive of the source. It is packaged separately as [`EDLClient-Loaders`](edlclient-loaders.md), a dependency, and linked into the app folder as `Loaders`: a junction to that package's `current` folder, so loader updates need no reinstall. `pre_uninstall` deletes only the junction, before Scoop touches the app folder, never the files it points to. With `--loader=FILE`, edl uses a loader of your choice instead.

## USB access

Windows gives the EDL device (`05c6:9008`) Qualcomm's serial driver (or the generic COM port one), which libusb cannot open. Either bind WinUSB to it with [`Zadig`](zadig.md), or install [`UsbDk`](usbdk.md) and keep the serial driver, as upstream's README recommends; the manifest suggests both, and [`Qualcomm-QDLoader-Driver`](qualcomm-qdloader-driver.md) for the serial driver itself. With only the serial driver, `edl --serial` (or `--portname=\\.\COM5`) talks to the COM port.

Writing and erasing change the device and can brick it: back up first (`edl rl dumps --genxml`). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
