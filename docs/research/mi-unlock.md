# Mi Unlock: versions, builds and hosts

Research behind the `Mi-Unlock-*` packages (see [`mi-unlock.md`](../packages/mi-unlock.md) for the list), checked on 12 December 2026. Everything below was downloaded from Xiaomi's own servers and hashed; third-party sites were used only to find version numbers to try.

## Version numbers

Mi Unlock versions read `<major>.<minor>.<MMDD>.<build>`: the third part is the month and day of the build, and it matches the date of `miflash_unlock.exe` inside each archive (7.6.727.43 → 2023-07-27, 6.6.510.37 → 2023-05-10, 6.5.406.31 → 2022-04-06, 5.5.224.55 → 2021-02-24). The year is not in the number, so a higher number is not always a newer build: 5.5.1025.22 (25 October 2020, listed on third-party sites, not on Xiaomi's servers) compares higher than 5.5.224.55 (24 February 2021) but is older. This is one reason the packages pin the full version in their names instead of tracking it with `checkver`.

## Newest build of each line

| Line | Newest regular build | `miflash_unlock.exe` date | Why it is the newest |
|---|---|---|---|
| 7 | 7.6.727.43 | 2023-07-27 | The only file linked from Xiaomi's China download page [`www.miui.com/unlock/download.html`](https://www.miui.com/unlock/download.html); no later build found anywhere. 7.6.602.42 (June 2023) is the one before it. A "7.6.727.23" listed on one third-party site does not exist on Xiaomi's servers (likely a typo). |
| 6.6 | 6.6.510.37 | 2023-05-10 | The last 6.x build. |
| 6.5 | 6.5.406.31 | 2022-04-06 | Newest regular build of the line. 6.5.421.8 and 6.5.810.9 compare higher but are the batch tool (below). 6.5.314.30 and 6.5.224.28 are older; Xiaomi's global page [`en.miui.com/unlock/download_en.html`](https://en.miui.com/unlock/download_en.html) still links 6.5.224.28. |
| 5.5 | 5.5.224.55 | 2021-02-24 | Newest build found on Xiaomi's servers; 5.5.224.24 is the same day's earlier build. |

There is no proof that no later build exists: only version numbers seen somewhere were tried.

## Files on Xiaomi's servers

Two hosts serve the archives:

- **CDN**: `https://cdn.cnbj1.fds.api.mi-img.com/flash-tool/<file>`, only for 6.6 and 7.x (older files answer `403`).
- **ROM server**: `https://miuirom.xiaomi.com/rom/u1106245679/<version>/<file>`, every version tried.

File names changed with 6.6: `miflash_unlock_en_<version>.zip` / `miflash_unlock_<version>.zip` from 6.6 on, `miflash_unlock-en-<version>.zip` / `miflash_unlock-<version>.zip` before. Every version has an English (`en`) and a Chinese archive.

| File | Packaged as | SHA-256 |
|---|---|---|
| `miflash_unlock_en_7.6.727.43.zip` | `Mi-Unlock-7.6.727.43-EN` | `6bb390bddaaff3e75a6a2b1ecafa3f49bf6e4d93747302a6870698fb26285a32` |
| `miflash_unlock_7.6.727.43.zip` | `Mi-Unlock-7.6.727.43-CN` | `99a3cd6186a9135c319652556cfb8c176743844af1b63070b81f9f4919d064b0` |
| `miflash_unlock_en_6.6.510.37.zip` | `Mi-Unlock-6.6.510.37-EN` | `a2d165408fd0f8b47d7ef6f881117711391ccd0468eed39fb1c758ac2f552ea0` |
| `miflash_unlock_6.6.510.37.zip` | `Mi-Unlock-6.6.510.37-CN` | `e6a2671e833c5729820ca8eb6a1dbe13b967b0b2623100e1fa6aadf6e3249573` |
| `miflash_unlock-en-6.5.406.31.zip` | `Mi-Unlock-6.5.406.31-EN` | `a9fb640dc3594c07f827bcdd1eda142bee02049cbfc59d4b1064a47e164f5c44` |
| `miflash_unlock-en-5.5.224.55.zip` | `Mi-Unlock-5.5.224.55-EN` | `ef21cdcf39e7510da407a1fd293b1061e329d421426ae02aae3fa40c72f8c2aa` |
| `miflash_unlock-en-6.5.421.8.zip` | not packaged (batch tool) | `ebd92fa099a02b4e01a3234d0b588a1bc1c91975a12a5d7c8a10d55d463c0813` |
| `miflash_unlock-en-6.5.810.9.zip` | not packaged (batch tool) | `5f2ce4f8ffbee06cc7be7aa9082371f6a1bea03f40c0eddbe0407970014f8ee5` |

The CDN and the ROM server give identical files (same SHA-256) where both have them. Also present on the ROM server but not downloaded: the Chinese 6.5.406.31 and 5.5.224.55 archives, 6.5.314.30, 6.5.224.28, 5.5.224.24 and 7.6.602.42 (English, also on the CDN).

## English and Chinese builds

`config/app_info` in each archive decides the language and the region:

- English: `"language": "en"`, `"region": ""`, login with `en_US`. There is no separate global, India, Russia or EEA build: the English archive is the one without a region.
- Chinese: `"language": "zh"`, `"region": "CN"`, `"channel": "1002"`, login with `zh_CN`.

Since late 2024 the Mi account's region has to match the market the phone was sold in, so the Chinese build is for China-market phones with a Chinese account.

## The batch tool

Two archives named like Mi Unlock, `miflash_unlock-en-6.5.421.8.zip` (2022-04-21) and `miflash_unlock-en-6.5.810.9.zip` (2022-08-10), hold a different program: `batch_unlock.exe`, with a CEF interface (`libcef.dll`, `batch_unlock.res/`) and `VMProtectSDK32.dll`, and no `miflash_unlock.exe` or USB driver installer. [4PDA](https://4pda.to/forum/index.php?showtopic=721838&view=findpost&p=122721321) lists the second one as "Mi Unlock en-6.5.810.9". It is planned as a package of its own (see [`TODO.md`](../../TODO.md)); open questions: whether it accepts an ordinary Mi account, and its name.

## Other unlock tools

From [awesome-xiaomi-bootloader-unlock](https://github.com/topminipie/awesome-xiaomi-bootloader-unlock), checked against this bucket:

| Tool | License | Notes |
|---|---|---|
| [MiForge](https://github.com/orgs/MiForge/repositories): MiUnlockTool, MiTool, MiCommunityTool | Apache-2.0; MiCommunityTool MIT (the awesome list says Apache-2.0) | Open-source replacements for Mi Unlock and for the Xiaomi Community application step; Windows, Linux, macOS, Termux. In the bucket as [`MiUnlockTool`](../packages/miunlocktool.md), [`MiTool`](../packages/mitool.md) and [`MiCommunityTool`](../packages/micommunitytool.md). |
| [XiaoMiToolV2](https://github.com/francescotescari/XiaoMiToolV2) | Apache-2.0 | Abandoned upstream; already in the bucket as [`XiaoMiTool-V2`](../packages/xiaomitool-v2.md). |
| [MTKClient](https://github.com/bkerler/mtkclient) | GPL-3.0 | Already in the bucket ([`MTKClient`](../packages/mtkclient.md)); unlocks some MediaTek phones without Xiaomi's permission. |
| [Penumbra](https://github.com/shomykohai/penumbra), [Umbrage](https://github.com/progzone122/umbrage) | AGPL-3.0 | The same for MediaTek, Umbrage being a GUI on Penumbra. Penumbra is in the bucket as [`Penumbra`](../packages/penumbra.md); Umbrage has no Windows release yet (`TODO.md`). |
| [HyperSploit](https://github.com/TheAirBlow/HyperSploit), [Xiaomi HyperOS BootLoader Bypass](https://github.com/MlgmXyysd/Xiaomi-HyperOS-BootLoader-Bypass) | MPL-2.0, custom | Patched by Xiaomi in HyperOS 2.0.203.0; not planned. |
| [Termux-MiUnlock](https://github.com/RohitVerma882/termux-miunlock) | closed source | For Termux; not planned. |
| [miunlocktool](https://github.com/AsInsideOut/miunlocktool) | no license | Times the Xiaomi Community application at midnight Beijing time; cannot be packaged without a license. |

Apart from MTKClient and Penumbra, none of these skip Xiaomi's waiting period of 7, 14 or 30 days.

## Sources

- Xiaomi: [China download page](https://www.miui.com/unlock/download.html), [global download page](https://en.miui.com/unlock/download_en.html), and the two hosts above.
- Version lists used to find numbers to try: [miuirom.org](https://miuirom.org/updates/mi-flash-unlock), [awesome-xiaomi-bootloader-unlock](https://github.com/topminipie/awesome-xiaomi-bootloader-unlock), the [4PDA topic](https://4pda.to/forum/index.php?showtopic=721838) (in Russian), and file lists on SourceForge (technobuzznet), HalabTech, the Internet Archive and miservicecentre.com.

[Back to research](README.md)
