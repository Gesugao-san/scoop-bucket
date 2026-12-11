# MiUnlockTool

| | |
|---|---|
| Manifest | [`bucket/MiUnlockTool.json`](../../bucket/MiUnlockTool.json) |
| Upstream | [MiForge/MiUnlockTool](https://github.com/MiForge/MiUnlockTool) (Apache-2.0) |
| Install | `scoop install gesu/MiUnlockTool` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MiUnlockTool) (`unigetui://package?manager=scoop&source=gesu&id=MiUnlockTool`) |

MiUnlockTool, from [MiForge](https://github.com/orgs/MiForge/repositories) (offici5l): open-source replacement for Xiaomi's Mi Unlock: logs in to the Mi account, gets the unlock token (encryptData) and unlocks the bootloader in fastboot. Command `miunlock` on the `PATH`; *MiUnlockTool* in Scoop Apps runs it and keeps the window open (a micro-launcher written in `pre_install`). Siblings: [`MiTool`](mitool.md), [`MiCommunityTool`](micommunitytool.md).

**No Windows build upstream**: only the source on PyPI ([`miunlock`](https://pypi.org/project/miunlock/)). The package downloads that sdist (hash checked), and the installer uses [`uv`](https://github.com/astral-sh/uv) to make a virtual environment in the app folder on a private Python 3.13 kept there, then installs the source with its dependencies from PyPI, the same way as [`MTKClient`](mtkclient.md). Install and update therefore need internet access, and the dependencies are whatever PyPI serves at that moment (upstream pins only minimum versions). Excavator reads the version from PyPI's JSON API and takes the sdist's SHA-256 from it.

- miunlock saves the unlock token as %USERPROFILE%\<timestamp>encryptData
- It calls 'fastboot' from the PATH (gesu/platform-tools, a dependency); without it, it would download Google's platform-tools into %USERPROFILE%\platform-tools.

Bootloader unlocking still needs Xiaomi's permission and waiting period: these tools only do the same steps as Xiaomi's own, from the command line.

Found through [awesome-xiaomi-bootloader-unlock](https://github.com/topminipie/awesome-xiaomi-bootloader-unlock); see also the [Mi Unlock research](../research/mi-unlock.md). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
