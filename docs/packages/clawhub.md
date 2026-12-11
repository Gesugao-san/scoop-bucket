# ClawHub

| | |
|---|---|
| Manifest | [`bucket/ClawHub.json`](../../bucket/ClawHub.json) |
| Upstream | [openclaw/clawhub](https://github.com/openclaw/clawhub) ([clawhub.ai](https://clawhub.ai), MIT) |
| Install | `scoop install gesu/ClawHub` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=ClawHub` |

The CLI of [ClawHub](https://clawhub.ai), the public registry for [OpenClaw](openclaw.md): text-based agent skills (a `SKILL.md` plus files), code and bundle plugins and experimental whole-agent templates, with vector search, versions and moderation. The CLI searches and inspects the catalog, installs, pins, updates and removes skills locally, and publishes your own:

- `clawhub login` (GitHub; `--device` on a headless machine), `clawhub whoami`
- `clawhub search <words>`, `clawhub explore`, `clawhub package explore`, `clawhub inspect <name>`
- `clawhub install <skill>`, `clawhub list`, `clawhub update --all`, `clawhub pin <skill>`, `clawhub uninstall <skill>`
- `clawhub publish`, `clawhub package publish`

The repository also holds the website and its Convex backend; only the CLI is a package. `clawdhub` is its old name, still shipped as a second command.

## How it installs

Like [`OpenClaw`](openclaw.md): the npm package [`clawhub`](https://www.npmjs.com/package/clawhub) is downloaded from the registry (hash: the SHA-512 `integrity`, which autoupdate also reads) and installed with npm from that file, with the app folder as npm's global prefix; its dependencies come from the registry. `clawhub` and `clawdhub` get Scoop shims; *Scoop Apps* gets a **ClawHub** shortcut to `ClawHub-help.cmd`, which shows the version and common commands.

**Node.js.** Needs Node.js 22.13 or later on the 22 line, or 24 or later, and npm (package.json `engines`); `pre_install` stops when there is none or it is too old. Any Node.js on the `PATH` will do: [`NodeJS-LTS`](nodejs-lts.md) or [`NodeJS`](nodejs.md).

## Settings and data

The login token and settings are kept in your profile by the CLI, outside Scoop; installed skills go where you install them (the current workspace's skills folder by default). Neither is touched by updates or `scoop uninstall`.

## Conflicts

On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops when another Scoop app owns `clawhub` or `clawdhub` and warns about a copy outside Scoop (`npm install -g clawhub`). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
