# Vulkan-SDK

| | |
|---|---|
| Manifest | [`bucket/Vulkan-SDK.json`](../../bucket/Vulkan-SDK.json) |
| Upstream | [vulkan.lunarg.com](https://vulkan.lunarg.com/sdk/home) (LunarG; Apache-2.0, MIT, BSD-3-Clause and other open-source licences, see [the licence page](https://vulkan.lunarg.com/license/)) |
| Install | `scoop install gesu/Vulkan-SDK` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Vulkan-SDK` |

LunarG's Vulkan SDK for developing and debugging Vulkan programs: the validation layers and other layers, Vulkan Configurator (`vkconfig`), Vulkan Hardware Capability Viewer, `glslangValidator`, the SPIRV-Tools, shader compilers (`glslc`, `dxc`, `slangc`), headers and import libraries. The Vulkan runtime (the loader, `vulkan-1.dll`) is not part of it: it comes with the GPU driver. Needed, for example, for validation while developing with the [BRUTAL](https://github.com/ahwootech/BRUTAL) framework (see [NOT-PLANNED](../../NOT-PLANNED.md)).

## How it installs

The download is LunarG's Qt Installer Framework setup (x64 and ARM64; about 300 MB and 540 MB). It runs unattended with `copy_only=1`, which only copies the files, into a temporary folder that is then moved into the app folder; the setup, its maintenance tool and the Uninstall entry it writes are removed. The package then:

- sets `VULKAN_SDK` and `VK_SDK_PATH` to the app folder and puts `Bin` on the `PATH` (open a new console after install);
- registers every layer manifest in `Bin` (`*.json`) under `HKCU\SOFTWARE\Khronos\Vulkan\ExplicitLayers` (`HKLM` with `-g`), pointing through `current`, so updates keep them valid and the Vulkan loader finds the layers for any program;
- adds *Vulkan Configurator* and *Vulkan Hardware Capability Viewer* to Scoop Apps.

`scoop uninstall Vulkan-SDK` removes those registry values. `checkver` reads LunarG's `latest/windows.json`; the hashes come from LunarG's `files.json` (SHA-256).

## Settings and data

Vulkan Configurator keeps its settings and layer configurations in `%APPDATA%\LunarG`, outside Scoop; they stay after uninstall.

## Conflicts

A fresh install stops if a Vulkan SDK from LunarG's own installer is present (an Uninstall entry named *Vulkan SDK* outside Scoop): it sets `VULKAN_SDK` for the machine and registers its own layers. Uninstall it first (*Settings > Apps*, or [Bulk-Crap-Uninstaller](bulk-crap-uninstaller.md), see [Moving from a standalone install](../migrating.md)). `$env:GESU_ALLOW_EXISTING = '1'` keeps both side by side: this package's user variables and layers then win for your account. It does not take the old copy over.

Scoop's Main bucket has [`vulkan`](https://github.com/ScoopInstaller/Main/blob/master/bucket/vulkan.json), the same SDK; see [compared](../compared.md).

[All packages](../../README.md#packages)
