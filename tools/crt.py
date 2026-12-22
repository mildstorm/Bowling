"""Draw ROM-A glyphs the way the machine's CRT monitor shows them.

Picture shape: the MC6845 setup (011C) gives 80 x 8 = 640 dots across and
21 x 10 = 210 scan lines down. Filling a 4:3 tube, one scan line is about
(3/210) / (4/640) = 2.3 times taller than a dot is wide, so dots are drawn as
tall rectangles (SX : SY close to 1 : 2.3), not squares.

The font dots are used exactly as stored: no dot stretching and no sideways
blur, because the font puts separate vertical strokes only two dots apart
(#.#.#.#.) and any blur merges them. Scan lines leave a dark gap between
them, and a faint phosphor glow is added.
"""
from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageOps

FONT = open("rom/romA_2764.bin", "rb").read()
ROWS = 10                       # scan lines per text row (CRTC R9 = 9)
ASPECT = (3 / 210) / (4 / 640)  # scan line height / dot width = 2.29
# colours taken from a photo of the real monitor: pale yellow-white dots on a
# dark grey-green tube face
BG = (34, 40, 38)
MID = (196, 186, 112)
FG = (246, 246, 226)
PAGE = (22, 26, 25)              # page around the screens / tables
LABEL = (205, 195, 120)          # code / address labels


def text_mask(lines, cols=None, cursor=None):
    """lines: list of byte strings (None = blank row). 1 px per dot, L mode.
    cursor = (row, col): MC6845 block cursor, scan lines 0-8 (R10 = E0, R11 = 08)."""
    cols = cols or max((len(t) for t in lines if t), default=1)
    img = Image.new("L", (cols * 8, len(lines) * ROWS), 0)
    px = img.load()
    for r, t in enumerate(lines):
        for c, ch in enumerate((t or b"")[:cols]):
            for y in range(ROWS):
                b = FONT[ch * 16 + y]
                for x in range(8):
                    if b & (0x80 >> x):
                        px[c * 8 + x, r * ROWS + y] = 255
    if cursor:
        r, c = cursor
        for y in range(9):
            for x in range(8):
                px[c * 8 + x, r * ROWS + y] = 255
    return img


def crt(mask, sx=2):
    """Turn a 1-px-per-dot mask into an RGB CRT-looking image.
    sx = screen pixels per dot across; the line height follows ASPECT."""
    sy = max(2, round(sx * ASPECT))
    w, h = mask.size
    # no sideways smear: in this font "#.#.#.#." is very often separate
    # vertical strokes two dots apart (e.g. the legs of ㅅ next to ㅐ), and
    # filling the gaps turns small Hangul into solid blocks
    a = mask.resize((w * sx, h * sy), Image.NEAREST)
    # dark gap between scan lines, and a thin dark edge on the right of each dot
    grid = Image.new("L", a.size, 255)
    d = ImageDraw.Draw(grid)
    # (photo of the real monitor: vertical strokes look almost continuous,
    #  so the gap between scan lines is only a faint darker line)
    for y in range(a.height):
        if y % sy == sy - 1:
            d.line([(0, y), (a.width, y)], fill=165)
    if sx >= 3:
        for x in range(sx - 1, a.width, sx):
            d.line([(x, 0), (x, a.height)], fill=150)
    a = ImageChops.multiply(a, grid)
    # faint phosphor glow
    glow = a.filter(ImageFilter.GaussianBlur(sx * 0.6))
    a = ImageChops.screen(a, ImageChops.multiply(glow, Image.new("L", a.size, 60)))
    # squeeze to the exact 4:3 picture shape (sy was rounded up)
    exact = round(h * sx * ASPECT)
    if exact != a.height:
        a = a.resize((a.width, exact), Image.LANCZOS)
    return ImageOps.colorize(a, black=BG, mid=MID, white=FG)


def cell_size(sx=2):
    """Screen pixels of one dot across and one scan line down (may be fractional)."""
    return sx, sx * ASPECT


def render_lines(lines, cols=None, sx=2, cursor=None):
    return crt(text_mask(lines, cols, cursor), sx)
