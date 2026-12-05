# Ollama-App

| | |
|---|---|
| Manifest | [`bucket/Ollama-App.json`](../../bucket/Ollama-App.json) |
| Upstream | [ollama/ollama](https://github.com/ollama/ollama) ([ollama.com](https://ollama.com), MIT) |
| Install | `scoop install gesu/Ollama-App` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Ollama-App) (`unigetui://package?manager=scoop&source=gesu&id=Ollama-App`) |

[Ollama](https://ollama.com) with its official tray app: the icon starts and stops the server, and the app has a chat window, model downloads and settings (where models are kept, context length, exposing Ollama to the network). The `ollama` command is the same as in [`Ollama`](ollama.md).

The bucket has three Ollama packages; only one of them can be installed, since they share the `ollama` command, the models and port 11434:

| Package | What it is |
|---|---|
| [`Ollama`](ollama.md) | CLI and server, `ollama-windows-amd64.zip` (NVIDIA CUDA 12 and 13, Vulkan, CPU) or `-arm64.zip` |
| [`Ollama-ROCm`](ollama-rocm.md) | The same plus upstream's ROCm add-on for AMD Radeon GPUs (x64 only) |
| [`Ollama-App`](ollama-app.md) | The official tray app with its chat window and settings, unpacked from `OllamaSetup.exe` |

Downloads `OllamaSetup.exe` (Inno Setup) and unpacks it with innounp instead of running it, the way Scoop's Extras bucket does ([`ollama-full`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/ollama-full.json), 0.40.21 as of December 2026, same hash): the setup carries x64 files marked `,1.` and ARM64 files marked `,2.`, and `pre_install` keeps the ones for this machine under their real names. Autoupdate takes the hash from `sha256sum.txt`.

## Shortcuts and autostart

*Scoop Apps* gets **Ollama**, the tray app (`ollama app.exe`), which starts the server. Unlike the setup, unpacking adds no autostart: to start Ollama with Windows, copy that shortcut into `shell:startup`.

## Updates

The app checks for new versions on its own and offers to install them; that would run the official setup, which installs a second copy into `%LOCALAPPDATA%\Programs\Ollama`. Update with `scoop update Ollama-App` instead (quit the app first), and turn automatic update downloads off in the app's settings if it offers the switch.

## Settings and data

Models (`%USERPROFILE%\.ollama\models`, often tens of GB), the key that identifies you to ollama.com and the history are in `%USERPROFILE%\.ollama`, outside Scoop: they survive updates and `scoop uninstall --purge`, and every Ollama package uses the same ones, so switching between them keeps the models. `OLLAMA_MODELS` moves the models to another drive; other server settings are environment variables too (`OLLAMA_HOST`, `OLLAMA_CONTEXT_LENGTH`, `OLLAMA_KEEP_ALIVE`; see `ollama serve --help`). Set them for your account (*Settings > System > About > Advanced system settings > Environment Variables*) and restart the server.

## Conflicts

`pre_install` stops a fresh install while one of the other two Ollama packages is installed, and while Ollama's own setup is (`%LOCALAPPDATA%\Programs\Ollama`, which it also puts on the user `PATH`); `$env:GESU_ALLOW_EXISTING = '1'` installs anyway, side by side, and does not take that copy over: uninstall *Ollama* in *Settings > Apps* to remove it (the models stay). Only one server can listen on port 11434 at a time. `scoop update` stops while a server, runner or tray app from the package runs, since Windows locks their files: quit Ollama first.

The app keeps its own settings, logs and downloaded updates in `%LOCALAPPDATA%\Ollama`, also outside Scoop. Scoop treats `extras/ollama-full` and `gesu/Ollama-App` as different apps; the conflict check counts only this bucket's packages and Ollama's setup, so do not install `ollama-full` next to one of them.

[All packages](../../README.md#packages)
