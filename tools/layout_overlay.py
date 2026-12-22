"""Draw the chip boxes of docs/layout.html over the rectified board photos.

Usage: python tools/layout_overlay.py
Writes docs/layout_main.jpg and docs/layout_io.jpg (viewable on GitHub,
where layout.html itself is not rendered).
"""
import os
import re
from PIL import Image, ImageDraw, ImageFont

DOCS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "docs")
html = open(os.path.join(DOCS, "layout.html"), encoding="utf-8").read()
ROW = re.compile(r'\[\s*"([^"]*)",\s*"[^"]*",\s*"(\w+)",\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+)')
COL = {"cpu": (230, 70, 55), "mem": (60, 140, 230), "rom": (180, 90, 220), "buf": (240, 160, 20),
       "logic": (250, 250, 250), "io": (30, 210, 170), "misc": (170, 180, 180),
       "conn": (232, 224, 200), "empty": (255, 255, 255)}


def rows(name):
    m = re.search(r"const %s = \[(.*?)\n\];" % name, html, re.S)
    return [(r, t, *map(int, v)) for r, t, *v in ROW.findall(m.group(1))]


def font(size):
    for f in ("malgunbd.ttf", "consola.ttf"):
        try:
            return ImageFont.truetype(f, size)
        except OSError:
            pass
    return ImageFont.load_default()


def render(photo, chips, extras, out):
    im = Image.open(os.path.join(DOCS, photo)).convert("RGB")
    d = ImageDraw.Draw(im)
    big, small = font(20), font(13)
    for items, f, wd in ((extras, small, 2), (chips, big, 3)):
        for ref, t, x, y, w, h in items:
            c = COL[t]
            d.rectangle([x, y, x + w, y + h], outline=c, width=wd)
            if ref:
                tw, th = d.textbbox((0, 0), ref, font=f)[2:]
                tx, ty = x + w / 2 - tw / 2, y + h / 2 - th / 2
                d.rectangle([tx - 3, ty - 1, tx + tw + 3, ty + th + 3], fill=(0, 0, 0))
                d.text((tx, ty), ref, fill=c, font=f)
    im.save(os.path.join(DOCS, out), quality=85)
    print("saved", out)


drv = [(f"Q{i + 1}", "io", 535, y, 92, 50) for i, y in enumerate([80, 158, 255, 348, 433, 520, 610, 695])]
render("board_main.jpg", rows("MAIN"), rows("MAIN_EXTRA"), "layout_main.jpg")
render("board_io.jpg", rows("IO") + drv, rows("IO_EXTRA"), "layout_io.jpg")
