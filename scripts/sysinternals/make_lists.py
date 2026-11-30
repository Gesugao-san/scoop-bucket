#!/usr/bin/env python3
"""Builds the tool lists of the Sysinternals manifest from a report of the suite's files.

The Sysinternals Suite has no version of its own and no list of its tools that
a bot could read, so Excavator only refreshes the URLs' hashes. When Microsoft
adds, renames or drops a tool, the lists in the manifest have to follow. This
script rebuilds them from a report written by Get-SysinternalsInfo.ps1 (in this
folder, run on Windows), which says for every file of both zips which CPU it is
built for and whether it is a GUI or a console program:

  - bucket/Sysinternals.json: architecture.64bit/arm64 .bin and .shortcuts;
  - scripts/sysinternals/Sysinternals-x64.cmd and Sysinternals-arm64.cmd: the
    micro-launchers that list the console tools, copied into the app folder
    by the manifest's post_install.

Rules:
  - 64bit takes each tool's x64 build, or its x86 build if there is no x64 one;
    arm64 takes only ARM64 builds (the ARM64 zip has nothing else).
  - Each tool is on the PATH under its plain name (procexp), and under the file's
    own name too when that differs (procexp64), so scripts that call either work.
    Shim names are case-insensitive, so AccessEnum.exe gives the command accessenum.
    Names in CONFLICTS stay off the PATH under their plain name.
  - GUI tools get a shortcut in Scoop Apps\\Sysinternals with /accepteula, except
    those in NO_EULA_ARG; those in NO_SHORTCUT get none. A GUI tool missing from
    LABELS stops the script, so a new tool is never added without a name.

Usage:
  python3 scripts/sysinternals/make_lists.py [scripts/sysinternals/sysinternals-info.txt]
"""

import json
import re
import sys
from pathlib import Path

BUCKET_ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
MANIFEST = BUCKET_ROOT / "bucket" / "Sysinternals.json"
DEFAULT_REPORT = HERE / "sysinternals-info.txt"

# Report sections -> the manifest architecture they feed.
ZIPS = {"SysinternalsSuite.zip": "64bit", "SysinternalsSuite-ARM64.zip": "arm64"}
# CPU of a build -> the architectures that may use it, best first.
USABLE = {"64bit": ("x64", "x86"), "arm64": ("ARM64",)}
LAUNCHERS = {"64bit": ("Sysinternals-x64.cmd", "x64"), "arm64": ("Sysinternals-arm64.cmd", "ARM64")}

# Plain names that other programs use too (GNU coreutils, binutils, whois clients).
CONFLICTS = {"du", "strings", "sync", "whois"}

# Shortcut names of the GUI tools, by tool key (the file name without 64/64a/-x86).
LABELS = {
    "accessenum": "AccessEnum",
    "adexplorer": "AD Explorer",
    "adinsight": "AD Insight",
    "autologon": "Autologon",
    "autoruns": "Autoruns",
    "bginfo": "BGInfo",
    "cacheset": "CacheSet",
    "coreinfoex": "CoreinfoEx",
    "cpustres": "CPU Stress",
    "dbgview": "DebugView",
    "desktops": "Desktops",
    "disk2vhd": "Disk2vhd",
    "diskmon": "DiskMon",
    "diskview": "DiskView",
    "loadord": "LoadOrder",
    "notmyfault": "NotMyFault",
    "portmon": "Portmon",
    "procexp": "Process Explorer",
    "procmon": "Process Monitor",
    "rammap": "RAMMap",
    "rdcman": "Remote Desktop Connection Manager",
    "shareenum": "ShareEnum",
    "shellrunas": "ShellRunas",
    "tcpview": "TCPView",
    "vmmap": "VMMap",
    "winobj": "WinObj",
    "zoomit": "ZoomIt",
}
# GUI tools whose shortcut gets no /accepteula: they do not take it (Autoruns, as
# in Scoop's Extras), have no Sysinternals license prompt (RDCMan) or are not
# known to take it (CPU Stress).
NO_EULA_ARG = {"autoruns", "rdcman", "cpustres"}
# GUI tools without a shortcut: ShellRunas does nothing without arguments.
NO_SHORTCUT = {"shellrunas"}

# Clearer lines for the console list where upstream's file description says little.
DESCRIPTIONS = {
    "adrestore": "Lists and restores deleted Active Directory objects",
    "contig": "Defragments single files",
    "hex2dec": "Converts hex to decimal and vice versa",
    "ldmdump": "Dumps the Logical Disk Manager database",
    "listdlls": "Lists the DLLs loaded into processes",
    "livekd": "Runs a kernel debugger on the live system",
    "psloglist": "Local and remote event log viewer",
    "tcpvcon": "TCPView on the console: lists TCP and UDP endpoints",
}

SHORTCUT_FOLDER = "Sysinternals"
LAUNCHER_LABEL = "Sysinternals console tools"


def tool_key(file_name: str) -> str:
    """Returns the tool a file belongs to: its name without .exe, -x86, 64a or 64, in lower case."""
    stem = Path(file_name).stem.lower()
    return re.sub(r"(-x86|64a|64)$", "", stem)


def read_report(path: Path) -> dict:
    """Reads the executables of each zip: {architecture: {key: {cpu: (file, type, description)}}}."""
    tools = {arch: {} for arch in ZIPS.values()}
    arch = None
    for line in path.read_text(encoding="utf-8-sig").splitlines():
        if line.startswith("## "):
            arch = ZIPS.get(line[3:].strip())
            continue
        cells = [c.strip() for c in line.split("|")]
        if arch is None or len(cells) != 7 or not cells[0].lower().endswith(".exe"):
            continue
        file_name, _, cpu, kind, _, description, _ = cells
        tools[arch].setdefault(tool_key(file_name), {})[cpu] = (file_name, kind, description)
    return tools


def pick(builds: dict, arch: str):
    """Returns the build an architecture uses, or None if the zip has none it can run."""
    for cpu in USABLE[arch]:
        if cpu in builds:
            return builds[cpu]
    return None


def build_lists(tools: dict, arch: str) -> tuple:
    """Returns (bin, shortcuts, console tools) for one architecture."""
    bins, shortcuts, console = [], [], []
    for key in sorted(tools):
        chosen = pick(tools[key], arch)
        if chosen is None:
            continue
        file_name, kind, description = chosen
        own_name = Path(file_name).stem.lower()
        names = [own_name] if key in CONFLICTS else [key] + ([own_name] if own_name != key else [])
        # A name that is the file's own goes in as the bare file name, as Scoop names its shim after it.
        bins += [file_name if name == own_name else [file_name, name] for name in names]

        if kind == "console":
            console.append((names[0], DESCRIPTIONS.get(key, description).rstrip(".")))
            continue
        if key not in LABELS:
            sys.exit(f"{file_name}: GUI tool '{key}' has no shortcut name in LABELS; add one.")
        if key in NO_SHORTCUT:
            continue
        shortcut = [file_name, f"{SHORTCUT_FOLDER}/{LABELS[key]}"]
        if key not in NO_EULA_ARG:
            shortcut.append("/accepteula")
        shortcuts.append(shortcut)

    shortcuts.append(["Sysinternals.cmd", f"{SHORTCUT_FOLDER}/{LAUNCHER_LABEL}"])
    return bins, shortcuts, console


def cmd_echo(text: str) -> str:
    """Escapes text for ECHO in a batch file."""
    return re.sub(r"([&|<>^])", r"^\1", text).replace("%", "%%")


def write_launcher(arch: str, console: list) -> Path:
    """Writes the micro-launcher that lists the console tools of one architecture."""
    file_name, cpu = LAUNCHERS[arch]
    width = max(len(name) for name, _ in console) + 2
    lines = [
        "@ECHO OFF",
        f":: Sysinternals Suite ({cpu}): lists the console tools that gesu/Sysinternals puts on the PATH.",
        ":: Written by scripts/sysinternals/make_lists.py; post_install copies it into the app folder",
        ":: as Sysinternals.cmd, which the 'Sysinternals console tools' shortcut opens.",
        f"ECHO Sysinternals Suite ({cpu}): console tools on the PATH",
        "ECHO.",
    ]
    lines += [f"ECHO   {cmd_echo(name.ljust(width))}{cmd_echo(description)}" for name, description in console]
    lines += [
        "ECHO.",
        "ECHO Run them in any console; most show their options with -? or without arguments.",
        "ECHO On its first run each tool asks to accept its license: add -accepteula to accept it up front.",
        "ECHO du, strings, sync and whois carry their file names, so that they leave other programs alone.",
        "ECHO GUI tools are in Scoop Apps\\Sysinternals and on the PATH too (procexp, procmon, autoruns...).",
        "ECHO Help: https://learn.microsoft.com/sysinternals/",
        "ECHO.",
        "PAUSE",
    ]
    path = HERE / file_name
    path.write_text("\r\n".join(lines) + "\r\n", encoding="ascii", newline="")
    return path


def write_manifest(lists: dict) -> None:
    """Puts the bin and shortcuts lists into the manifest, in Scoop's JSON format."""
    manifest = json.loads(MANIFEST.read_text(encoding="utf-8"))
    for arch, (bins, shortcuts, _) in lists.items():
        manifest["architecture"][arch]["bin"] = bins
        manifest["architecture"][arch]["shortcuts"] = shortcuts
    text = json.dumps(manifest, indent=4, ensure_ascii=False) + "\n"
    MANIFEST.write_text(text.replace("\n", "\r\n"), encoding="utf-8", newline="")


def main() -> None:
    report = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_REPORT
    tools = read_report(report)
    lists = {arch: build_lists(tools[arch], arch) for arch in ZIPS.values()}
    write_manifest(lists)
    for arch, (bins, shortcuts, console) in lists.items():
        launcher = write_launcher(arch, console)
        print(f"{arch}: {len(bins)} commands, {len(shortcuts)} shortcuts, {len(console)} console, {launcher.name}")


if __name__ == "__main__":
    main()
