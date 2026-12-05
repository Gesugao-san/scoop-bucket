# Claude-Code

| | |
|---|---|
| Manifest | [`bucket/Claude-Code.json`](../../bucket/Claude-Code.json) |
| Upstream | [code.claude.com](https://code.claude.com) (Anthropic, proprietary) |
| Install | `scoop install gesu/Claude-Code` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Claude-Code) (`unigetui://package?manager=scoop&source=gesu&id=Claude-Code`) |

[Claude Code](https://code.claude.com), Anthropic's agentic coding tool: it reads and edits the project in the current folder, runs commands, works with Git and connects to MCP servers, from the terminal. It needs a Claude Pro, Max, Team or Enterprise subscription or an Anthropic Console account (the free plan does not include it), or a cloud provider such as Amazon Bedrock.

Downloads the native `claude.exe` (x64 or ARM64; signed by *Anthropic, PBC*) from Anthropic's release bucket on `downloads.claude.ai`, the same file the official installer and winget fetch. The hash comes from the release's `manifest.json`, which Anthropic signs with its release key; autoupdate reads the newest version from the bucket's `latest` file and the hash from that version's `manifest.json`. Same files and hashes as Scoop's Main bucket ([`claude-code`](https://github.com/ScoopInstaller/Main/blob/master/bucket/claude-code.json), 2.1.337 as of December 2026), which uses the same bucket through its Google Cloud Storage address.

## Commands and shortcuts

- `claude`: the session in the current folder; `claude doctor` checks the installation, `claude --help` lists the rest.

*Scoop Apps* gets **Claude Code**, a micro-launcher that starts `claude` in your profile folder instead of the app folder. For a project, open a console in its folder and run `claude`.

## Updates

The native installer's copies update themselves in the background. This one is updated by Scoop: the package sets `DISABLE_AUTOUPDATER=1` for your account (Scoop removes the variable on uninstall), the switch Anthropic documents for installs managed by another channel, and `claude doctor` then shows auto-updates as disabled. `claude update` still works, but replaces the exe inside the Scoop folder behind Scoop's back; use `scoop update Claude-Code`. To follow the *stable* channel instead of *latest*, there is no separate package yet.

## Settings and data

Settings, the login, MCP servers, plugins and session history are in `%USERPROFILE%\.claude` and `%USERPROFILE%\.claude.json`, outside Scoop, and shared with the Claude Desktop app, the VS Code extension and any other Claude Code on this machine: they survive updates and `scoop uninstall --purge`.

## Git and shells

Git for Windows is optional. With it, Claude Code runs its Bash tool in Git Bash (set `CLAUDE_CODE_GIT_BASH_PATH` in `settings.json` if it is not found); without it, it runs commands in PowerShell. Sandboxing needs WSL 2.

## Conflicts

Scoop's Main bucket has [`claude-code`](https://github.com/ScoopInstaller/Main/blob/master/bucket/claude-code.json); Scoop treats it and `gesu/Claude-Code` as the same app (Scoop ignores case), so run `scoop uninstall claude-code` before switching. On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops when another Scoop app owns a `claude` shim and warns about copies outside Scoop on the `PATH`: the native installer's `%USERPROFILE%\.local\bin\claude.exe`, winget's, npm's. Remove those (the native one: delete `%USERPROFILE%\.local\bin\claude.exe` and `%USERPROFILE%\.local\share\claude`), or whichever comes first on the `PATH` answers.

[All packages](../../README.md#packages)
