# Mi-Unlock

| | |
|---|---|
| Manifest | [`bucket/Mi-Unlock.json`](../../bucket/Mi-Unlock.json) |
| Upstream | [miui.com/unlock](https://www.miui.com/unlock/) (Xiaomi, freeware) |
| Install | `scoop install gesu/Mi-Unlock` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Mi-Unlock) (`unigetui://package?manager=scoop&source=gesu&id=Mi-Unlock`) |

An [alias](../conventions.md#aliases) of [`Mi-Unlock-7`](mi-unlock-7.md): the newest Mi Unlock, English build. It has nothing of its own and only `depends` on the target, which leads to [`Mi-Unlock-7.6.727.43-EN`](mi-unlock-7.6.727.43-en.md). Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit. `scoop uninstall Mi-Unlock` removes only the alias.

**Before 12 December 2026** `gesu/Mi-Unlock` was the real package (7.6.727.43, English); see the [changelog](../../CHANGELOG.md#2026-12-12-mi-unlock-split-by-version-and-language).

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
