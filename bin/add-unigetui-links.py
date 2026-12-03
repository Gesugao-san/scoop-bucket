#!/usr/bin/env python3
"""
Adds a UniGetUI row to the table at the top of every package page.

UniGetUI opens unigetui://package?manager=scoop&source=gesu&id=<Package> links:
the package's details, from where the user installs it. Every package page in
docs/packages/ gets that link as a `UniGetUI` row right after its `Install` row
(or at the end of the table when there is none), with the id taken from the
page's `Manifest` row. A page that already has the row is left alone, so the
script can run again after new pages are added.

The link is shown as code, not as a Markdown link: GitHub drops links with
schemes other than http(s) and mailto, so a clickable one would not survive.

Only the Python standard library is used.

Usage:
  python bin/add-unigetui-links.py           # update the pages
  python bin/add-unigetui-links.py --check   # exit 1 when a page lacks the row
"""
import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAGES = ROOT / "docs" / "packages"
BUCKET = "gesu"
MANIFEST_ROW = re.compile(r"^\| Manifest \| \[`bucket/([^`]+)\.json`\]")
LABEL = "UniGetUI"


def link_row(package: str, newline: str) -> str:
    """The table row with the UniGetUI link of `package`, ending in `newline`."""
    return f"| {LABEL} | `unigetui://package?manager=scoop&source={BUCKET}&id={package}` |{newline}"


def table_end(lines: list[str], start: int) -> int:
    """Index of the first line after the table row at `start`."""
    end = start
    while end < len(lines) and lines[end].startswith("|"):
        end += 1
    return end


def insert_position(lines: list[str], manifest_at: int) -> int:
    """Where the row goes: after the `Install` row, else at the end of the table."""
    end = table_end(lines, manifest_at)
    for index in range(manifest_at, end):
        if lines[index].startswith("| Install |"):
            return index + 1
    return end


def with_links(lines: list[str]) -> list[str]:
    """Returns `lines` with a UniGetUI row in every table that names a manifest."""
    result = list(lines)
    # Walk bottom-up, so that inserting a row does not shift the tables still to do.
    for index in reversed(range(len(result))):
        match = MANIFEST_ROW.match(result[index])
        if not match:
            continue
        end = table_end(result, index)
        if any(row.startswith(f"| {LABEL} |") for row in result[index:end]):
            continue
        # Keep the page's own line endings: the bucket's pages use CRLF.
        newline = "\r\n" if result[index].endswith("\r\n") else "\n"
        result.insert(insert_position(result, index), link_row(match.group(1), newline))
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0].strip())
    parser.add_argument("--check", action="store_true", help="only report pages without the row")
    args = parser.parse_args()

    stale = []
    for page in sorted(PAGES.glob("*.md")):
        # Split on LF only: splitlines() would also break on a stray CR inside a line.
        lines = page.read_text(encoding="utf-8", newline="").split("\n")
        lines = [line + "\n" for line in lines[:-1]] + ([lines[-1]] if lines[-1] else [])
        updated = with_links(lines)
        if updated == lines:
            continue
        stale.append(page.relative_to(ROOT).as_posix())
        if not args.check:
            page.write_text("".join(updated), encoding="utf-8", newline="")

    for path in stale:
        print(("missing " if args.check else "updated ") + path)
    if args.check and stale:
        sys.exit(1)


if __name__ == "__main__":
    main()

