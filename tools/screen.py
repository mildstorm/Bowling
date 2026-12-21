"""Render sample screens of the billiards system using the ROM-A font.

Usage: python tools/screen.py docs/screen_title.png
Big text uses two strings (upper row + lower row of 2x2 glyph pieces).
"""
import sys
from PIL import Image, ImageDraw

FONT = open("rom/romA_2764.bin", "rb").read()
PROG = open("rom/romB_27128.bin", "rb").read()
S, GH = 3, 8          # pixel scale, glyph rows used


def s(addr):
    return PROG[addr:PROG.index(0, addr)]


# screen lines: (string addr, ...) ; None = blank line
LINES = [
    0x01BD, 0x0202,            # 세미오토콤 당구장시스템 (big) + clock / phone
    None,
    0x025C, 0x02B9, 0x0316, 0x036C, 0x039B,   # table list header (two tables per row)
    None,
    0x0710, 0x075C,            # 메뉴 : 1 각대합계 2 총합계 3 메모 4 요금조정 5 시간조정 (big)
    0x07A9, 0x07C7,            # 메뉴 선택 ? (big)
]
COLS = 80
img = Image.new("RGB", (COLS * 8 * S + 40, len(LINES) * GH * S + 40), (5, 12, 5))
dr = ImageDraw.Draw(img)
for row, a in enumerate(LINES):
    if a is None:
        continue
    for col, ch in enumerate(s(a)[:COLS]):
        ox, oy = 20 + col * 8 * S, 20 + row * GH * S
        for y in range(GH):
            b = FONT[ch * 16 + y]
            for x in range(8):
                if b & (0x80 >> x):
                    dr.rectangle([ox + x * S, oy + y * S, ox + x * S + S - 1, oy + y * S + S - 1],
                                 fill=(120, 255, 140))
img.save(sys.argv[1])
print("saved", sys.argv[1], img.size)
