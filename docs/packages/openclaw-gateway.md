# OpenClaw-Gateway

| | |
|---|---|
| Manifest | [`bucket/OpenClaw-Gateway.json`](../../bucket/OpenClaw-Gateway.json) |
| Upstream | [openclaw/openclaw](https://github.com/openclaw/openclaw) ([openclaw.ai](https://openclaw.ai), MIT) |
| Install | `scoop install gesu/OpenClaw-Gateway` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=OpenClaw-Gateway` |

The **Gateway** of [OpenClaw](openclaw.md): the local service that holds sessions, tools and the connections to chat channels, run as a Scheduled Task at logon. It has no files of its own: the Gateway is `openclaw gateway`, part of the npm package in [`OpenClaw`](openclaw.md), which this package `depends` on. Its only download is the bucket's `LICENSE` at a fixed commit, and its version follows `openclaw` on npm.

## What it does

- **Install**: when OpenClaw is configured (`%USERPROFILE%\.openclaw\openclaw.json` exists), runs `openclaw gateway install`, which registers the Scheduled Task *OpenClaw Gateway* (from an elevated console it can start before you log on; otherwise a Startup login item) and starts it. Without a config it only says to run `openclaw onboard --install-daemon`, which configures and registers in one go. An existing task is taken over as it is.
- **Updates**: the Gateway's code comes with `OpenClaw`, which stops the running task before its own update and refreshes it after (`openclaw gateway install --force`), since the task runs `node` from that package's version folder. Updating this package changes nothing.
- **Uninstall**: runs `openclaw gateway uninstall`, which removes the task.
- *Scoop Apps* gets an **OpenClaw Gateway** shortcut that shows `openclaw gateway status` and waits for a key.

The web interface of the Gateway is opened by [`OpenClaw-Dashboard`](openclaw-dashboard.md). The tray app [`OpenClaw-Hub`](openclaw-hub.md) can use this Gateway too (`openclaw gateway status` shows its address).

## Security

The Gateway gives a language model access to your chats and, through its tools, to commands and files on this computer. Keep it on loopback unless you know why not, and approve paired devices and node commands deliberately.

[All packages](../../README.md#packages)
