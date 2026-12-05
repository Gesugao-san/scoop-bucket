# Ruffle

| | |
|---|---|
| Manifest | [`bucket/Ruffle.json`](../../bucket/Ruffle.json) |
| Upstream | [ruffle.rs](https://ruffle.rs/) ([ruffle-rs/ruffle](https://github.com/ruffle-rs/ruffle), MIT or Apache-2.0) |
| Install | `scoop install gesu/Ruffle` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Ruffle) (`unigetui://package?manager=scoop&source=gesu&id=Ruffle`) |

Ruffle: a Flash Player emulator written in Rust, for playing SWF files and Flash games and animations now that Adobe's Flash Player is gone. It runs ActionScript 1 and 2 content well and a growing part of ActionScript 3, in a sandbox, so old SWF files cannot harm the system the way the real plugin could. The desktop app opens local files and URLs: `ruffle <file.swf>` or the **Ruffle** shortcut in *Scoop Apps*.

Downloads the zip of the stable release (`v<version>` tags; Ruffle started versioned releases next to its daily `nightly-*` builds) for x64 or x86; there is no ARM64 Windows build. Upstream publishes no hash. `pre_install` deletes the MSI installer that comes in the zip. Scoop's Versions bucket has the nightly builds as `versions/ruffle-nightly`.

It does not play everything yet: see Ruffle's [compatibility page](https://ruffle.rs/compatibility). It needs a GPU with DirectX 12, Vulkan or OpenGL, and Windows 10 or later; it does not run on Vista.

## Settings and data

Ruffle keeps its preferences and the games' saves (SharedObjects) in your user profile under AppData, outside `persist`; they survive updates and uninstall. `scoop update` stops while Ruffle from this package runs.

## Conflicts

A fresh install stops while another Scoop app owns the `ruffle` command (such as `versions/ruffle-nightly`), and warns about a `ruffle.exe` on the PATH installed without Scoop (upstream's MSI).

[All packages](../../README.md#packages)
