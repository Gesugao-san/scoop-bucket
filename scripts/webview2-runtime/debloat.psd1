# What WebView2-Runtime-Debloated removes from Microsoft's Fixed Version runtime, relative to the
# runtime folder. Wildcards as in PowerShell's -Filter. Read by Invoke-WebView2Runtime.ps1 -Action Debloat.
#
# Kept on purpose: the engine (msedge.dll and its .sig, msedge_renderer.dll, msedge_elf.dll,
# msedgewebview2.exe and its .sig, EBWebView\, resources.pak, msedge_*_percent.pak, icudtl.dat,
# v8_context_snapshot.bin), media and graphics (ffmpeg.dll, d3dcompiler_47.dll, dxcompiler.dll,
# vulkan-1.dll, vk_swiftshader*, WidevineCdm\), the Visual C++ runtime files, oneauth.dll (Microsoft
# account sign-in in Teams and Office), mip_core_gn.dll (Office sensitivity labels), mspdf.dll (PDF
# viewer), learning_tools.dll (Immersive Reader), Trust Protection Lists\ (tracking prevention) and
# the small data files. Locales\ is trimmed separately: en-US plus the machine's and the installing
# user's languages.
#
# Not one of these files is in the import table of another binary of the runtime (checked on
# 158.0.4370.61), but Chromium loads many DLLs at run time, so each removal needs testing on Windows.
@{
  Copilot = @(
    'Copilot.dat'
    'copilotapp.exe'
    'mscopilot.exe'
    'copilot_overlay_*.pak'
    'Locales\copilot_overlay_strings_*.pak'
    'Installer\copilot_setup.exe'
    'unified_copilot_telemetry.dll'
  )
  Telemetry = @(
    # 1DS (One Collector) telemetry client and Microsoft's telemetry client.
    'oneds.dll'
    'telclient.dll'
    # Crash reports through Windows Error Reporting.
    'msedge_wer.dll'
    # Trace profiles for Edge's feedback tool.
    'edge_feedback'
  )
  Unused = @(
    # Edge features WebView2 apps do not get: IE mode, Application Guard (retired by Microsoft),
    # web push notifications for the browser, Edge's promotional "platform experiences", on-device
    # AI models, the Explorer PDF preview handler (registered only by Edge) and Privacy Sandbox ad
    # attestations.
    'dual_engine_adapter_*.dll'
    'wdag.dll'
    'notification_helper.exe'
    'platform_experiences_helper.exe'
    'onnxruntime.dll'
    'PdfPreview'
    'AdSelectionAttestationsPreloaded'
  )
}
