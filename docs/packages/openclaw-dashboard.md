# OpenClaw-Dashboard

| | |
|---|---|
| Manifest | [`bucket/OpenClaw-Dashboard.json`](../../bucket/OpenClaw-Dashboard.json) |
| Upstream | [openclaw/openclaw](https://github.com/openclaw/openclaw) ([openclaw.ai](https://openclaw.ai), MIT) |
| Install | `scoop install gesu/OpenClaw-Dashboard` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=OpenClaw-Dashboard` |

A *Scoop Apps* shortcut, **OpenClaw Dashboard**, that opens the **Control UI** of [OpenClaw](openclaw.md) in the browser: the Gateway's own web interface for chat, sessions, channels, skills and settings. The Control UI is served by the Gateway, so this package has no files of its own: the shortcut runs `openclaw dashboard`, which opens it with the Gateway's access token, and the package `depends` on [`OpenClaw-Gateway`](openclaw-gateway.md). If the Gateway is not running, the window stays open and says so.

Its only download is the bucket's `LICENSE` at a fixed commit; its version follows `openclaw` on npm.

[All packages](../../README.md#packages)
