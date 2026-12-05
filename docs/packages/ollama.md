# Ollama

| | |
|---|---|
| Manifest | [`bucket/Ollama.json`](../../bucket/Ollama.json) |
| Upstream | [ollama/ollama](https://github.com/ollama/ollama) ([ollama.com](https://ollama.com), MIT) |
| Install | `scoop install gesu/Ollama` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Ollama) (`unigetui://package?manager=scoop&source=gesu&id=Ollama`) |

[Ollama](https://ollama.com) runs large language models (Llama, Qwen, Gemma, DeepSeek, Mistral and many others from its library) on this computer, on the GPU where it can, and serves them through a local API that many programs use.

The bucket has three Ollama packages; only one of them can be installed, since they share the `ollama` command, the models and port 11434:

| Package | What it is |
|---|---|
| [`Ollama`](ollama.md) | CLI and server, `ollama-windows-amd64.zip` (NVIDIA CUDA 12 and 13, Vulkan, CPU) or `-arm64.zip` |
| [`Ollama-ROCm`](ollama-rocm.md) | The same plus upstream's ROCm add-on for AMD Radeon GPUs (x64 only) |
| [`Ollama-App`](ollama-app.md) | The official tray app with its chat window and settings, unpacked from `OllamaSetup.exe` |

Downloads the official zip from the GitHub release: `ollama-windows-amd64.zip` (about 1.7 GB: `ollama.exe` and its libraries for NVIDIA GPUs with CUDA 12 and 13, for other GPUs with Vulkan, and for CPUs) or `ollama-windows-arm64.zip`. Autoupdate takes the hashes from the release's `sha256sum.txt`. Same files and hashes as Scoop's Main bucket ([`ollama`](https://github.com/ScoopInstaller/Main/blob/master/bucket/ollama.json), 0.40.21 as of December 2026).

## Commands and shortcuts

- `ollama`: `ollama run <model>` downloads a model if needed and chats with it; `pull`, `list`, `ps`, `rm`, `create`; `ollama serve` runs the server.

The server has to run for the other commands. *Scoop Apps* gets **Ollama Server**, a micro-launcher that runs `ollama serve` in a console window (close the window to stop it), and **Ollama**, one that shows the version and common commands. There is no tray icon and no autostart: for those, use [`Ollama-App`](ollama-app.md), or put the *Ollama Server* shortcut into `shell:startup`. Programs that use Ollama's API (Open WebUI, editors, [`OpenClaw`](openclaw.md)) reach it on `http://127.0.0.1:11434`.

## Settings and data

Models (`%USERPROFILE%\.ollama\models`, often tens of GB), the key that identifies you to ollama.com and the history are in `%USERPROFILE%\.ollama`, outside Scoop: they survive updates and `scoop uninstall --purge`, and every Ollama package uses the same ones, so switching between them keeps the models. `OLLAMA_MODELS` moves the models to another drive; other server settings are environment variables too (`OLLAMA_HOST`, `OLLAMA_CONTEXT_LENGTH`, `OLLAMA_KEEP_ALIVE`; see `ollama serve --help`). Set them for your account (*Settings > System > About > Advanced system settings > Environment Variables*) and restart the server.

## Conflicts

`pre_install` stops a fresh install while one of the other two Ollama packages is installed, and while Ollama's own setup is (`%LOCALAPPDATA%\Programs\Ollama`, which it also puts on the user `PATH`); `$env:GESU_ALLOW_EXISTING = '1'` installs anyway, side by side, and does not take that copy over: uninstall *Ollama* in *Settings > Apps* to remove it (the models stay). Only one server can listen on port 11434 at a time. `scoop update` stops while a server, runner or tray app from the package runs, since Windows locks their files: quit Ollama first.

Scoop's Main bucket has [`ollama`](https://github.com/ScoopInstaller/Main/blob/master/bucket/ollama.json), the same zip without shortcuts; Scoop treats it and `gesu/Ollama` as the same app.

[All packages](../../README.md#packages)
