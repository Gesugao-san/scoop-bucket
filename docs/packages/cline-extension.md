# Cline-Extension

| | |
|---|---|
| Manifest | [`bucket/Cline-Extension.json`](../../bucket/Cline-Extension.json) |
| Upstream | [Open VSX: saoudrizwan/claude-dev](https://open-vsx.org/extension/saoudrizwan/claude-dev) |
| Install | `scoop install gesu/Cline-Extension` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Cline-Extension` |

The **Cline** extension (`saoudrizwan.claude-dev`) for VS Code-based editors. The terminal version is [`Cline`](cline.md).

Downloads the universal VSIX (Apache-2.0) from [Open VSX](https://open-vsx.org/extension/saoudrizwan/claude-dev), with the SHA-256 Open VSX publishes for it (autoupdate reads it too; `checkver` asks the Open VSX API for the latest version), and installs it with [`Install-EditorExtension.ps1`](../../scripts/common/Install-EditorExtension.ps1) into every VS Code-based editor whose launcher is on the `PATH`: VS Code (`code`), VS Code Insiders (`code-insiders`), Cursor (`cursor`), VSCodium (`codium`) and Windsurf (`windsurf`), with `--install-extension <vsix> --force`. An editor that fails gets a warning; the others still get the extension.

- **Updates**: `scoop update Cline-Extension` installs the new VSIX into the editors again. The editors may update the extension from their own marketplace too; Scoop's version then only records what it installed.
- **Uninstall**: `scoop uninstall Cline-Extension` runs `--uninstall-extension saoudrizwan.claude-dev` in each editor found.
- **An editor installed later**: run the **Cline Extension** shortcut in *Scoop Apps*, which installs the kept VSIX again.

Per user only (`-g` stops): extensions live in each editor's profile (for example `%USERPROFILE%\.vscode\extensions`, or the editor's portable `data` folder, as with [`Cursor`](cursor.md)), outside Scoop. The extension's own settings and history stay in the editor.

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
