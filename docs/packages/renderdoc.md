# RenderDoc

| | |
|---|---|
| Manifest | [`bucket/RenderDoc.json`](../../bucket/RenderDoc.json) |
| Upstream | [renderdoc.org](https://renderdoc.org) ([baldurk/renderdoc](https://github.com/baldurk/renderdoc), MIT) |
| Install | `scoop install gesu/RenderDoc` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=RenderDoc` |

Stand-alone graphics debugger: launches a program, captures single frames and lets you inspect every draw call, resource, shader and pipeline state, for Vulkan, D3D11, D3D12, OpenGL and OpenGL ES. Programs can also trigger captures through its in-application API; the [BRUTAL](https://github.com/ahwootech/BRUTAL) framework does this in `Brutal.RenderDoc`.

Uses upstream's portable zip (x64, which also carries the x86 capture DLLs, and x86) rather than the MSI. The commands `qrenderdoc` (the UI) and `renderdoccmd` (command line) go on the `PATH`, and *RenderDoc* goes into Scoop Apps. The MSI registers RenderDoc's Vulkan capture layer; for the zip RenderDoc asks to do it itself, so the package does it instead: `renderdoc.json` is registered under `HKCU\SOFTWARE\Khronos\Vulkan\ImplicitLayers` (`HKLM` with `-g`) through `current`, so updates keep it valid. The layer only activates in programs that RenderDoc launches. `scoop uninstall RenderDoc` removes it. The x86 layer in `x86\` is not registered (32-bit Vulkan programs are rare); RenderDoc's own *Fix* button does it when needed.

`checkver` reads the newest stable build from [renderdoc.org/builds](https://renderdoc.org/builds). Upstream publishes GPG signatures (`.sig`) next to each file; the package checks only the SHA-256 hash.

## Settings and data

Settings, recent files and the capture list are in `%APPDATA%\qrenderdoc`, outside Scoop; they stay after uninstall. Captures (`.rdc`) are saved where you choose, by default in `%TEMP%\RenderDoc`.

## Conflicts

A fresh install stops if RenderDoc is installed with its MSI (an Uninstall entry named *RenderDoc*): both would register a capture layer. Uninstall it first (*Settings > Apps*, or [Bulk-Crap-Uninstaller](bulk-crap-uninstaller.md), see [Moving from a standalone install](../migrating.md)). `$env:GESU_ALLOW_EXISTING = '1'` keeps both side by side; it does not take the old copy over.

Scoop's Extras bucket has [`renderdoc`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/renderdoc.json), unpacked from the MSI without the layer registration; see [compared](../compared.md).

[All packages](../../README.md#packages)
