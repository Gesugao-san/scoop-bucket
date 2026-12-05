# PhysX

| | |
|---|---|
| Manifest | [`bucket/PhysX.json`](../../bucket/PhysX.json) |
| Upstream | [NVIDIA](https://www.nvidia.com/en-us/drivers/physx-system-software/) (proprietary) |
| Install | `scoop install -g gesu/PhysX           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=PhysX) (`unigetui://package?manager=scoop&source=gesu&id=PhysX`) |

NVIDIA PhysX System Software 9.26.0703: the PhysX runtime (`PhysXLoader`, and `PhysXCore` for every SDK from 2.7.1 to 2.8.4 in `Engine\v2.8.x`) that PhysX games load. It is cumulative: NVIDIA says it includes the latest runtime builds for all released PhysX content, so it covers the four System Software versions Steam keeps (8.09.04, 9.12.1031, 9.13.1220, 9.14.0702). On NVIDIA GPUs it can run PhysX on the GPU; on AMD and Intel it runs on the CPU, and games still need it. NVIDIA's graphics driver may already have installed it.

Games built with PhysX SDK 2.7.0 and earlier (around 2007 and earlier) need [`PhysX-Legacy`](physx-legacy.md) as well; [`PhysX-All`](physx-all.md) installs both.

Downloads `PhysX_9.26.0703_SystemSoftware.exe` from us.download.nvidia.com and unpacks NVIDIA's installer archive. The installer script looks in the uninstall list for *NVIDIA PhysX System Software* (not the Legacy one) and installs nothing when that version or a newer one is there; otherwise it runs the archive's `setup.exe -s -noreboot`. The unpacked files are deleted afterwards; Scoop's cache keeps the package. `checkver` reads the version from NVIDIA's download page (on 5 December 2026 it showed 9.26.0703, newer than the 9.23.1019 most other sites list); Excavator computes the hash.

**Global install only** (`scoop install -g`, elevated shell). `scoop uninstall` leaves the runtime in place, because games use it; remove it in *Settings > Apps > Installed apps*.

[All packages](../../README.md#packages)
