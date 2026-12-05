# PhysX-Legacy

| | |
|---|---|
| Manifest | [`bucket/PhysX-Legacy.json`](../../bucket/PhysX-Legacy.json) |
| Upstream | [NVIDIA](https://www.nvidia.com/en-us/drivers/physx/9_13_0604/physx-9-13-0604-legacy-driver/) (proprietary) |
| Install | `scoop install -g gesu/PhysX-Legacy           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=PhysX-Legacy) (`unigetui://package?manager=scoop&source=gesu&id=PhysX-Legacy`) |

NVIDIA PhysX Legacy System Software 9.13.0604 (2013), the last release of it: the CPU-only PhysX runtimes for SDK 2.7.0 and earlier and 2.7.2, which the current [`PhysX`](physx.md) no longer carries. NVIDIA lists games that need it, such as Ghost Recon Advanced Warfighter, Cell Factor, Clive Barker's Jericho, Gears of War, Pirates of the Burning Sea, Switch Ball and Velvet Assassin. It installs next to `PhysX`, not instead of it. Steam has no depot for it.

Downloads `PhysX-9.13.0604-SystemSoftware-Legacy.msi` from us.download.nvidia.com. The installer script looks in the uninstall list for an *NVIDIA PhysX … Legacy* entry and installs nothing when that version or a newer one is there; otherwise it runs `msiexec /i … /qn /norestart`. No `checkver`: NVIDIA publishes no newer Legacy release.

**Global install only** (`scoop install -g`, elevated shell). `scoop uninstall` leaves the runtime in place; remove it in *Settings > Apps > Installed apps*.

[All packages](../../README.md#packages)
