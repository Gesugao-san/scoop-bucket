# OpenClaw

| | |
|---|---|
| Manifest | [`bucket/OpenClaw.json`](../../bucket/OpenClaw.json) |
| Upstream | [openclaw/openclaw](https://github.com/openclaw/openclaw) ([openclaw.ai](https://openclaw.ai), OpenClaw Foundation, MIT) |
| Install | `scoop install gesu/OpenClaw` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=OpenClaw) (`unigetui://package?manager=scoop&source=gesu&id=OpenClaw`) |

[OpenClaw](https://openclaw.ai), a self-hosted AI assistant: you talk to it through chat apps you already use (Telegram, Discord, Slack, WhatsApp, iMessage and others), and it runs on your own machine with the model provider you choose. This package is the command-line interface. OpenClaw is split into packages by role:

| Package | Role |
|---|---|
| `OpenClaw` (this one) | the CLI and the code, from npm |
| [`OpenClaw-Gateway`](openclaw-gateway.md) | runs the **Gateway**, the local service that holds sessions, tools and channel connections, as a Scheduled Task |
| [`OpenClaw-Dashboard`](openclaw-dashboard.md) | a Scoop Apps shortcut to the Gateway's web Control UI |
| [`OpenClaw-Hub`](openclaw-hub.md) | the Windows tray app |
| [`ClawHub`](clawhub.md) | the CLI of the public skill registry |

The CLI alone is enough to talk to a Gateway on another machine or to manage config and skills.

**Since 11 December 2026** this package no longer stands for the Gateway: see the [CHANGELOG](../../CHANGELOG.md#2026-12-11-openclaw-split-into-openclaw-openclaw-gateway-and-openclaw-dashboard).

## How it installs

OpenClaw is published as the npm package [`openclaw`](https://www.npmjs.com/package/openclaw). The package downloads its tarball from the npm registry (hash: the SHA-512 `integrity` from the registry, which autoupdate also reads) and runs what `npm install -g openclaw` would do, from that file and with the app folder as npm's global prefix: OpenClaw lands in `node_modules\openclaw`, npm fetches its dependencies from the registry and writes `openclaw.cmd`, which gets a Scoop shim. `--allow-scripts=openclaw` lets npm 11.16 and later run OpenClaw's own install script, which prepares its bundled plugins, as upstream's instructions say. So installing needs internet access, and the folder is large (several hundred MB).

**Node.js.** OpenClaw needs Node.js 24.16 or later on the 24 line, or 26.1 or later (upstream recommends 24.22.1+ or 26.12.1+ for security fixes), and npm. It does not `depend` on one package, since [`NodeJS`](nodejs.md) and [`NodeJS-LTS`](nodejs-lts.md) cannot be installed together and any Node.js on the `PATH` will do; `pre_install` stops when there is none or it is too old. Upstream's own PowerShell installer brings a Node.js of its own; this package uses yours.

## First run

```powershell
openclaw onboard
scoop install gesu/OpenClaw-Gateway
```

Onboarding asks for a model provider and its key and the channels to connect. [`OpenClaw-Gateway`](openclaw-gateway.md) then registers the Gateway to start on its own (`openclaw onboard --install-daemon` does both in one go): a Scheduled Task named *OpenClaw Gateway* (from an elevated console it can start before you log on), or a login item in the Startup folder when the task cannot be created. Then `openclaw gateway status` and `openclaw dashboard` (the Control UI in the browser). *Scoop Apps* gets an **OpenClaw** shortcut to `OpenClaw-help.cmd`, a micro-launcher (not `OpenClaw.cmd`: Windows ignores case, and that name is npm's `openclaw.cmd`) that shows the version and these first steps.

## Updates

Update with `scoop update OpenClaw`, not `openclaw update`: that updates npm's global copy, not the one in the Scoop folder. The Gateway's Scheduled Task starts a `gateway.cmd` that names the version folder, so before an update `pre_uninstall` stops a running Gateway task (its `node` holds files of the old folder), and after it `post_install` runs `openclaw gateway install --force`, which rewrites the launcher for the new version and starts the Gateway again. If that fails, the package says so; run it yourself and check `openclaw gateway status`.

## Settings and data

Everything OpenClaw keeps is in `%USERPROFILE%\.openclaw` (or the folder in `OPENCLAW_STATE_DIR`): `openclaw.json`, `.env` with the keys, the workspace, the agents' SQLite databases, skills and logs. It is outside the Scoop folder: it survives updates and `scoop uninstall --purge`, and it is shared with any other OpenClaw on this machine, including the Windows Hub's native Gateway profile (which keeps a profile of its own). Back it up like any other secret.

## Uninstalling

Uninstall `OpenClaw-Gateway` first (it runs `openclaw gateway uninstall`, which removes the Scheduled Task), or run that command yourself. If the task is still there, `scoop uninstall OpenClaw` warns that it stays and will fail to start; delete it in Task Scheduler. See upstream's [uninstall guide](https://github.com/openclaw/openclaw/blob/HEAD/docs/install/uninstall.md) for removing the data too.

## Security

OpenClaw gives a language model access to your chats and can run commands and edit files on this computer through its tools. Read upstream's security documentation before connecting channels, keep the Gateway on loopback unless you know why not, and approve paired devices and node commands deliberately.

## Other buckets

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
