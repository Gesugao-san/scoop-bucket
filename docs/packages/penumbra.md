# Penumbra

| | |
|---|---|
| Manifest | [`bucket/Penumbra.json`](../../bucket/Penumbra.json) |
| Upstream | [shomykohai/penumbra](https://github.com/shomykohai/penumbra) (AGPL-3.0) |
| Install | `scoop install gesu/Penumbra` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Penumbra) (`unigetui://package?manager=scoop&source=gesu&id=Penumbra`) |

Penumbra's command-line and text UI tool `antumbra` for MediaTek devices in download mode (BROM, preloader, DA): reads and writes partitions and can unlock or relock the bootloader of some MediaTek phones (not only Xiaomi) without the vendor's permission, like [`MTKClient`](mtkclient.md). Upstream documentation: [penumbra.itssho.my](https://penumbra.itssho.my/).

Downloads the single `antumbra.exe` from the GitHub release (x64 only; upstream publishes no checksums, the hash is the bucket's). `antumbra` is on the `PATH`; *Penumbra* in Scoop Apps runs it and keeps the window open. Settings are in `%APPDATA%\antumbra\config.toml`, outside `persist`.

**USB driver**: Windows needs MediaTek's VCOM driver for the preloader/BROM port, or WinUSB or libusb bound with Zadig (suggested [`Zadig`](zadig.md)) for the `linecode` (Kamakiri2) exploit. The VCOM driver is [`MediaTek-VCOM-Driver`](mediatek-vcom-driver.md), suggested by this package.

Writing, erasing and unlocking change the device and can brick it; unlocking wipes userdata.

Found through [awesome-xiaomi-bootloader-unlock](https://github.com/topminipie/awesome-xiaomi-bootloader-unlock); see also the [Mi Unlock research](../research/mi-unlock.md). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
