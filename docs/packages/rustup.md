# Rustup

| | |
|---|---|
| Manifest | [`bucket/Rustup.json`](../../bucket/Rustup.json) |
| Upstream | [rustup.rs](https://rustup.rs) ([rust-lang/rustup](https://github.com/rust-lang/rustup), MIT or Apache-2.0) |
| Install | `scoop install gesu/Rustup` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Rustup) (`unigetui://package?manager=scoop&source=gesu&id=Rustup`) |

The official installer and toolchain manager for [Rust](https://www.rust-lang.org): it installs `rustc`, `cargo` and the rest of a toolchain, keeps them up to date and switches between stable, beta, nightly and other targets. UniGetUI's **Cargo** source needs it: Cargo installs programs with `cargo install`.

Downloads `rustup-init.exe` for the machine's architecture (x86_64, i686, aarch64) from the versioned archive on static.rust-lang.org (`/rustup/archive/<version>/<target>/rustup-init.exe`), so the hash stays valid; Scoop's Main bucket uses the unversioned `/rustup/dist/` URL, which changes under the same name with every release. Autoupdate reads the version from `release-stable.toml` and the hashes from the `.sha256` file next to each exe.

## How it installs

Rustup manages and updates itself and the toolchains, and its own documentation expects them in `%USERPROFILE%\.cargo` and `%USERPROFILE%\.rustup`. This package therefore does what the official installer does: it runs `rustup-init.exe -y`, which installs the stable toolchain there and adds `%USERPROFILE%\.cargo\bin` to the user `PATH`. If `CARGO_HOME` or `RUSTUP_HOME` are set, rustup-init uses them instead.

If rustup is already there (installed by this package earlier, by hand, or by winget), the package does not reinstall: when that rustup is older than the package, it runs `rustup self update`, otherwise nothing. So the package takes an existing install over without a check or an override, and `scoop update Rustup` updates rustup itself. The toolchains are updated with `rustup update`, as usual.

User scope only: Rust lives in the profile. `scoop uninstall Rustup` leaves everything in place, since toolchains and programs from `cargo install` are there; `rustup self uninstall` removes all of it.

## Build tools

The default host on Windows is `x86_64-pc-windows-msvc` (`aarch64-pc-windows-msvc` on ARM64), which links with Microsoft's `link.exe`. Install [Visual Studio Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/) with the workload *Desktop development with C++* (MSVC build tools and a Windows SDK). Without them, use the GNU toolchain instead: `rustup set default-host x86_64-pc-windows-gnu` and `rustup default stable`.

## Shortcuts

*Scoop Apps* gets a **Rustup** shortcut to `Rustup.cmd`, a micro-launcher written at install time that shows the rustup version and the active toolchain and lists common commands. There are no Scoop shims: the commands come from `%USERPROFILE%\.cargo\bin` on the `PATH`.

## Conflicts

Scoop's Main bucket has [`rustup`](https://github.com/ScoopInstaller/Main/blob/master/bucket/rustup.json); Scoop treats it and `gesu/Rustup` as the same app. Main keeps `.cargo` and `.rustup` in its `persist` folder and sets `CARGO_HOME` and `RUSTUP_HOME` there; after switching from Main, either move those two folders to `%USERPROFILE%` and delete the two variables, or keep the variables: rustup-init and this package follow them.

[All packages](../../README.md#packages)
