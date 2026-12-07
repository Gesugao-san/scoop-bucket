# Windows-Calculator

| | |
|---|---|
| Manifest | [`bucket/Windows-Calculator.json`](../../bucket/Windows-Calculator.json) |
| Upstream | [microsoft/calculator](https://github.com/microsoft/calculator) (MIT; the graphing engine is Microsoft's own), delivered through the [Microsoft Store](https://apps.microsoft.com/detail/9wzdncrfhvn5) |
| Install | `scoop install gesu/Windows-Calculator` (not with `-g`) |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Windows-Calculator) (`unigetui://package?manager=scoop&source=gesu&id=Windows-Calculator`) |

The Calculator that comes with Windows, for putting it back after it was removed (with [`Bulk-Crap-Uninstaller`](bulk-crap-uninstaller.md), for example) or on a Windows without the Store. Microsoft publishes no build of it outside the Store: the GitHub repository has no releases, and a build from its sources lacks graphing.

## How it installs

The package downloads nothing itself but the bucket's `LICENSE` (Scoop needs a download). Its installer, [`scripts/windows-calculator/StoreApp.ps1`](../../scripts/windows-calculator/StoreApp.ps1), does what the Store does:

1. asks the Store's delivery service (FE3, `fe3.delivery.mp.microsoft.com`) for Calculator's packages, by its Store category `e632fe90-a5ba-43aa-bf81-9de8413e83d8`; the answer lists every version and the frameworks with their SHA-256 digests;
2. takes the bundle of the package's version, gets a short-lived download link for it and checks the file against Microsoft's SHA-256;
3. reads the frameworks it needs from its `AppxManifest.xml` (today `Microsoft.UI.Xaml.2.8`, `Microsoft.VCLibs.140.00`, `.UWPDesktop`, `Microsoft.NET.Native.Framework.2.2` and `.Runtime.2.2`) and downloads only those missing or too old, the same way;
4. installs them with `Add-AppxPackage`, which checks Microsoft's signature on every package.

If this version or a newer one is installed, it does nothing. Per user only: Store apps are installed for an account, not with `scoop install -g`.

`checkver` asks FE3 for the newest version the same way. FE3 is not documented for this use: if Microsoft changes it, installs and version checks fail with an error and change nothing.

The *Windows Calculator* shortcut in Scoop Apps opens the app through a micro-launcher (`shell:AppsFolder\Microsoft.WindowsCalculator_8wekyb3d8bbwe!App`); Windows' own Start menu entry stays too.

## Updates and removal

The Store keeps updating Calculator if it is there; `scoop update` installs the version this manifest names when it is newer than the installed one. `scoop uninstall` leaves Calculator installed, as Windows ships it; to remove it:

```powershell
Get-AppxPackage Microsoft.WindowsCalculator | Remove-AppxPackage
```

[All packages](../../README.md#packages)
