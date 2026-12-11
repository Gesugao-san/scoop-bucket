# Character-Map-UWP

| | |
|---|---|
| Manifest | [`bucket/Character-Map-UWP.json`](../../bucket/Character-Map-UWP.json) |
| Upstream | [character-map-uwp/Character-Map-UWP](https://github.com/character-map-uwp/Character-Map-UWP) (Edi Wang and contributors, MIT), [Microsoft Store](https://apps.microsoft.com/detail/9wzdncrdxf41) |
| Install | `scoop install gesu/Character-Map-UWP` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Character-Map-UWP) (`unigetui://package?manager=scoop&source=gesu&id=Character-Map-UWP`) |

[Character Map UWP](https://github.com/character-map-uwp/Character-Map-UWP): a modern replacement for the Windows Character Map and Font Viewer, with search by name or code point, variable font axes, a type ramp and calligraphy view, font comparison, and export of glyphs as PNG or SVG and as XAML or FontIcon code. *Character Map UWP* shortcut in Scoop Apps.

**Store app, per user.** The GitHub repository publishes no releases: the Microsoft Store (product `9WZDNCRDXF41`) is the only official build. The package installs it the way [`Windows-Calculator`](windows-calculator.md) does: [`scripts/common/StoreApp.ps1`](../../scripts/common/StoreApp.ps1) asks the Store's delivery service (FE3) for package `58027.265370AB8DB33` (category `286b9518-28d3-4e22-af0a-0ada7cff5b09`, from the Store catalog), checks each file against Microsoft's SHA-256 and installs it with `Add-AppxPackage`, frameworks included. The current version is 2026.9.1.0, for x64 and ARM64 (the last build with x86 was 2025.3.0.0). Excavator reads the newest version from the same service.

The Scoop Apps shortcut starts the app through a micro-launcher (`START shell:AppsFolder\<package family>!<app id>`); the app id is read from the installed package's manifest at install time. `scoop uninstall` leaves the app installed, since the Store may also manage it: remove it with `Get-AppxPackage 58027.265370AB8DB33 | Remove-AppxPackage`. Settings live in the app's own package data, outside Scoop.

Other character maps in the bucket: [`Windows-Character-Map`](windows-character-map.md) (the built-in one), [`BabelMap`](babelmap.md) (the most complete). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
