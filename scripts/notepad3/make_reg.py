#!/usr/bin/env python3
"""Writes the registry templates of the Notepad3 manifest.

Notepad3's zip has no installer, so nothing registers it with Windows. Like
SumatraPDF and NBT Studio in this bucket, the manifest ships .reg templates that
the user imports by hand; post_install replaces {{notepad3_dir}} with the app's
'current' folder (and HKEY_CURRENT_USER with HKEY_LOCAL_MACHINE for a global
install). This script writes four of them:

  - install-associations.reg / uninstall-associations.reg: "Notepad3 (Scoop)"
    in Settings > Apps > Default apps (RegisteredApplications + Capabilities)
    and in "Open with" (OpenWithProgids), for the file types that upstream's
    installer registers. No default changes by itself.
  - install-context-menu.reg / uninstall-context-menu.reg: "Edit with Notepad3"
    in Explorer's context menu for every file (on Windows 11 under
    "Show more options").

Replacing Windows Notepad is not a .reg file: it needs elevation and has to
undo Windows 11's own Image File Execution Options filter, so it is done by
Set-NotepadReplacement.ps1 in this folder.

EXTENSIONS is the FileExtensions list of upstream's Inno Setup installer as
winget records it (manifests/r/Rizonesoft/Notepad3/7.26.602.1 in
microsoft/winget-pkgs), kept as is, so the Scoop copy offers itself for the
same types. Names end in .Scoop, so nothing clashes with a Notepad3 installed
with upstream's installer.

Usage:
  python3 scripts/notepad3/make_reg.py
"""

from pathlib import Path

HERE = Path(__file__).resolve().parent

PROG_ID = "Notepad3.Scoop"
APP_KEY = r"HKEY_CURRENT_USER\Software\Notepad3.Scoop"
CLASSES = r"HKEY_CURRENT_USER\Software\Classes"
EXE = r"{{notepad3_dir}}\\Notepad3.exe"

EXTENSIONS = """
    a51 ahk ahkl aidl am arcconfig arclint as asc asm asp aspx au3 avs avsi awk axl babelrc
    bas bash bat boo bsh c cakefile cc cfg cfm cgi cls clw cmake cmd cnf cobra coffee conf
    cpp cs csh css csv csx ctest ctl cxx d dart dd dfm di diff diz dlg dob doc dpk dpr dsm
    dsp dsr dsw dtd editorconfig empy eslintrc f f03 f08 f15 f2k f90 f95 fbp ffs_gui for fpd
    fpp frm ftn gemspec gmk go gs h har hf hh hpp hsql hss hta htaccess htc htd htm html htt
    hxx ia idl iface in inc inf ini inl ipynb isl islu iss itcl jad java jd jl js jscop jse
    jshintrc jsm json jsonc jsonld jsp kix kt ktm kts lang latex less lfm log lpr lua luadoc
    luax m m4 mak make manifest markdown matlab md mdown mht midl mjs mk mkd mkdn mm msc
    msvc mysql nfo nim nimrod ninja nse nsh nsi nzb odl oem pag pas patch pch php php3 phtml
    pkb pl plist plx pm po pod podspec pp prefs prettierrc pri pro prop properties ps1 psc1
    psd1 psm1 pxd pxi py pyw pyx qs r rake rakefile rb rbw rc rc2 rct rda rdata rdf rds reg
    resx rh rjs rs rss ruby rust s sass sce sci scp scriptlet scss sed sh shtml sif sql stp
    sty stylelintrc svg sx tcl tcsh te tex texi texinfo text theme tm tmp toml tpl txi txt
    url vala vb vbs vcproj vhd vhdl wlua wtx wxcp xaml xhtml xml xpm xrc xsd xsl xslt xul
    yaml yml zsh
""".split()

HEADER = "Windows Registry Editor Version 5.00\r\n\r\n"


def write(name: str, lines: list[str]) -> None:
    """Writes a .reg file with CRLF line endings, as reg.exe and the bucket's .gitattributes expect."""
    text = HEADER + "\r\n".join(lines).rstrip("\r\n") + "\r\n"
    (HERE / name).write_bytes(text.encode("utf-8"))


def associations() -> None:
    """Writes install-associations.reg and uninstall-associations.reg."""
    install = [
        "; Register Notepad3 from Scoop as an editor that Windows can offer in Settings > Apps > Default apps",
        "; and in \"Open with\", for the file types upstream's installer registers (see make_reg.py, which",
        "; writes this file). Names end in .Scoop, so they do not clash with a Notepad3 installed with",
        "; upstream's installer. This changes no defaults by itself: the user picks \"Notepad3 (Scoop)\".",
        "",
        "",
        "; Application entry and its capabilities",
        "",
        f"[{APP_KEY}\\Capabilities]",
        '"ApplicationName"="Notepad3 (Scoop)"',
        '"ApplicationDescription"="Notepad-like text editor with syntax highlighting, installed with Scoop"',
        f'"ApplicationIcon"="{EXE},0"',
        "",
        f"[{APP_KEY}\\Capabilities\\FileAssociations]",
    ]
    install += [f'".{e}"="{PROG_ID}"' for e in EXTENSIONS]
    install += [
        "",
        r"[HKEY_CURRENT_USER\Software\RegisteredApplications]",
        f'"{PROG_ID}"="Software\\\\{PROG_ID}\\\\Capabilities"',
        "",
        "",
        "; One ProgID for every type. It has no type name of its own, so Explorer keeps showing",
        "; \"PY File\", \"JSON File\" and so on when Notepad3 opens them by default.",
        "",
        f"[{CLASSES}\\{PROG_ID}]",
        '"FriendlyAppName"="Notepad3 (Scoop)"',
        "",
        f"[{CLASSES}\\{PROG_ID}\\DefaultIcon]",
        f'@="{EXE},0"',
        "",
        f"[{CLASSES}\\{PROG_ID}\\shell\\open\\command]",
        f'@="\\"{EXE}\\" \\"%1\\""',
        "",
        "",
        "; \"Open with\" entries",
        "",
    ]
    for e in EXTENSIONS:
        install += [f"[{CLASSES}\\.{e}\\OpenWithProgids]", f'"{PROG_ID}"=hex(0):', ""]
    write("install-associations.reg", install)

    uninstall = [
        "; Remove what install-associations.reg added. For a file type that Notepad3 (Scoop) opened by default,",
        "; Windows asks which app to use the next time such a file is opened.",
        "",
        f"[-{APP_KEY}]",
        "",
        r"[HKEY_CURRENT_USER\Software\RegisteredApplications]",
        f'"{PROG_ID}"=-',
        "",
        f"[-{CLASSES}\\{PROG_ID}]",
        "",
    ]
    for e in EXTENSIONS:
        uninstall += [f"[{CLASSES}\\.{e}\\OpenWithProgids]", f'"{PROG_ID}"=-', ""]
    write("uninstall-associations.reg", uninstall)


def context_menu() -> None:
    """Writes install-context-menu.reg and uninstall-context-menu.reg."""
    key = f"{CLASSES}\\*\\shell\\{PROG_ID}"
    write("install-context-menu.reg", [
        "; \"Edit with Notepad3\" in Explorer's context menu for every file (on Windows 11 under",
        "; \"Show more options\"). Written by make_reg.py.",
        "",
        f"[{key}]",
        '@="Edit with Notepad3"',
        f'"Icon"="{EXE},0"',
        "",
        f"[{key}\\command]",
        f'@="\\"{EXE}\\" \\"%1\\""',
    ])
    write("uninstall-context-menu.reg", [
        "; Remove what install-context-menu.reg added.",
        "",
        f"[-{key}]",
    ])


if __name__ == "__main__":
    associations()
    context_menu()
