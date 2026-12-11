# MiTool

| | |
|---|---|
| Manifest | [`bucket/MiTool.json`](../../bucket/MiTool.json) |
| Upstream | [MiForge/MiTool](https://github.com/MiForge/MiTool) (Apache-2.0) |
| Install | `scoop install gesu/MiTool` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MiTool) (`unigetui://package?manager=scoop&source=gesu&id=MiTool`) |

MiTool, from [MiForge](https://github.com/orgs/MiForge/repositories) (offici5l): cross-platform CLI for Xiaomi phones from the same authors: bootloader unlock (miunlock), unlock request (miapply), flashing ROMs (miflash), Mi Assistant (miasst) and firmware downloads (fcetool). Command `mitool` on the `PATH`; *MiTool* in Scoop Apps shows its `--help` and keeps the window open (a micro-launcher written in `pre_install`). Siblings: [`MiUnlockTool`](miunlocktool.md), [`MiCommunityTool`](micommunitytool.md).

**No Windows build upstream**: only the source on PyPI ([`pymitool`](https://pypi.org/project/pymitool/)). The package downloads that sdist (hash checked), and the installer uses [`uv`](https://github.com/astral-sh/uv) to make a virtual environment in the app folder on a private Python 3.13 kept there, then installs the source with its dependencies from PyPI, the same way as [`MTKClient`](mtkclient.md). Install and update therefore need internet access, and the dependencies are whatever PyPI serves at that moment (upstream pins only minimum versions). Excavator reads the version from PyPI's JSON API and takes the sdist's SHA-256 from it.

- MiTool brings its own copies of miunlock and miapply (as Python libraries); it does not need gesu/MiUnlockTool or gesu/MiCommunityTool, and can sit beside them
- USB access goes through libusb (libusb_package, installed with it): bind WinUSB to the phone's fastboot or Mi Assistant interface with Zadig (suggested gesu/Zadig) if MiTool does not see it
- It writes a marker file %USERPROFILE%\.mitool_deps_ok after checking its dependencies.

Bootloader unlocking still needs Xiaomi's permission and waiting period: these tools only do the same steps as Xiaomi's own, from the command line.

Found through [awesome-xiaomi-bootloader-unlock](https://github.com/topminipie/awesome-xiaomi-bootloader-unlock); see also the [Mi Unlock research](../research/mi-unlock.md). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
