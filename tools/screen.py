"""Render text as the board's screen would show it on a green CRT, using the ROM-A font.

Usage:
  python tools/screen.py title   docs/screen_title.png    # main screen + menu
  python tools/screen.py strings docs/screen_strings.png  # every string after CALL 03ED

From the MC6845 setup table at 011C: R9 = 9 -> 10 scan lines per text row, so
glyph rows 0-9 are shown (rows 10-15 never are), with no gap between text rows
(2x2 "big" glyphs join up). Dots are drawn exactly as stored in the ROM; the
CRT look (4:3 picture shape, horizontal smear, scan lines, glow) is in tools/crt.py.
"""
import os
import sys
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from crt import ROWS, BG, cell_size, render_lines  # noqa: E402

PROG = open("rom/romB_27128.bin", "rb").read()
SX = 2               # screen pixels per font dot across (line height = 2.3x)


def string_at(addr):
    return PROG[addr:PROG.index(0, addr)]


def all_strings():
    out, i = [], 0
    while i < len(PROG) - 3:
        if PROG[i:i + 3] == b"\xCD\xED\x03":      # CALL PRINT_INLINE
            a = i + 3
            s = string_at(a)
            out.append((a, s))
            i = a + len(s)
        i += 1
    return out


def title(path):
    addrs = [0x01BD, 0x0202, None, 0x025C, 0x02B9, 0x0316, 0x036C, 0x039B, None,
             0x0710, 0x075C, None, 0x07A9, 0x07C7]
    lines = [string_at(a)[:80] if a else None for a in addrs]
    scr = render_lines(lines, 80, SX)
    img = Image.new("RGB", (scr.width + 40, scr.height + 40), BG)
    img.paste(scr, (20, 20))
    img.save(path)
    print("saved", path, img.size)


def strings(path):
    items = all_strings()
    scr = render_lines([s[:80] for _, s in items], 80, SX)
    lab = ImageFont.truetype("consola.ttf", 16)
    h = ROWS * cell_size(SX)[1]
    img = Image.new("RGB", (60 + scr.width + 10, scr.height + 20), BG)
    img.paste(scr, (60, 10))
    dr = ImageDraw.Draw(img)
    for k, (a, _) in enumerate(items):
        dr.text((4, 10 + k * h + h // 2 - 8), f"{a:04X}", fill=(255, 200, 0), font=lab)
    img.save(path)
    print("saved", path, img.size, len(items), "strings")


if __name__ == "__main__":
    {"title": title, "strings": strings}[sys.argv[1]](sys.argv[2])
