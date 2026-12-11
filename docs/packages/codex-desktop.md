# Codex-Desktop

| | |
|---|---|
| Manifest | [`bucket/Codex-Desktop.json`](../../bucket/Codex-Desktop.json) |
| Upstream | [developers.openai.com/codex/app](https://developers.openai.com/codex/app/windows) (OpenAI, proprietary) |
| Install | `scoop install gesu/Codex-Desktop` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Codex-Desktop` |

The **Codex app**, OpenAI's desktop app for Codex: parallel agent threads across projects, worktrees, automations, review of the results, and a native Windows sandbox (or WSL 2). Sign in with a ChatGPT account. The terminal version is [`Codex`](codex.md); both use `%USERPROFILE%\.codex`.

OpenAI ships the Windows app only through the Microsoft Store (Store ID `9PLM9XGG6VKS`, package `OpenAI.Codex`). Like [`Windows-Calculator`](windows-calculator.md), the package downloads nothing itself but the bucket's `LICENSE`; its installer, [`scripts/common/StoreApp.ps1`](../../scripts/common/StoreApp.ps1), asks the Store's delivery service (FE3) for the package of this version and the frameworks it needs, checks each file against Microsoft's SHA-256 and installs it for your account with `Add-AppxPackage` (Windows checks the signature). Nothing is downloaded when this version or a newer one is installed. `checkver` asks FE3 for the newest version.

*Scoop Apps* gets a **Codex Desktop** shortcut that looks up the app's AppID (`Get-StartApps`) and starts it.

## Updates and uninstalling

The Store may update the app itself; Scoop's version then only records what was installed through it. `scoop uninstall Codex-Desktop` leaves the app installed; remove it with `Get-AppxPackage OpenAI.Codex | Remove-AppxPackage`.

## Untested

`StoreApp.ps1` was written for Calculator, a bundle; Codex is published as single `.msix` packages per architecture. Whether FE3 lists it the same way has not been checked on Windows yet (FE3's certificate chain is not trusted on Linux, where the bucket's tools were run).

[All packages](../../README.md#packages)
