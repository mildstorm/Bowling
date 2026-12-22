"""Render the ROM-A character generator (8x16 glyphs, 16 bytes each, MSB = left pixel).

Usage: python tools/font.py rom/romA_2764.bin docs/font_table.png [count] [raw]

Default: as on the monitor - rows 0-9 only (CRTC R9 = 9), dots as stored,
4:3 picture shape, colours from a photo of the real monitor (tools/crt.py).
"raw": every dot of all 16 rows exactly as stored, as square dots in the same
colours; rows 10-15 (never shown on screen) are dimmed below a divider line.
"""
import os
import sys
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from crt import BG, FG, LABEL, PAGE, cell_size, crt, text_mask  # noqa: E402

rom = open(sys.argv[1], "rb").read()
out = sys.argv[2]
count = int(sys.argv[3], 0) if len(sys.argv) > 3 else 512
S = 4                  # raw: pixel scale (square dots)
SX = 3                 # monitor view: pixels per dot across; line height = 2.3x
RAW = len(sys.argv) > 4 and sys.argv[4] == "raw"
CW, CH = 8, (16 if RAW else 10)   # glyph size drawn
COLS = 16
DX, DY = (S, S) if RAW else cell_size(SX)
DY = round(DY)
CELL_W, CELL_H = CW * DX + 14, CH * DY + 14
LEFT, TOP = 60, 30
rows = (count + COLS - 1) // COLS
DIM = tuple((f + 2 * b) // 3 for f, b in zip(FG, BG))   # rows 10-15 in raw view

img = Image.new("RGB", (LEFT + COLS * CELL_W + 10, TOP + rows * CELL_H + 10), PAGE)
dr = ImageDraw.Draw(img)
try:
    fnt = ImageFont.truetype("consola.ttf", 16)
except OSError:
    fnt = ImageFont.load_default()

for c in range(COLS):
    dr.text((LEFT + c * CELL_W + CW * DX // 2 - 6, 6), f"_{c:X}", fill=LABEL, font=fnt)
for r in range(rows):
    dr.text((6, TOP + r * CELL_H + CH * DY // 2 - 8), f"{r * COLS:03X}", fill=LABEL, font=fnt)

for code in range(count):
    ox = LEFT + (code % COLS) * CELL_W
    oy = TOP + (code // COLS) * CELL_H
    if not RAW:
        m = Image.new("L", (CW + 2, CH + 2), 0)       # 1-dot margin for the glow
        m.paste(text_mask([bytes([code])]), (1, 1))
        img.paste(crt(m, SX), (ox - DX, oy - DY))
        continue
    dr.rectangle([ox - 2, oy - 2, ox + CW * S + 1, oy + CH * S + 1], fill=BG)
    dr.line([(ox - 2, oy + 10 * S), (ox + CW * S + 1, oy + 10 * S)], fill=(70, 80, 76))
    for y in range(CH):
        b = rom[code * 16 + y]
        for x in range(CW):
            if b & (0x80 >> x):
                dr.rectangle([ox + x * S, oy + y * S, ox + x * S + S - 2, oy + y * S + S - 2],
                             fill=FG if y < 10 else DIM)
img.save(out)
print("saved", out, img.size)
