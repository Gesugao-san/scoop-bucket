# Claude-Desktop

| | |
|---|---|
| Manifest | [`bucket/Claude-Desktop.json`](../../bucket/Claude-Desktop.json) |
| Upstream | [claude.com/download](https://claude.com/download) (Anthropic, proprietary) |
| Install | `scoop install -g gesu/Claude-Desktop` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Claude-Desktop) (`unigetui://package?manager=scoop&source=gesu&id=Claude-Desktop`) |

The Claude desktop app for Windows: chats with Claude, Claude Code with a graphical interface, Cowork (Claude working on tasks in a virtual machine on this computer), MCP servers and desktop extensions.

## How it installs

Anthropic ships the app as an MSIX package and documents in [Deploy Claude Desktop for Windows](https://support.claude.com/en/articles/12622703-deploy-claude-desktop-for-windows) how to install it without the interactive setup: provisioned for all users with `Add-AppxProvisionedPackage -Online -SkipLicense -Regions all`. Only a machine-wide install registers the background service Cowork needs; a per-user `Add-AppxPackage` alone gets the app without Cowork. This package does exactly that, and registers the app for the current user right away (other users get it at their next sign-in):

- Global install only, from an elevated shell.
- Downloads the MSIX for x64 or ARM64 from `downloads.claude.ai`, the file `claude.ai/api/desktop/win32/<arch>/msix/latest/redirect` points to. Its name carries a build hash besides the version; Excavator reads both from that redirect. Anthropic publishes no hash file for it: the hashes were computed from the download.
- The install runs in Windows PowerShell (the Appx module fails in PowerShell 7 on some systems).
- If Claude of this version or newer is already installed (also from Anthropic's setup or the Microsoft Store: the package is the same, `Claude_pzs8sxrjxfjjc`), nothing is installed.
- The app keeps its own updater: it updates itself, and `scoop update -g Claude-Desktop` only installs a version newer than the one there. That is Anthropic's second option for managed devices ("Claude Desktop manages the version").
- `scoop uninstall -g Claude-Desktop` removes the app for all users and its provisioning.

*Scoop Apps* gets a **Claude** shortcut to a micro-launcher that starts the packaged app (`shell:AppsFolder\Claude_pzs8sxrjxfjjc!Claude`); the package also has its own Start menu entry.

## Cowork

Cowork needs the Windows feature *Virtual Machine Platform* and a restart:

```powershell
Enable-WindowsOptionalFeature -Online -FeatureName VirtualMachinePlatform -All -NoRestart
```

## Settings and data

Chats and projects are in your Claude account. Local settings, MCP server configuration (`claude_desktop_config.json`), extensions and logs are in `%APPDATA%\Claude`; Claude Code inside the app also uses `%USERPROFILE%\.claude`. They stay after uninstalling.

## Conflicts

Scoop's Extras bucket has [`claude`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/claude.json), another name: it unpacks the older Squirrel `.nupkg` build into the Scoop folder, without package identity and so without Cowork. Do not use both.

[All packages](../../README.md#packages)
