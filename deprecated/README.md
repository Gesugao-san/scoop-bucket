# deprecated

Manifests of packages that were renamed or retired. Scoop looks for a manifest of an installed app in this folder: if it finds one, `scoop status` marks the app *Deprecated* and `scoop info` shows this manifest, `notes` included, which say what to install instead. Nothing here is installed or updated: Excavator and the tests read `bucket/` only. Each move is described in the [CHANGELOG](../CHANGELOG.md).

| Manifest | Since | Instead |
|---|---|---|
| [`Universal-ADB-Driver.json`](Universal-ADB-Driver.json) | 2026-12-05 | [`Google-USB-Driver`](../docs/packages/google-usb-driver.md), [`Android-Drivers-All`](../docs/packages/android-drivers-all.md) |
| [`MTKClient-Release.json`](MTKClient-Release.json) | 2026-12-01 | [`MTKClient`](../docs/packages/mtkclient.md) |

[Back to the main README](../README.md)
