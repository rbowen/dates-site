#!/usr/bin/env -S uv run --script
# /// script
# dependencies = ["pillow"]
# ///
"""Build static/favicon.ico (16, 32, 48 px) and static/apple-touch-icon.png
(180 px) from a PNG rendering of static/calendar.svg.

Usage, from the repo root:

    tools/make-favicon.py RENDERED.png

where RENDERED.png is calendar.svg drawn at 512x512 on a transparent
background (any SVG renderer will do; a browser screenshot works).
"""
import sys
from PIL import Image

src = Image.open(sys.argv[1]).convert("RGBA")
bbox = src.getbbox()
if bbox:
    src = src.crop(bbox)
side = max(src.size)
square = Image.new("RGBA", (side, side), (0, 0, 0, 0))
square.paste(src, ((side - src.width) // 2, (side - src.height) // 2))

square.save("static/favicon.ico", sizes=[(16, 16), (32, 32), (48, 48)])
touch = Image.new("RGBA", (180, 180), (255, 253, 247, 255))
icon = square.resize((148, 148), Image.LANCZOS)
touch.paste(icon, (16, 16), icon)
touch.convert("RGB").save("static/apple-touch-icon.png")
print("wrote static/favicon.ico and static/apple-touch-icon.png")
