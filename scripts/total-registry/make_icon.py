#!/usr/bin/env python3
"""Draws the alternative Total-Registry icon for UniGetUI and renders it to PNG.

Total Registry's own icon (RegExp/Icons/regexp.ico upstream) is a green cube
of 2x2x2 blocks whose front top block is raised and turned, as if flipped
open; its largest frame is only 32x32, too small for a sharp 192x192 icon.
This is an original vector drawing on the same idea, in isometric view: a
solid cube of green blocks with the front top block tipped up on its back
edge and turned a little. New artwork, not traced from the original.

Writes, relative to the bucket root:
  icons/total-registry-alt.svg  the vector icon
  icons/total-registry-alt.png  its 192x192 render, used for UniGetUI

Needs rsvg-convert (librsvg) on the PATH; on Windows, MSYS2's
mingw-w64-x86_64-librsvg.

Usage:
  python3 scripts/total-registry/make_icon.py [--size 192]
"""

import argparse
import math
import shutil
import subprocess
import sys
from pathlib import Path

BUCKET_ROOT = Path(__file__).resolve().parents[2]
SVG_PATH = BUCKET_ROOT / "icons" / "total-registry-alt.svg"
PNG_PATH = BUCKET_ROOT / "icons" / "total-registry-alt.png"

VIEW = 512  # square viewBox side
MARGIN = 34  # free space around the drawing, in viewBox units

# Face colours by the direction a face looks at: up (lit), +y (left on screen,
# half shade) and +x (right on screen, shadow). A turned face mixes them.
SHADES = {
    "up": (0x86, 0xD7, 0x5F),
    "left": (0x45, 0xA8, 0x36),
    "right": (0x2E, 0x80, 0x27),
}
LIFTED_GLOW = 0.18  # how much lighter the tipped block is, 0..1
EDGE = "#1d5c1a"

# The tipped block: grid cell, hinge and angles.
LIFTED = (1, 1, 1)  # front top block: nearest to the viewer
TILT = 32  # degrees it is tipped up about its back bottom edge (x axis)
TURN = 14  # degrees it is then turned about the vertical through its centre
RAISE = 0.12  # and how far it is raised, in blocks

VIEWER = (1, 1, 1)  # direction from the cube to the viewer (isometric)
COS30 = math.cos(math.radians(30))

# The six faces of a unit block, as corner indices into block_corners().
FACES = (
    (1, 3, 7, 5),  # +x
    (0, 4, 6, 2),  # -x
    (2, 6, 7, 3),  # +y
    (0, 1, 5, 4),  # -y
    (4, 5, 7, 6),  # +z
    (0, 2, 3, 1),  # -z
)


def block_corners(x: float, y: float, z: float) -> list:
    """Returns the 8 corners of the block in grid cell (x, y, z); bit 0 = +x, bit 1 = +y, bit 2 = +z."""
    return [(x + (i & 1), y + ((i >> 1) & 1), z + ((i >> 2) & 1)) for i in range(8)]


def rotate(point: tuple, pivot: tuple, axis: str, degrees: float) -> tuple:
    """Rotates a point about a line through pivot parallel to the x or z axis (right-handed)."""
    a = math.radians(degrees)
    c, s = math.cos(a), math.sin(a)
    px, py, pz = (point[i] - pivot[i] for i in range(3))
    if axis == "x":
        py, pz = py * c - pz * s, py * s + pz * c
    else:
        px, py = px * c - py * s, px * s + py * c
    return (px + pivot[0], py + pivot[1], pz + pivot[2])


def tipped(corners: list) -> list:
    """Tips the lifted block up on its back bottom edge, turns it, raises it."""
    x, y, z = LIFTED
    hinge = (x, y, z)  # back (-y) bottom (-z) edge, along x
    centre = (x + 0.5, y + 0.5, z + 0.5)
    # A positive turn about x moves +y towards +z: the front face goes up.
    moved = [rotate(p, hinge, "x", TILT) for p in corners]
    centre = rotate(centre, hinge, "x", TILT)
    moved = [rotate(p, centre, "z", TURN) for p in moved]
    return [(p[0], p[1], p[2] + RAISE) for p in moved]


def project(point: tuple) -> tuple:
    """Maps a grid point to plane coordinates (isometric, z up, one block = 1)."""
    x, y, z = point
    return ((x - y) * COS30, (x + y) * 0.5 - z)


def sub(a: tuple, b: tuple) -> tuple:
    """Returns a - b."""
    return tuple(a[i] - b[i] for i in range(3))


def cross(a: tuple, b: tuple) -> tuple:
    """Returns the cross product a x b."""
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def dot(a: tuple, b: tuple) -> float:
    """Returns the dot product a . b."""
    return sum(a[i] * b[i] for i in range(3))


def mean(points: list) -> tuple:
    """Returns the centre of a list of points."""
    return tuple(sum(p[i] for p in points) / len(points) for i in range(3))


def shade(normal: tuple, glow: float) -> str:
    """Returns the fill of a face from its unit normal: the shades mixed by how much it faces each way."""
    weights = {"up": max(normal[2], 0.0), "left": max(normal[1], 0.0), "right": max(normal[0], 0.0)}
    total = sum(weights.values()) or 1.0
    rgb = [sum(SHADES[k][i] * w for k, w in weights.items()) / total for i in range(3)]
    rgb = [round(c + (255 - c) * glow) for c in rgb]
    return "#" + "".join(f"{c:02x}" for c in rgb)


def visible_faces(corners: list, glow: float) -> list:
    """Returns (depth, corners, fill) for each face of a block that looks towards the viewer."""
    centre = mean(corners)
    faces = []
    for indices in FACES:
        quad = [corners[i] for i in indices]
        face_centre = mean(quad)
        normal = cross(sub(quad[1], quad[0]), sub(quad[3], quad[0]))
        if dot(normal, sub(face_centre, centre)) < 0:  # make it point outwards
            normal = tuple(-n for n in normal)
        length = math.sqrt(dot(normal, normal))
        normal = tuple(n / length for n in normal)
        if dot(normal, VIEWER) <= 1e-9:
            continue
        faces.append((dot(face_centre, VIEWER), quad, shade(normal, glow)))
    return faces


def build_svg() -> str:
    """Returns the whole icon as an SVG document."""
    blocks = []
    for cell in ((x, y, z) for x in (0, 1) for y in (0, 1) for z in (0, 1)):
        corners = block_corners(*cell)
        lifted = cell == LIFTED
        if lifted:
            corners = tipped(corners)
        blocks.append((dot(mean(corners), VIEWER), corners, LIFTED_GLOW if lifted else 0.0))
    # Painter's order: whole blocks from the back, then each block's faces from the back.
    blocks.sort(key=lambda b: b[0])

    # Fit the drawing into the view, centred, keeping the aspect ratio.
    flat = [project(p) for _, corners, _ in blocks for p in corners]
    min_x, max_x = min(p[0] for p in flat), max(p[0] for p in flat)
    min_y, max_y = min(p[1] for p in flat), max(p[1] for p in flat)
    scale = (VIEW - 2 * MARGIN) / max(max_x - min_x, max_y - min_y)
    off_x = VIEW / 2 - (min_x + max_x) / 2 * scale
    off_y = VIEW / 2 - (min_y + max_y) / 2 * scale

    parts = []
    for _, corners, glow in blocks:
        for _, quad, fill in sorted(visible_faces(corners, glow), key=lambda f: f[0]):
            points = " ".join(
                f"{px * scale + off_x:.1f},{py * scale + off_y:.1f}" for px, py in (project(p) for p in quad)
            )
            parts.append(
                f'  <polygon points="{points}" fill="{fill}" stroke="{EDGE}" '
                'stroke-width="3" stroke-linejoin="round"/>\n'
            )
    return (
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {VIEW} {VIEW}">\n'
        "  <!-- Total-Registry icon for the gesu Scoop bucket: original drawing,\n"
        "       written by scripts/total-registry/make_icon.py. -->\n"
        + "".join(parts)
        + "</svg>\n"
    )


def render_png(svg_path: Path, png_path: Path, size: int) -> None:
    """Renders the SVG to a square PNG with rsvg-convert."""
    renderer = shutil.which("rsvg-convert")
    if not renderer:
        sys.exit("rsvg-convert not found: install librsvg to render the PNG.")
    subprocess.run(
        [renderer, "-w", str(size), "-h", str(size), str(svg_path), "-o", str(png_path)],
        check=True,
    )


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--size", type=int, default=192, help="PNG side in pixels")
    args = parser.parse_args()

    SVG_PATH.write_text(build_svg(), encoding="utf-8", newline="\n")
    render_png(SVG_PATH, PNG_PATH, args.size)
    print(f"Wrote {SVG_PATH.relative_to(BUCKET_ROOT)} and {PNG_PATH.relative_to(BUCKET_ROOT)}")


if __name__ == "__main__":
    main()
