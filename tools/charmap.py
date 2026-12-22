"""Character map of the ROM-A font, worked out from the on-screen strings in ROM-B.

Entries ending in '?' are guesses. Codes not listed are unknown.
Codes 0x80-0xFF that are inverse versions of 0x00-0x7F are listed as INVERSE.
"""

CHARMAP = {
    # ---- symbols / box drawing ----
    0x01: "‾", 0x02: "_", 0x07: "-", 0x12: ":", 0x13: "·", 0x3A: ":",
    0x15: "│", 0x16: "┌", 0x17: "├", 0x19: "┘", 0x1A: "─", 0x1B: "┴",
    0x1C: "┐", 0x1D: "┤", 0x1E: "┬", 0x1F: "┼",
    0x20: " ", 0x21: " ", 0x3E: "!", 0xFD: "(", 0xFE: ")", 0xFF: "원",  # 0xFF: header of the rate column (photo)
    # ---- digits / latin ----
    **{0x30 + i: str(i) for i in range(10)},
    0x41: "A", 0x4D: "M", 0x4F: "Y", 0x50: "P", 0x51: "e", 0x52: "s", 0x53: "N", 0x54: "o",
    # ---- hangul (confirmed by context) ----
    0x03: "오", 0x04: "전", 0x05: "후", 0x06: "조", 0x08: "분", 0x09: "초",
    0x0E: "메", 0x0F: "뉴", 0x10: "선", 0x11: "택",
    0x22: "시", 0x23: "작", 0x24: "종", 0x25: "료", 0x26: "간", 0x27: "수",
    0x28: "계", 0x29: "산", 0x2A: "테", 0x2B: "이", 0x2D: "번", 0x2E: "호", 0x2F: "를",
    0x3B: "력", 0x3C: "하", 0x3F: "합", 0x40: "총", 0x42: "게", 0x43: "임",
    0x56: "진", 0x57: "행", 0x58: "정", 0x59: "지",
    0x8A: "내", 0x8B: "리", 0x8C: "스", 0x8D: "위", 0x8E: "치",
    0xC6: "입", 0xC7: "블",  # 2A 2B C7 = 테이블
    # ---- hangul (guesses) ----
    0x0A: "금", 0x3D: "요", 0x44: "암", 0x55: "새",  # 요금 / 하시요 / (새) 암호를
    0x4E: "대", 0x90: "C?", 0x91: "A?", 0x92: "B?",  # 메뉴 요금 종류 표시 (프린터 문구의 A,B,C와 대응)
    0x45: "보", 0x46: "통", 0x47: "특", 0x4B: "일?", 0x4C: "반?",
    0x48: "저?", 0x49: "녁?", 0x4A: "시", 0x95: "각",  # 각대합계
}

# 0x80 + code = inverse video of code (seen for digits, ':', A, M, P)
INVERSE = {0xB0 + i: f"[{i}]" for i in range(10)}
INVERSE.update({0xBA: "[:]", 0xC1: "[A]", 0xCD: "[M]", 0xD0: "[P]", 0xC0: "[_]"})


def decode(data):
    out = []
    for c in data:
        if c in CHARMAP:
            out.append(CHARMAP[c])
        elif c in INVERSE:
            out.append(INVERSE[c])
        else:
            out.append(f"\\x{c:02X}")
    return "".join(out)
