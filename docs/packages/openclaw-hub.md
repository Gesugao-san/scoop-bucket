# OpenClaw-Hub

| | |
|---|---|
| Manifest | [`bucket/OpenClaw-Hub.json`](../../bucket/OpenClaw-Hub.json) |
| Upstream | [openclaw/openclaw-windows-node](https://github.com/openclaw/openclaw-windows-node) (OpenClaw Foundation, MIT) |
| Install | `scoop install gesu/OpenClaw-Hub` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=OpenClaw-Hub) (`unigetui://package?manager=scoop&source=gesu&id=OpenClaw-Hub`) |

**OpenClaw Windows Hub** (*OpenClaw Companion* in the Start menu), the native WinUI desktop app for [OpenClaw](openclaw.md) and upstream's recommended way to use it on Windows 10 20H2+ and 11: a tray icon with status, first-run setup of a Gateway, a chat window, *Command Center* diagnostics, Windows node mode (the agent can use the screen, camera, notifications and run commands, each only after approval) and a local MCP server mode for MCP clients.

## How it installs

Downloads upstream's signed setup for x64 or ARM64 (`OpenClawCompanion-Setup-x64.exe`, `-arm64.exe`; Inno Setup) from the GitHub release and runs it silently for your account (`/VERYSILENT /CURRENTUSER`), without admin rights. It is not unpacked: the app is a WinUI tray app with its own Start menu shortcuts (Gateway Setup, Chat, Settings, Check for Updates), and the setup is upstream's supported way to install it. So:

- The app lives where its setup puts it, under `%LOCALAPPDATA%\Programs`; an existing copy is updated in place, so one installed without Scoop is taken over.
- The setup stops while the app runs: close it from the tray first.
- *Scoop Apps* gets an **OpenClaw Hub** shortcut to a micro-launcher that starts the installed app (found through its uninstall entry), next to the setup's own shortcuts.
- `scoop update OpenClaw-Hub` runs the new setup over it. The app's own *Check for Updates* does the same; either way works.
- `scoop uninstall OpenClaw-Hub` runs the app's own uninstaller. Your OpenClaw data stays.

Upstream publishes no hash files; the hashes were computed from the release files, and autoupdate hashes the downloads. Excavator follows the `releases/latest/download` redirect for the version.

## Gateway

On first launch, setup offers a local **native Gateway** (installed from the Microsoft Store with WinGet, needs a Windows capability that not every PC has; see [`WinGet`](winget.md)), a local Gateway in an app-owned **WSL** distro, or a connection to an existing Gateway, such as the one from [`OpenClaw`](openclaw.md) (`openclaw gateway status` shows its address). The Store and WSL Gateways are updated by the Store and by the app, not by Scoop.

## Other buckets

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
