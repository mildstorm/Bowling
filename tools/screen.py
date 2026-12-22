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
from crt import ROWS, BG, LABEL, PAGE, cell_size, render_lines  # noqa: E402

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


def main_screen(clock=("P", 4, 27, 18), rate=0x15, games=None):
    """80 x 21 screen buffer filled the way the program draws it:
    01B0 DRAW_MAIN_SCREEN, 0492 (table numbers), 051D (rate, game count),
    2820 (clock), 06F4 MENU. Default state matches the photo of the real
    machine: PM 04:27.18, every table at 1500 won, 37/3/3 games on tables 1-3."""
    games = games or {0: 37, 1: 3, 2: 3}
    scr = [bytearray(b" " * 80) for _ in range(21)]

    def put(row, col, data):
        data = data[:80 - col]
        scr[row][col:col + len(data)] = data

    put(0, 0, string_at(0x01BD))
    put(1, 0, string_at(0x0202))
    for row, a in ((2, 0x025C), (3, 0x02B9), (4, 0x0316)):
        put(row, 0, string_at(a))
    for t in range(9):                            # 0369: 18 x half row, 2 per line
        put(5 + t, 0, string_at(0x036C) * 2)
    put(14, 0, string_at(0x039B))
    ap, hh, mm, ss = clock                        # 2820: A/P at 3, hh 6, mm 9, ss 12
    put(1, 3, ap.encode())
    put(1, 6, b"%02d" % hh)
    put(1, 9, b"%02d" % mm)
    put(1, 12, b"%02d" % ss)
    for t in range(18):                           # 0492 + 051D, 0561 position
        row, col = 5 + t % 9, (1 if t < 9 else 0x29)
        put(row, col, b"%02d" % (t + 1))
        put(row, col + 3, b"%02X00" % rate)
        put(row, col + 0x1B, b"%02d" % games.get(t, 0))
    put(16, 1, string_at(0x0710))                 # 06F4 MENU
    put(17, 1, string_at(0x075C))
    put(19, 1, string_at(0x07A9))
    put(20, 1, string_at(0x07C7))
    return [bytes(r) for r in scr]


def title(path):
    # cursor: GETKEY (0903) puts it at the input position, row 20 col 14 for the menu
    scr = render_lines(main_screen(), 80, SX, cursor=(20, 14))
    img = Image.new("RGB", (scr.width + 40, scr.height + 40), BG)
    img.paste(scr, (20, 20))
    img.save(path)
    print("saved", path, img.size)


def strings(path):
    items = all_strings()
    scr = render_lines([s[:80] for _, s in items], 80, SX)
    lab = ImageFont.truetype("consola.ttf", 16)
    h = ROWS * cell_size(SX)[1]
    img = Image.new("RGB", (60 + scr.width + 10, scr.height + 20), PAGE)
    img.paste(scr, (60, 10))
    dr = ImageDraw.Draw(img)
    for k, (a, _) in enumerate(items):
        dr.text((4, 10 + k * h + h // 2 - 8), f"{a:04X}", fill=LABEL, font=lab)
    img.save(path)
    print("saved", path, img.size, len(items), "strings")


if __name__ == "__main__":
    {"title": title, "strings": strings}[sys.argv[1]](sys.argv[2])
