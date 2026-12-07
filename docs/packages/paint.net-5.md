# Paint.NET-5

| | |
|---|---|
| Manifest | [`bucket/Paint.NET-5.json`](../../bucket/Paint.NET-5.json) |
| Upstream | [getpaint.net](https://www.getpaint.net) ([paintdotnet/release](https://github.com/paintdotnet/release), dotPDN LLC, freeware) |
| Install | `scoop install gesu/Paint.NET-5` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Paint.NET-5) (`unigetui://package?manager=scoop&source=gesu&id=Paint.NET-5`) |

Paint.NET: an image and photo editor with layers, unlimited history, adjustments and effects, and a large plugin ecosystem (effects, file types, shapes). Free for any use, commercial included; the license forbids selling or modifying it.

Downloads the portable zip (x64 or ARM64) from the [GitHub releases](https://github.com/paintdotnet/release/releases) where dotPDN publishes every build; the stable tags are `v<version>` (alphas and betas have `-alpha`/`-beta` tags and are skipped). Upstream publishes no hash. The zip carries its own .NET runtime, so nothing else is needed, but it needs Windows 10 or later (Windows 7 SP1 and 8.1 lost support with 5.2). For XP and Vista there is [`Paint.NET-3`](paint.net-3.md).

## Settings and data

The portable zip turns on portable mode (`PaintDotNet.Configuration.json`), so Paint.NET keeps everything next to its exe: settings in `PaintDotNet.AppSettings.json`, palettes and the like in `UserFiles`, plugins in `Effects`, `FileTypes` and `Shapes`. All are persisted in `%USERPROFILE%\scoop\persist\Paint.NET-5`; the plugins that come with Paint.NET (AVIF, DDS, JPEG XL, WebP) live in `Bundled` and are updated with it. Portable mode also turns the built-in updater off: update with `scoop update Paint.NET-5`, which stops while Paint.NET runs. Settings of an installed copy (registry and `%APPDATA%`) are not copied over; plugins from it can be copied into the persisted folders. *Scoop Apps* gets **Paint.NET**; the command is `paintdotnet`.

## Conflicts

A fresh install stops while another Scoop app owns the `paintdotnet` command (such as `extras/paint.net`), and warns about a `paintdotnet.exe` on the PATH installed without Scoop. An installed Paint.NET and this one can live side by side with separate settings.

**Before 7 December 2026** this package was `Paint.NET`. `Paint.NET` is now an alias of this package. See the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
