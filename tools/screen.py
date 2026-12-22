"""Render text the way the board's video circuit shows it, using the ROM-A font.

Usage:
  python tools/screen.py title   docs/screen_title.png    # main screen + menu
  python tools/screen.py strings docs/screen_strings.png  # every string after CALL 03ED

How the hardware draws a character (from the MC6845 setup table at 011C):
  - R9 = 9 -> 10 scan lines per text row, so glyph rows 0-9 are shown
    (rows 10-15 of each 16-byte glyph are never displayed).
  - No gap between text rows: 2x2 "big" glyphs join up across two rows.
  - The font is drawn with spaced dots (#.#.#), which the video circuit
    stretches by one pixel to the right (dot stretching). Without that the
    letters look dotted and thin.
"""
import sys
from PIL import Image, ImageDraw, ImageFont

FONT = open("rom/romA_2764.bin", "rb").read()
PROG = open("rom/romB_27128.bin", "rb").read()
ROWS = 10            # scan lines per character row (CRTC R9 + 1)
S = 3                # pixel scale
FG, BG = (120, 255, 140), (5, 12, 5)


def glyph_row(code, y):
    b = FONT[code * 16 + y]
    return b | (b >> 1)          # dot stretching


def draw_text(dr, ox, oy, text):
    for col, ch in enumerate(text):
        for y in range(ROWS):
            b = glyph_row(ch, y)
            for x in range(8):
                if b & (0x80 >> x):
                    px, py = ox + (col * 8 + x) * S, oy + y * S
                    dr.rectangle([px, py, px + S - 1, py + S - 1], fill=FG)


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
    lines = [0x01BD, 0x0202, None, 0x025C, 0x02B9, 0x0316, 0x036C, 0x039B, None,
             0x0710, 0x075C, None, 0x07A9, 0x07C7]
    img = Image.new("RGB", (80 * 8 * S + 40, len(lines) * ROWS * S + 40), BG)
    dr = ImageDraw.Draw(img)
    for r, a in enumerate(lines):
        if a is not None:
            draw_text(dr, 20, 20 + r * ROWS * S, string_at(a)[:80])
    img.save(path)
    print("saved", path, img.size)


def strings(path):
    items = all_strings()
    lab = ImageFont.truetype("consola.ttf", 16)
    h = ROWS * S
    img = Image.new("RGB", (60 + 80 * 8 * S + 10, len(items) * h + 20), BG)
    dr = ImageDraw.Draw(img)
    for k, (a, s) in enumerate(items):
        oy = 10 + k * h
        dr.text((4, oy + h // 2 - 8), f"{a:04X}", fill=(255, 200, 0), font=lab)
        draw_text(dr, 60, oy, s[:80])
    img.save(path)
    print("saved", path, img.size, len(items), "strings")


if __name__ == "__main__":
    {"title": title, "strings": strings}[sys.argv[1]](sys.argv[2])
