# Ollama-ROCm

| | |
|---|---|
| Manifest | [`bucket/Ollama-ROCm.json`](../../bucket/Ollama-ROCm.json) |
| Upstream | [ollama/ollama](https://github.com/ollama/ollama) ([ollama.com](https://ollama.com), MIT) |
| Install | `scoop install gesu/Ollama-ROCm` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Ollama-ROCm) (`unigetui://package?manager=scoop&source=gesu&id=Ollama-ROCm`) |

[Ollama](https://ollama.com) as in [`Ollama`](ollama.md), plus upstream's ROCm libraries, so that AMD Radeon GPUs run models with ROCm instead of Vulkan. Which Radeon cards ROCm supports, and which need `HSA_OVERRIDE_GFX_VERSION`, is in Ollama's [GPU documentation](https://github.com/ollama/ollama/blob/HEAD/docs/gpu.md) and the `README_ROCm.txt` the package ships. NVIDIA and Vulkan support is the same as in `Ollama`.

The bucket has three Ollama packages; only one of them can be installed, since they share the `ollama` command, the models and port 11434:

| Package | What it is |
|---|---|
| [`Ollama`](ollama.md) | CLI and server, `ollama-windows-amd64.zip` (NVIDIA CUDA 12 and 13, Vulkan, CPU) or `-arm64.zip` |
| [`Ollama-ROCm`](ollama-rocm.md) | The same plus upstream's ROCm add-on for AMD Radeon GPUs (x64 only) |
| [`Ollama-App`](ollama-app.md) | The official tray app with its chat window and settings, unpacked from `OllamaSetup.exe` |

Downloads two files from the GitHub release and unpacks them into one folder: the regular `ollama-windows-amd64.zip` and the add-on `ollama-windows-amd64-rocm.zip` (about 280 MB, only `lib\ollama\rocm_v7_1`), as upstream intends. x64 only: there is no ROCm build for ARM64. Autoupdate takes both hashes from `sha256sum.txt`. Not in Scoop's official buckets.

## Commands and shortcuts

- `ollama`: `ollama run <model>` downloads a model if needed and chats with it; `pull`, `list`, `ps`, `rm`, `create`; `ollama serve` runs the server.

The server has to run for the other commands. *Scoop Apps* gets **Ollama Server**, a micro-launcher that runs `ollama serve` in a console window (close the window to stop it), and **Ollama**, one that shows the version and common commands. There is no tray icon and no autostart: for those, use [`Ollama-App`](ollama-app.md), or put the *Ollama Server* shortcut into `shell:startup`. Programs that use Ollama's API (Open WebUI, editors, [`OpenClaw`](openclaw.md)) reach it on `http://127.0.0.1:11434`.

## Settings and data

Models (`%USERPROFILE%\.ollama\models`, often tens of GB), the key that identifies you to ollama.com and the history are in `%USERPROFILE%\.ollama`, outside Scoop: they survive updates and `scoop uninstall --purge`, and every Ollama package uses the same ones, so switching between them keeps the models. `OLLAMA_MODELS` moves the models to another drive; other server settings are environment variables too (`OLLAMA_HOST`, `OLLAMA_CONTEXT_LENGTH`, `OLLAMA_KEEP_ALIVE`; see `ollama serve --help`). Set them for your account (*Settings > System > About > Advanced system settings > Environment Variables*) and restart the server.

## Conflicts

`pre_install` stops a fresh install while one of the other two Ollama packages is installed, and while Ollama's own setup is (`%LOCALAPPDATA%\Programs\Ollama`, which it also puts on the user `PATH`); `$env:GESU_ALLOW_EXISTING = '1'` installs anyway, side by side, and does not take that copy over: uninstall *Ollama* in *Settings > Apps* to remove it (the models stay). Only one server can listen on port 11434 at a time. `scoop update` stops while a server, runner or tray app from the package runs, since Windows locks their files: quit Ollama first.

[All packages](../../README.md#packages)
