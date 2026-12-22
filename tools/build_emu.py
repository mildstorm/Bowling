"""Build emu/index.html: one self-contained file (Z80 core, board, UI and both ROMs inlined).

Usage: python tools/build_emu.py
"""
import base64
import os

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
EMU = os.path.join(ROOT, "emu")


def text(name):
    return open(os.path.join(EMU, name), encoding="utf-8").read()


def rom(name):
    return base64.b64encode(open(os.path.join(ROOT, "rom", name), "rb").read()).decode()


html = text("ui.html")
for key, val in [("/*@ROM_B@*/", rom("romB_27128.bin")), ("/*@ROM_A@*/", rom("romA_2764.bin")),
                 ("/*@Z80@*/", text("z80.js")), ("/*@BOARD@*/", text("board.js")), ("/*@UI@*/", text("ui.js"))]:
    assert key in html, key
    html = html.replace(key, val)
out = os.path.join(EMU, "index.html")
open(out, "w", encoding="utf-8", newline="\n").write(html)
print("saved", out, len(html), "bytes")
