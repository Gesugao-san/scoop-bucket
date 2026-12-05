# WebView2-Runtime-Debloated

| | |
|---|---|
| Manifest | [`bucket/WebView2-Runtime-Debloated.json`](../../bucket/WebView2-Runtime-Debloated.json) |
| Upstream | [Microsoft Edge WebView2](https://developer.microsoft.com/microsoft-edge/webview2/) (Microsoft, proprietary, [license](https://developer.microsoft.com/microsoft-edge/api/eula/webview2)) |
| Install | `scoop install -g gesu/WebView2-Runtime-Debloated   # global, from an elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=WebView2-Runtime-Debloated) (`unigetui://package?manager=scoop&source=gesu&id=WebView2-Runtime-Debloated`) |

[`WebView2-Runtime`](webview2-runtime.md) without Copilot, the telemetry clients and parts of Edge that WebView2 apps do not use, and with only the languages this machine needs: everything on that page (global install, the machine-wide policy, rights for sandboxed apps, architectures, updates, the Evergreen runtime) applies here too. Only one of the two can be installed. If an app misbehaves, try `WebView2-Runtime`, which is Microsoft's runtime unchanged, before reporting it.

## What is removed

After Scoop has checked the cab's hash and unpacked it, `pre_install` deletes the files listed in [`scripts/webview2-runtime/debloat.psd1`](../../scripts/webview2-runtime/debloat.psd1), on every install and update. On 158.0.4370.61 x64 that is 186 files and folders, about 178 MB of 950 MB.

| Group | Files | What they are |
|---|---|---|
| Copilot | `mscopilot.exe`, `copilotapp.exe`, `Copilot.dat`, `copilot_overlay_*.pak`, `Locales\copilot_overlay_strings_*.pak`, `Installer\copilot_setup.exe`, `unified_copilot_telemetry.dll` | Edge's Copilot app, its overlay, its installer and its telemetry (92 files, 18.5 MB); WebView2 apps do not call them |
| Telemetry | `oneds.dll`, `telclient.dll`, `msedge_wer.dll`, `edge_feedback\` | Microsoft's 1DS and telemetry clients, crash reports through Windows Error Reporting, trace profiles for Edge's feedback tool |
| Unused | `dual_engine_adapter_*.dll`, `wdag.dll`, `notification_helper.exe`, `platform_experiences_helper.exe`, `onnxruntime.dll`, `PdfPreview\`, `AdSelectionAttestationsPreloaded\` | IE mode, Application Guard (retired), Edge's web push notifications and "platform experiences", on-device AI models, Explorer's PDF preview handler (registered only by Edge), Privacy Sandbox ad attestations |
| Languages | every `Locales\*.pak` but those kept | Kept: `en-US`, and the display and regional languages of the machine and of the user who runs the install, each also by its neutral name (`ru-RU` keeps `ru.pak`). Apps asking for another language get English. |

Kept on purpose: the engine and its signatures, media and graphics libraries, the Visual C++ runtime files, `oneauth.dll` (Microsoft account sign-in in Teams and Office), `mip_core_gn.dll` (Office sensitivity labels), `mspdf.dll` (the PDF viewer), `learning_tools.dll` (Immersive Reader), `WidevineCdm\` (protected video) and `Trust Protection Lists\` (tracking prevention).

None of the removed files is in the import table of another binary of the runtime (checked with `pefile` on 158.0.4370.61), but Chromium loads many libraries at run time, so a removal can still break a feature. **Not tested on Windows yet.** Each group is in the list on its own, so a line that breaks something can be taken out.

The install is global, from an elevated shell, so "the installing user" is usually an administrator account: to keep another language, run the install from a shell of a user with that display language, or reinstall after changing it (`scoop uninstall -g WebView2-Runtime-Debloated`, then install again).

## Policy

`ExperimentationAndConfigurationServiceControl = 0` in `HKLM\SOFTWARE\Policies\Microsoft\Edge\WebView2`: no communication with Microsoft's Experimentation and Configuration Service, which otherwise downloads configurations and feature experiments. Microsoft documents the value and does not recommend it ([policy reference](https://learn.microsoft.com/deployedge/microsoft-edge-webview-policies#experimentationandconfigurationservicecontrol)). `scoop uninstall` removes it (when it is still 0). WebView2 has no policy that turns off diagnostic data as such: that follows Windows' own diagnostic data setting.

## Evergreen's SetupMetrics

The Evergreen runtime stays installed next to this package (see [`WebView2-Runtime`](webview2-runtime.md#next-to-the-evergreen-runtime)), and its installer leaves `SetupMetrics\*.pma` in `%ProgramFiles(x86)%\Microsoft\EdgeWebView\Application`: its own metrics, which the runtime adds to the usage statistics it may report to Microsoft. After registering the runtime, the installer step deletes that folder (also under `%ProgramFiles%` and `%LOCALAPPDATA%`, where per-user or 64-bit copies put it), on every install and update of this package. MicrosoftEdgeUpdate recreates it with each Evergreen update until EdgeUpdate is turned off; then nothing writes it any more. The package itself has no such folder: it is unpacked from a cab, without an installer.

## Other packages

None of Scoop's official buckets has a debloated WebView2 runtime (checked on 2026-12-04); `extras/webview2` is Microsoft's cab unchanged, see [`WebView2-Runtime`](webview2-runtime.md#other-packages).

[All packages](../../README.md#packages)
