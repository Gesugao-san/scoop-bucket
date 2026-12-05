# MTKClient

| | |
|---|---|
| Manifest | [`bucket/MTKClient.json`](../../bucket/MTKClient.json) |
| Upstream | [bkerler/mtkclient](https://github.com/bkerler/mtkclient) |
| Install | `scoop install gesu/MTKClient                # latest release; builds with uv, needs internet` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=MTKClient) (`unigetui://package?manager=scoop&source=gesu&id=MTKClient`) |

MTKClient: reads and writes the flash of MediaTek phones and boards over BROM, preloader and DA, unlocks the bootloader (`da seccfg unlock`), dumps keys and RPMB. Commands `mtk`, `mtk_gui`, `mtk_stage2`, `mtk_da_parser`, `mtk_brom_to_offs`; *MTKClient* shortcut in Scoop Apps for the GUI.

## Renamed on 2026-12-01

This package was `MTKClient-Release`; until then `MTKClient` tracked upstream's `main`, which is now [`MTKClient-Git`](mtkclient-git.md). The bucket's [release-channel rule](../conventions.md#release-channels) gives the name without a suffix to the stable releases. What to do is in the [CHANGELOG](../../CHANGELOG.md#2026-12-01-mtkclient-is-now-the-latest-release).

## Latest release, not `main`

The package follows upstream's latest release: v2.1.4.1 (18 March 2026). Upstream's `main` has since gained a safer `seccfg` unlock (this release's unlock can brick some devices; in `main`, `--critical` brings the old one back) and Windows USB fixes (bundled libusb, fallback to UsbDk on *Access denied*), about 95 commits by 25 November 2026. For those, install [`MTKClient-Git`](mtkclient-git.md) instead; both add the same commands, so only one can be installed (each manifest's `pre_install` stops if the other, or an old `MTKClient-Release`, is installed; Scoop runs it after the download). `checkver` follows GitHub releases; the URL is the tag archive.

## Build

Upstream publishes no binaries, not even for releases (each has only the two source archives GitHub adds, and its CI only lints), so the installer runs [`uv`](https://github.com/astral-sh/uv) (a dependency): `uv sync --frozen --no-editable` builds the source and installs the dependency versions pinned in the tag's `uv.lock` into `venv` in the app folder, on a private CPython 3.14 that uv downloads into the same folder, so updates of Scoop's `python` cannot break it (uv is told not to add it to the `PATH` or the registry). That Python is x64 also on ARM64 Windows (emulated), because the bundled `libusb-1.0.dll` is x64 only; there is no 32-bit package, PySide6 has no 32-bit build. Install therefore needs internet access to PyPI and to GitHub (python-build-standalone). v2.1.4.1 still uses `fusepy` (with WinFsp's DLL bundled) instead of `main`'s `mfusepy`.

## USB driver, `mtk fs` and logs

Windows gives MediaTek's BROM/preloader port (`VID_0E8D`) a serial driver that libusb cannot open, so bind WinUSB to it with [`Zadig`](zadig.md) or install [`UsbDk`](usbdk.md), which keeps the serial driver; the manifest suggests both. `mtk fs` needs the WinFsp driver: the manifest suggests `nonportable/winfsp-np`. mtkclient writes `logs` (`log.txt` and the per-device hwparam keys) into the current folder: the shortcut starts the GUI in `venv\Scripts`, where `logs` is persisted (`%USERPROFILE%\scoop\persist\MTKClient\logs`); `mtk` from a console writes into the console's folder.

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
