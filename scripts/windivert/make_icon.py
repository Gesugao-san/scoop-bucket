#!/usr/bin/env python3
"""Draw the WinDivert alternative icon for UniGetUI (Unlicense).

Requires CairoSVG and Pillow. Run from any directory:
  python scripts/windivert/make_icon.py [--size 192]
"""

import argparse
import io
from pathlib import Path

import cairosvg
from PIL import Image

BUCKET_ROOT = Path(__file__).resolve().parents[2]
SVG_PATH = BUCKET_ROOT / "icons" / "windivert-alt.svg"
PNG_PATH = BUCKET_ROOT / "icons" / "windivert-alt.png"


def build_svg() -> str:
  """Return the original vector drawing, without third-party marks."""
  return '''<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
<path d="M 46 354 H 458" fill="none" stroke="#e1e9f2" stroke-width="24" stroke-linecap="round"/>
<path d="M 46 354 H 458" fill="none" stroke="#64748b" stroke-width="14" stroke-linecap="round"/>
<path d="M 108 354 V 254 Q 108 190 172 190 H 340 Q 404 190 404 254 V 354" fill="none" stroke="#087cf0" stroke-width="24" stroke-linecap="round"/>
<circle cx="256" cy="190" r="100" fill="#8ac9fc"/>
<circle cx="256" cy="190" r="89" fill="#123b69"/>
<circle cx="256" cy="190" r="78" fill="#1d65ac"/>
<path d="M 212 151 H 300 L 269 195 V 230 L 243 218 V 195 Z" fill="#f1f8ff" stroke="#f1f8ff" stroke-width="8" stroke-linejoin="round"/>
<path d="M 456 326 L 490 354 L 456 382 Z" fill="#64748b" stroke="#e1e9f2" stroke-width="7" stroke-linejoin="round"/>
<rect x="25" y="333" width="42" height="42" rx="12" fill="#e4edf6" stroke="#475e75" stroke-width="8"/>
<g fill="#087cf0" stroke="#f1f8ff" stroke-width="6"><circle cx="108" cy="354" r="14"/><circle cx="404" cy="354" r="14"/></g>
</svg>
'''


def main() -> None:
  parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
  parser.add_argument("--size", type=int, default=192, help="PNG side in pixels")
  args = parser.parse_args()
  if args.size <= 0:
    parser.error("--size must be positive")

  svg = build_svg()
  SVG_PATH.write_text(svg, encoding="utf-8", newline="\n")
  data = cairosvg.svg2png(bytestring=svg.encode("utf-8"), output_width=args.size, output_height=args.size)
  with Image.open(io.BytesIO(data)) as image:
    image.convert("RGBA").quantize(colors=256, method=Image.Quantize.FASTOCTREE).save(PNG_PATH, optimize=True)
  print(f"Wrote {SVG_PATH.relative_to(BUCKET_ROOT)} and {PNG_PATH.relative_to(BUCKET_ROOT)}")


if __name__ == "__main__":
  main()
