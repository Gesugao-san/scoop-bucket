# Android-CLI

| | |
|---|---|
| Manifest | [`bucket/Android-CLI.json`](../../bucket/Android-CLI.json) |
| Upstream | [developer.android.com](https://developer.android.com/tools/agents/android-cli) (Google, proprietary) |
| Install | `scoop install gesu/Android-CLI` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Android-CLI) (`unigetui://package?manager=scoop&source=gesu&id=Android-CLI`) |

Android CLI is Google's `android` command for building Android apps outside Android Studio, by hand, in scripts and CI, or through a coding agent (Claude Code, Codex, Gemini, Antigravity). It creates projects from templates (`android create`), builds, deploys and starts them (`android run`), installs and updates SDK packages (`android sdk`), manages emulators (`android emulator`; Google lists it as disabled on Windows), inspects and drives the UI of a running app (`android layout`, `android input`), searches the Android Knowledge Base (`android docs`), talks to a running Android Studio (`android studio`) and installs Android skills for agents (`android init`, `android skills`). Version 1.0 was announced as stable at Google I/O on 2026-05-19 ([Android Developers Blog](https://android-developers.googleblog.com/2026/05/android-cli-stable-1-0-agent-development.html)); this is 1.1.16919734 of 2026-11-13. Run `android help` or `android help <command>` for the options, or see Google's [command reference](https://developer.android.com/tools/agents/android-cli/commands).

The command is `android`. The *Android CLI* shortcut in Scoop Apps opens a micro-launcher, written at install time, that prints `android help` and a few common commands and waits for a key: the CLI itself prints help and exits at once.

## What gets installed

Google ships two files for Windows on `dl.google.com/android/cli/<version>/windows_x86_64/`, both signed by Google LLC:

| File | Size | What it is |
|---|---|---|
| `android.exe` | 3 MB | A small launcher (Rust) that Google's installers put on the `PATH`. On every start it reads [`latest/.../METADATA`](https://dl.google.com/android/cli/latest/windows_x86_64/METADATA), downloads the newest `android-cli.exe` when there is one and runs it. |
| `android-cli.exe` | 73 MB | The CLI itself, with its own Java runtime inside. |

This package installs `android-cli.exe` and puts it on the `PATH` as `android`, without the launcher, as Main's `android-cli` does: with the launcher, the CLI would update itself behind Scoop's back, and the version Scoop shows would mean nothing. So update with `scoop update Android-CLI`, not `android update`. What `android update` does without the launcher has not been checked; if it replaces the binary in the Scoop folder, `scoop update -f Android-CLI` puts Scoop's version back. Windows on ARM has no build (only x64; ARM64 Windows may run it emulated, untested).

`checkver` reads the same `METADATA` file (`version=1.1.16919734`), and autoupdate takes the hash from the `android-cli.exe.sha256` Google publishes next to each file, so Excavator also re-hashes the package on every run and catches a file replaced under the same version (see [Checking hashes](../automation.md#checking-hashes)). No mirror: Google publishes only on `dl.google.com`.

## Settings and data

The package persists nothing: the CLI keeps nothing next to its exe.

- On its first start the CLI unpacks itself into `%USERPROFILE%\.android\cli` (`{ANDROID_USER_HOME}/cli/bundles` in the binary; not yet seen on Windows). `%USERPROFILE%\.android` is also where `adb` keeps its keys and Android Studio its AVDs; `ANDROID_USER_HOME` moves all of them.
- Per-user default flags go into `%USERPROFILE%\.androidrc`, one flag per line (for example `--sdk=<path>`).
- The SDK is wherever the CLI finds it: `android info` prints the location. `--sdk=<path>`, on the command line or in `.androidrc`, picks another.

All of these stay after `scoop uninstall`; delete them by hand if you no longer need them.

The CLI sends usage statistics to Google: which commands and option names were used, fixed option values such as template names, and anonymised stack traces, but no file paths or project names ([Overview of Android CLI](https://developer.android.com/tools/agents/android-cli)). `--no-metrics` turns it off for one command. Google does not say whether `--no-metrics` in `.androidrc` works for every command; that has not been checked.

## Compared with main/android-cli

[Main](https://github.com/ScoopInstaller/Main/blob/master/bucket/android-cli.json) has the same `android-cli.exe` (same version and SHA-256 on 2026-12-03) and the same `checkver` and autoupdate. The difference is where the data goes: Main sets `ANDROID_USER_HOME` to `persist\android-cli\userhome` and `ANDROID_HOME` to `persist\android-cli\Sdk` for the whole user account, and adds that SDK's `platform-tools` and `cmdline-tools` to the `PATH`. That keeps everything inside Scoop, but the variables are account-wide: other Android tools that read them (the emulator and its AVDs, Gradle builds without `local.properties`) then look into Scoop's folder too, and the SDK's `adb` competes with [`platform-tools`](platform-tools.md) for the `PATH`. This package changes no environment variable, so the CLI uses the same `.android` folder and SDK as Android Studio and `gesu/platform-tools`.

Both packages are called `android-cli` as far as Scoop is concerned (it ignores case), so only one can be installed; Scoop itself refuses the second. To switch from Main's: `scoop uninstall android-cli`, then `scoop install gesu/Android-CLI`. Main's SDK and user home stay in `%USERPROFILE%\scoop\persist\android-cli`; that is also this package's persist folder name, but this package does not use it. Move what you need out, or point the CLI at the old SDK with `--sdk`.

## Copies installed without Scoop

Google's own ways to install it, from the [Android CLI page](https://developer.android.com/cli), put the launcher on the `PATH`:

| How | Where |
|---|---|
| `install.cmd` (user) | `%USERPROFILE%\AppData\AndroidCLI\android.exe`, added to the user `PATH` |
| `install_admin.cmd` (all users) | `%ProgramData%\AndroidCLI\android.exe` |
| `winget install Google.AndroidCLI` | a `Google.AndroidCLI_*` folder under `%LOCALAPPDATA%\Microsoft\WinGet\Packages` (not checked against winget's manifest) |

On a fresh install `pre_install` looks in these places and stops if it finds one: both copies would answer `android`, and the one that comes first on the `PATH` wins. Remove the other copy first (`winget uninstall Google.AndroidCLI`, or delete the `AndroidCLI` folder and its `PATH` entry), or run `$env:GESU_ALLOW_EXISTING = '1'` in the same shell to keep both (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)). That does not take the old copy over; the two only exist side by side. Both use the same `%USERPROFILE%\.android\cli`, so nothing needs to be moved when you switch.

[All packages](../../README.md#packages)
