# MiCommunityTool

| | |
|---|---|
| Manifest | [`bucket/MiCommunityTool.json`](../../bucket/MiCommunityTool.json) |
| Upstream | [MiForge/MiCommunityTool](https://github.com/MiForge/MiCommunityTool) (MIT) |
| Install | `scoop install gesu/MiCommunityTool` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MiCommunityTool) (`unigetui://package?manager=scoop&source=gesu&id=MiCommunityTool`) |

MiCommunityTool, from [MiForge](https://github.com/orgs/MiForge/repositories) (offici5l): miapply from MiCommunityTool: submits the Xiaomi Community bootloader unlock request (the HyperOS step before Mi Unlock), timed to the daily quota reset at midnight Beijing time; the micommunity library it is built on comes with it. Command `miapply` on the `PATH`; *MiCommunityTool* in Scoop Apps runs it and keeps the window open (a micro-launcher written in `pre_install`). Siblings: [`MiUnlockTool`](miunlocktool.md), [`MiTool`](mitool.md).

**No Windows build upstream**: only the source on PyPI ([`miapply`](https://pypi.org/project/miapply/)). The package downloads that sdist (hash checked), and the installer uses [`uv`](https://github.com/astral-sh/uv) to make a virtual environment in the app folder on a private Python 3.13 kept there, then installs the source with its dependencies from PyPI, the same way as [`MTKClient`](mtkclient.md). Install and update therefore need internet access, and the dependencies are whatever PyPI serves at that moment (upstream pins only minimum versions). Excavator reads the version from PyPI's JSON API and takes the sdist's SHA-256 from it.

- MiCommunityTool's repository holds two PyPI projects: micommunity, a library with no command of its own, and miapply, the command
- This package installs miapply, which pulls micommunity in
- miapply only files the request: binding the account (Developer options > Mi Unlock status) and the unlock itself are still needed, with gesu/Mi-Unlock or gesu/MiUnlockTool.

Bootloader unlocking still needs Xiaomi's permission and waiting period: these tools only do the same steps as Xiaomi's own, from the command line.

Found through [awesome-xiaomi-bootloader-unlock](https://github.com/topminipie/awesome-xiaomi-bootloader-unlock); see also the [Mi Unlock research](../research/mi-unlock.md). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
