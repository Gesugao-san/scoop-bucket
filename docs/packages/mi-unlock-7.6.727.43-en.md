# Mi-Unlock-7.6.727.43-EN

| | |
|---|---|
| Manifest | [`bucket/Mi-Unlock-7.6.727.43-EN.json`](../../bucket/Mi-Unlock-7.6.727.43-EN.json) |
| Upstream | [miui.com/unlock](https://www.miui.com/unlock/) (Xiaomi, freeware) |
| Install | `scoop install gesu/Mi-Unlock-7.6.727.43-EN` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Mi-Unlock-7.6.727.43-EN) (`unigetui://package?manager=scoop&source=gesu&id=Mi-Unlock-7.6.727.43-EN`) |

Mi Unlock (Mi Flash Unlock) 7.6.727.43, Xiaomi's official bootloader unlock tool for Xiaomi, Redmi and POCO phones; *Mi Unlock 7.6.727.43 EN* shortcut in Scoop Apps. The newest Mi Unlock; required for HyperOS. It only finishes what Xiaomi allowed: on HyperOS you first apply in the Xiaomi Community app (*Me → Unlock bootloader*) and bind the account on the phone (*Developer options → Mi Unlock status*, over mobile data); unlocking erases the phone. No tool, this one included, skips the waiting period.

**English build**: `config/app_info` says `"language": "en"` and has no region, so the tool logs in with `en_US` and works with global phones and accounts. Downloaded from Xiaomi's CDN (`cdn.cnbj1.fds.api.mi-img.com`). The same archive is on `miuirom.xiaomi.com` (same SHA-256), listed in [`mirrors.psd1`](../../mirrors.psd1) for [`Use-Mirror.ps1`](../mirrors.md#installing-from-a-mirror). Portable ZIP, no installer. **Version pinned in the name**, so there is no `checkver` or autoupdate; decline the tool's own update offer. The newest build is always [`Mi-Unlock`](mi-unlock.md).

The archive also carries `fastboot.exe` and the Xiaomi USB driver with its installers; none of them is put on the `PATH`. The Xiaomi driver lists only Xiaomi and Google IDs, not MediaTek's `VID_0E8D`, so the manifest suggests [`Google-USB-Driver`](google-usb-driver.md), whose *Android Bootloader Interface* is then bound by hand. `config.ini` and `history.ini`, which the tool writes next to its exe, are copied to `%USERPROFILE%\scoop\persist\Mi-Unlock-7.6.727.43-EN` in `pre_uninstall` (which also runs on update) and back in `pre_install`. All Mi Unlock packages can be installed side by side.

**Before 12 December 2026** this package was `gesu/Mi-Unlock`, which is now an alias; see the [changelog](../../CHANGELOG.md#2026-12-12-mi-unlock-split-by-version-and-language). On install it imports `config.ini` and `history.ini` from the old `Mi-Unlock` persist folder (`%USERPROFILE%\scoop\persist\Mi-Unlock`) if it has none of its own.

More on unlocking, other tools and known errors: [awesome-xiaomi-bootloader-unlock](https://github.com/topminipie/awesome-xiaomi-bootloader-unlock) and the [4PDA topic on Mi Unlock](https://4pda.to/forum/index.php?showtopic=721838) (in Russian) (older builds, including en-6.6.510.37 and the batch tool en-6.5.810.9, are collected in [this post](https://4pda.to/forum/index.php?showtopic=721838&view=findpost&p=122721321)).

Versions, builds, hosts and hashes are in the [Mi Unlock research](../research/mi-unlock.md).

## All Mi Unlock packages

| Package | Build | Aliases that lead to it |
|---|---|---|
| [`Mi-Unlock-7.6.727.43-EN`](mi-unlock-7.6.727.43-en.md) | EN | [`Mi-Unlock-7-EN`](mi-unlock-7-en.md), [`Mi-Unlock-7`](mi-unlock-7.md), [`Mi-Unlock`](mi-unlock.md) |
| [`Mi-Unlock-7.6.727.43-CN`](mi-unlock-7.6.727.43-cn.md) | CN | [`Mi-Unlock-7-CN`](mi-unlock-7-cn.md) |
| [`Mi-Unlock-6.6.510.37-EN`](mi-unlock-6.6.510.37-en.md) | EN | [`Mi-Unlock-6-EN`](mi-unlock-6-en.md), [`Mi-Unlock-6`](mi-unlock-6.md), [`Mi-Unlock-6.6-EN`](mi-unlock-6.6-en.md), [`Mi-Unlock-6.6`](mi-unlock-6.6.md) |
| [`Mi-Unlock-6.6.510.37-CN`](mi-unlock-6.6.510.37-cn.md) | CN | [`Mi-Unlock-6-CN`](mi-unlock-6-cn.md) |
| [`Mi-Unlock-6.5.406.31-EN`](mi-unlock-6.5.406.31-en.md) | EN | [`Mi-Unlock-6.5-EN`](mi-unlock-6.5-en.md), [`Mi-Unlock-6.5`](mi-unlock-6.5.md) |
| [`Mi-Unlock-5.5.224.55-EN`](mi-unlock-5.5.224.55-en.md) | EN | [`Mi-Unlock-5.5-EN`](mi-unlock-5.5-en.md), [`Mi-Unlock-5.5`](mi-unlock-5.5.md) |

[All packages](../../README.md#packages)
