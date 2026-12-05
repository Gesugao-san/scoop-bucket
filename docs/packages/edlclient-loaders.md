# EDLClient-Loaders

| | |
|---|---|
| Manifest | [`bucket/EDLClient-Loaders.json`](../../bucket/EDLClient-Loaders.json) |
| Upstream | [bkerler/Loaders](https://github.com/bkerler/Loaders) (no license) |
| Install | `scoop install gesu/EDLClient-Loaders      # installed with gesu/EDLClient; ~230 MB` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=EDLClient-Loaders) (`unigetui://package?manager=scoop&source=gesu&id=EDLClient-Loaders`) |

Firehose programmers (loaders) for Qualcomm devices in EDL mode, one folder per vendor, collected by Bjoern Kerler for [`EDLClient`](edlclient.md), which links this package's `current` folder as its `Loaders` and picks a loader by the chip and the OEM key hash the device reports. The files are vendor binaries (Qualcomm's and the phone makers') gathered from firmware packages and the internet; the repository has no license. The archive is 162 MB, about 230 MB unpacked (884 files).

The repository has no releases or tags: the version is the UTC time of the newest commit on `main` (`20261126.1825`), and the URL is pinned to that commit; `checkver` asks the GitHub API for it. The *EDLClient Loaders* shortcut in Scoop Apps opens a micro-launcher (`EDLClient-Loaders.cmd`, written by `post_install`) that says what the folder holds and lists the vendor folders. Not in Scoop's official buckets.

[All packages](../../README.md#packages)
