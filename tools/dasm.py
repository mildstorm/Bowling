"""Z80 disassembler for the SEMI AUTOCOM billiards board ROMs (linear sweep + labels).

Usage: python tools/dasm.py rom/romB_27128.bin 0 disasm/romB.asm
Requires: pip install z80dis

Known conventions of this firmware (found during analysis):
  CALL 03EDh is followed by an inline text string terminated by 00h;
  execution continues after the 00h.
"""
import sys
import collections
from z80dis import z80
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from charmap import decode  # ROM-A font character map

OP = z80.OP
OT = z80.OPER_TYPE

ROM = open(sys.argv[1], "rb").read()
BASE = int(sys.argv[2], 0)
OUT = sys.argv[3]
END = BASE + len(ROM)
INLINE_STR_CALLS = {0x03ED}

# Names for known addresses (filled as analysis progresses)
NAMES = {
    0x0068: "RESET",
    0x00F0: "MAIN_LOOP",      # CALL MENU forever
    0x01B0: "DRAW_MAIN_SCREEN",
    0x057E: "SCAN_TABLE_SWITCHES",  # IN 01-03, debounce, start/stop per table
    0x0689: "GAME_REC_PTR",   # (4068)=table -> (406B)=record of current game
    0x06F4: "MENU",           # draw big menu, read key, dispatch
    0x07F1: "MENU_DISPATCH",  # keys 1-5 via table at 081A
    0x0824: "KEY_G_SET_PASSWORD",
    0x08D1: "GETKEY",         # wait key press+release, beep, A = key code
    0x0923: "SCAN_KEYPAD",    # 4x4 matrix: row via F000, cols via IN 00
    0x09DE: "KEY_F_CLEAR_ALL",
    0x0AC1: "ASK_YES_NO",     # 진행(Yes)/정지(No): A = 45 yes, 42 cancel
    0x0B01: "ASK_PASSWORD",   # wrong password -> returns to menu
    0x0B97: "MENU5_SET_TIME",
    0x0E0A: "MENU4_SET_RATE",
    0x0EC1: "ASK_TABLE_NO",   # 01-18 -> (4068) = 0-17
    0x0F71: "ASK_AMOUNT",     # 0000-9900 -> (46B9) BCD hundreds
    0x0FEB: "MENU3_MEMO",
    0x1626: "MENU2_TOTALS",
    0x1ED8: "MENU1_TABLE_DETAIL",
    0x2800: "POLL",           # clock + call buttons + table switches (from GETKEY/PUTCHAR)
    0x2820: "CLOCK_UPDATE",   # RTC -> 4200-4205, draw clock, 4214/4215 = hour/min BCD
    0x2992: "SCAN_CALL_BUTTONS",  # IN 04-06: highlight row + 3 beeps
    0x2B0D: "SCAN_SWITCHES",  # IN 01-03 change -> start (2BB9) / stop (2D49)
    0x2BB9: "TABLE_START",
    0x2CDD: "TABLE_REC_PTR",  # (4222)=table -> (4001)=current record
    0x2D49: "TABLE_STOP",
    0x2ED3: "ELAPSED_TIME",   # 4223/4224 start, 4225/4226 end -> 4227 h, 4228 m
    0x2FAD: "CALC_FEE",       # minutes x rate -> 4242-4246 digits
    0x306F: "MATH",           # A=op: 0 div, 5 mul16, 6 digits->bin, 1-4 bin->BCD
    0x340C: "ROUND_FEE",      # round last digit half-up
    0x34E1: "PRINT_FEE",
    0x350F: "ROLL_TOTAL",     # record list full: first 30 fees -> 4500 carry total
    0x35EA: "SHIFT_RECORDS",  # keep last 8 records
    0x03ED: "PRINT_INLINE",   # CALL then 00-terminated text
    0x03FF: "PUTCHAR",        # A = character
    0x0503: "PRINT_HEX2",     # A = byte printed as 2 hex/BCD digits
    0x4060: "CUR_X",
    0x4061: "CUR_Y",
    0xD000: "RTC_REG0",       # RP5C01 registers D000-D00F (4-bit)
    0xD00D: "RTC_MODE",
}


def byte(a):
    return ROM[a - BASE]


def is_empty_from(a, n=16):
    blk = ROM[a - BASE:a - BASE + n]
    return len(blk) > 0 and all(x == 0xFF for x in blk)


items = []   # (addr, kind, length, text)
labels = set()
calls_ext = collections.defaultdict(set)
calls_int = collections.Counter()
mem_refs = collections.defaultdict(set)
strings = []

a = BASE
while a < END:
    if is_empty_from(a):
        s = a
        while a < END and byte(a) == 0xFF:
            a += 1
        items.append((s, "empty", a - s, ""))
        continue
    raw = ROM[a - BASE:a - BASE + 4]
    d = z80.decode(raw, a)
    if d.status != z80.DECODE_STATUS.OK or d.len == 0:
        items.append((a, "db", 1, f"DB 0x{byte(a):02X}"))
        a += 1
        continue
    txt = z80.disasm(raw, a)
    for t, v in d.operands:
        if t == OT.ADDR and d.op in (OP.JP, OP.CALL, OP.JR, OP.DJNZ):
            if BASE <= v < END:
                labels.add(v)
                if d.op == OP.CALL:
                    calls_int[v] += 1
            else:
                calls_ext[v].add(a)
            if v in NAMES:
                txt += f"    ; {NAMES[v]}"
        elif t == OT.ADDR_DEREF and d.op not in (OP.IN, OP.OUT):
            mem_refs[v].add(a)
            if v in NAMES:
                txt += f"    ; {NAMES[v]}"
        elif t == OT.IMM and d.op == OP.LD and isinstance(v, int) and v >= 0x100:
            mem_refs[v].add(a)
            if v in NAMES:
                txt += f"    ; {NAMES[v]}"
    items.append((a, "code", d.len, txt))
    a += d.len
    # inline string after CALL PRINT_INLINE
    if d.op == OP.CALL and d.operands[-1][1] in INLINE_STR_CALLS and not any(t == OT.COND for t, _ in d.operands):
        s = a
        while a < END and byte(a) != 0x00:
            a += 1
        a += 1   # terminator
        blk = ROM[s - BASE:a - BASE]
        text = decode(blk[:-1])
        items.append((s, "str", a - s, f'DB "{text}",0'))
        strings.append((s, text))

lines = [f"; Disassembly of {sys.argv[1]} at base 0x{BASE:04X} (linear sweep)",
         "; Labels Lxxxx = jump/call targets inside this ROM.", ""]
for addr, kind, n, txt in items:
    if kind == "empty":
        lines.append(f"\n    ; {addr:04X}-{addr+n-1:04X}  empty (FF x {n})\n")
        continue
    named = addr < 0x4000 and addr in NAMES
    if addr in labels or named:
        tag = "  ; <- called x%d" % calls_int[addr] if calls_int[addr] else ""
        if named:
            tag = f"  ; === {NAMES[addr]} ===" + tag
        lines.append(f"\nL{addr:04X}:{tag}")
    hexb = ROM[addr - BASE:addr - BASE + min(n, 6)].hex(" ").upper() + (" .." if n > 6 else "")
    lines.append(f"    {addr:04X}  {hexb:<20}  {txt}")

lines.append("\n; ===== calls/jumps to addresses outside this ROM =====")
for t in sorted(calls_ext):
    nm = NAMES.get(t, "")
    lines.append(f";  {t:04X} {nm:<14} x{len(calls_ext[t]):<3} from " +
                 ", ".join(f"{c:04X}" for c in sorted(calls_ext[t])[:10]) +
                 (" ..." if len(calls_ext[t]) > 10 else ""))
lines.append("\n; ===== inline strings =====")
for s, t in strings:
    lines.append(f";  {s:04X}  \"{t}\"")
lines.append("\n; ===== memory references by 256-byte page =====")
pages = collections.Counter()
for t, s in mem_refs.items():
    pages[t >> 8] += len(s)
for p in sorted(pages):
    lines.append(f";  {p << 8:04X}-{(p << 8) + 0xFF:04X}: {pages[p]}")

open(OUT, "w", encoding="utf-8").write("\n".join(lines) + "\n")

print("external targets:", len(calls_ext))
for t in sorted(calls_ext):
    print(f"  {t:04X} x{len(calls_ext[t])}")
print("strings:", len(strings))
for s, t in strings[:60]:
    print(f"  {s:04X} {t!r}")
print("pages:", ", ".join(f"{p << 8:04X}:{n}" for p, n in sorted(pages.items())))
