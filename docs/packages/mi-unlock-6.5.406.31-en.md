# Mi-Unlock-6.5.406.31-EN

| | |
|---|---|
| Manifest | [`bucket/Mi-Unlock-6.5.406.31-EN.json`](../../bucket/Mi-Unlock-6.5.406.31-EN.json) |
| Upstream | [miui.com/unlock](https://www.miui.com/unlock/) (Xiaomi, freeware) |
| Install | `scoop install gesu/Mi-Unlock-6.5.406.31-EN` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Mi-Unlock-6.5.406.31-EN) (`unigetui://package?manager=scoop&source=gesu&id=Mi-Unlock-6.5.406.31-EN`) |

Mi Unlock (Mi Flash Unlock) 6.5.406.31, Xiaomi's official bootloader unlock tool for Xiaomi, Redmi and POCO phones; *Mi Unlock 6.5.406.31 EN* shortcut in Scoop Apps. The newest regular build of the 6.5 line (6.5.224.28 is the one Xiaomi's global download page still links). 4PDA also lists en-6.5.810.9, but that archive is a different program, *batch_unlock.exe* (Mi batch unlock, VMProtect-packed, for service accounts), not Mi Unlock; it is not packaged. It only finishes what Xiaomi allowed: on HyperOS you first apply in the Xiaomi Community app (*Me → Unlock bootloader*) and bind the account on the phone (*Developer options → Mi Unlock status*, over mobile data); unlocking erases the phone. No tool, this one included, skips the waiting period.

**English build**: `config/app_info` says `"language": "en"` and has no region, so the tool logs in with `en_US` and works with global phones and accounts. Downloaded from Xiaomi's ROM server (`miuirom.xiaomi.com`), the only official host left for this version. Portable ZIP, no installer. **Version pinned in the name**, so there is no `checkver` or autoupdate; decline the tool's own update offer. The newest build is always [`Mi-Unlock`](mi-unlock.md).

The archive also carries `fastboot.exe` and the Xiaomi USB driver with its installers; none of them is put on the `PATH`. The Xiaomi driver lists only Xiaomi and Google IDs, not MediaTek's `VID_0E8D`, so the manifest suggests [`Google-USB-Driver`](google-usb-driver.md), whose *Android Bootloader Interface* is then bound by hand. `config.ini` and `history.ini`, which the tool writes next to its exe, are copied to `%USERPROFILE%\scoop\persist\Mi-Unlock-6.5.406.31-EN` in `pre_uninstall` (which also runs on update) and back in `pre_install`. All Mi Unlock packages can be installed side by side.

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
