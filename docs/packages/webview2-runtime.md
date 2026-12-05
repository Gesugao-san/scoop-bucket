# WebView2-Runtime

| | |
|---|---|
| Manifest | [`bucket/WebView2-Runtime.json`](../../bucket/WebView2-Runtime.json) |
| Upstream | [Microsoft Edge WebView2](https://developer.microsoft.com/microsoft-edge/webview2/) (Microsoft, proprietary, [license](https://developer.microsoft.com/microsoft-edge/api/eula/webview2)) |
| Install | `scoop install -g gesu/WebView2-Runtime   # global, from an elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=WebView2-Runtime) (`unigetui://package?manager=scoop&source=gesu&id=WebView2-Runtime`) |

Microsoft's WebView2 Runtime, the Edge engine that Teams, Office, Windows' widgets and many other apps draw their windows with, as the Fixed Version Microsoft publishes for developers, unchanged, kept current by Scoop instead of MicrosoftEdgeUpdate. **Global install only** (`scoop install -g`, elevated shell); updates and uninstall need admin too. [`WebView2-Runtime-Debloated`](webview2-runtime-debloated.md) is the same without Copilot, telemetry and unused parts; only one of the two can be installed.

This is step 1 of moving Edge and WebView2 from MicrosoftEdgeUpdate to Scoop; the plan is in [`TODO.md`](../../TODO.md#microsoft-edge-without-edgeupdate) and the steps for users in [Moving from the Evergreen WebView2 Runtime](../migrating.md#moving-from-the-evergreen-webview2-runtime).

## How apps find it

A Fixed Version runtime is a plain folder: apps use it only when told where it is. Microsoft's own policy does that for every app at once, and the package sets it machine-wide ([`scripts/webview2-runtime/Invoke-WebView2Runtime.ps1`](../../scripts/webview2-runtime/Invoke-WebView2Runtime.ps1)):

```
HKLM\SOFTWARE\Policies\Microsoft\Edge\WebView2\BrowserExecutableFolder
  *  =  %ProgramData%\scoop\apps\WebView2-Runtime\current
```

The value name `*` means every app ([Microsoft's policy reference](https://learn.microsoft.com/deployedge/microsoft-edge-webview-policies#browserexecutablefolder)); `current` follows each update. Apps that are running keep their runtime until restarted. `scoop uninstall` removes the value (only when it still points into this package), and apps go back to the Evergreen runtime if Windows has one.

WebView2 120 and later runs its renderer in an AppContainer, so Microsoft requires read rights for `ALL APPLICATION PACKAGES` and `ALL RESTRICTED APPLICATION PACKAGES` on a Fixed Version folder ([distribution guide](https://learn.microsoft.com/microsoft-edge/webview2/concepts/distribution)). The package grants them, inheritable, on `%ProgramData%\scoop\apps\WebView2-Runtime`, so every later version folder gets them too. This is also what lets sandboxed apps such as [`Microsoft-Teams`](microsoft-teams.md) read the runtime, which [`extras/webview2`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/webview2.json) does not do.

The *WebView2 Runtime* shortcut in Scoop Apps opens a micro-launcher that shows what apps get: the machine and per-user policies, `WEBVIEW2_BROWSER_EXECUTABLE_FOLDER`, the Evergreen version and the Experimentation and Configuration Service policy.

## Architectures

One cab per Windows architecture: x64, x86 (32-bit Windows) and ARM64. A 32-bit app on 64-bit Windows needs no x86 runtime: the x64 cab has `EBWebView\x86\EmbeddedBrowserWebView.dll` next to `EBWebView\x64\`, the only part loaded into the app's own process, and the ARM64 cab has all three (checked in 158.0.4370.61: every `msedge.dll`, `msedgewebview2.exe` and `EmbeddedBrowserWebView.dll` is built for the folder it is in). The browser processes run on their own, so their architecture does not have to match the app's. Not tested on Windows yet: if a 32-bit app fails, say so in an issue.

## Download and updates

`checkver` reads the [download page](https://developer.microsoft.com/microsoft-edge/webview2/), which lists Fixed Version cabs of the last few releases (154 to 158 on 2026-12-04), and takes the newest release that has all three architectures; the cabs are on `msedge.sf.dl.delivery.mp.microsoft.com`. Microsoft publishes no hash, so Excavator hashes the downloads. Microsoft keeps only recent releases on the page: an older version can be reinstalled only from Scoop's cache. The cab is about 420 MB (x64), the runtime unpacked about 950 MB.

Scoop refuses to update while a program runs from the package folder, and WebView2 apps do: close Teams, Office, widgets and other WebView2 apps before `scoop update -g WebView2-Runtime`, or the update stops and tells you which processes run.

## Next to the Evergreen runtime

Install does not stop when the Evergreen runtime is installed; it warns. Windows 11 treats Evergreen as part of Windows and does not support removing it, and widgets, Search and Windows Update may expect it; the policy makes every app use this package instead, so Evergreen only takes disk space. MicrosoftEdgeUpdate keeps updating Evergreen until it is turned off (step 5 of the plan). Evergreen's `SetupMetrics` folder (`%ProgramFiles(x86)%\Microsoft\EdgeWebView\Application\SetupMetrics\*.pma`) holds metrics its installer recorded; this package has none, see the [migration steps](../migrating.md#moving-from-the-evergreen-webview2-runtime).

Install stops when `WEBVIEW2_BROWSER_EXECUTABLE_FOLDER` is set, for example by `extras/webview2`: apps read that variable too, and Microsoft does not document whether it or the policy wins. Uninstall `extras/webview2` first (`scoop uninstall webview2`) or delete the variable; `$env:GESU_ALLOW_EXISTING = '1'` installs anyway and only lets both exist side by side. A per-user `BrowserExecutableFolder` policy (HKCU) overrides the machine-wide one for that user; install warns about it.

## Other packages

`extras/webview2` is the same Fixed Version cab, installed per user, given to apps through `WEBVIEW2_BROWSER_EXECUTABLE_FOLDER` for the current account only and without read rights for AppContainers; its note says 32-bit apps need the x86 build, which the cabs above contradict ([compared](../compared.md)).

[All packages](../../README.md#packages)
