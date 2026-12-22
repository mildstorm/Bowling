"""Draw ROM-A glyphs the way a green CRT monitor would show them.

Picture shape: the MC6845 setup (011C) gives 80 x 8 = 640 dots across and
21 x 10 = 210 scan lines down. Filling a 4:3 tube, one scan line is about
(3/210) / (4/640) = 2.3 times taller than a dot is wide, so dots are drawn as
tall rectangles (SX : SY close to 1 : 2.3), not squares.

The font dots are used exactly as stored (no dot stretching). Each dot leaks a
little sideways (limited video bandwidth), so dots one pixel apart (#.#.#)
blur into a line while a lone dot stays thin. Scan lines leave a dark gap
between them, and a faint phosphor glow is added.
"""
from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageOps

FONT = open("rom/romA_2764.bin", "rb").read()
ROWS = 10                       # scan lines per text row (CRTC R9 = 9)
ASPECT = (3 / 210) / (4 / 640)  # scan line height / dot width = 2.29
BG = (4, 14, 6)
FG = (150, 255, 160)


def text_mask(lines, cols=None):
    """lines: list of byte strings (None = blank row). 1 px per dot, L mode."""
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
    return img


def crt(mask, sx=2):
    """Turn a 1-px-per-dot mask into an RGB CRT-looking image.
    sx = screen pixels per dot across; the line height follows ASPECT."""
    sy = max(2, round(sx * ASPECT))
    w, h = mask.size
    # sideways leak: about a third of a dot's brightness into each neighbour
    leak = Image.new("L", mask.size, 90)
    side = ImageChops.add(ImageChops.multiply(ImageChops.offset(mask, 1, 0), leak),
                          ImageChops.multiply(ImageChops.offset(mask, -1, 0), leak))
    a = ImageChops.lighter(mask, side)
    a = a.resize((w * sx, h), Image.BILINEAR)          # smooth along the line
    a = a.resize((w * sx, h * sy), Image.NEAREST)      # one band per scan line
    # dark gap at the top and bottom edge of every scan line
    lines = Image.new("L", a.size, 255)
    d = ImageDraw.Draw(lines)
    for y in range(a.height):
        if y % sy in (0, sy - 1):
            d.line([(0, y), (a.width, y)], fill=60)
    a = ImageChops.multiply(a, lines)
    # faint phosphor glow
    glow = a.filter(ImageFilter.GaussianBlur(sx * 0.75))
    a = ImageChops.screen(a, ImageChops.multiply(glow, Image.new("L", a.size, 90)))
    return ImageOps.colorize(a, black=BG, white=FG)


def cell_size(sx=2):
    """Screen pixels of one dot across and one scan line down."""
    return sx, max(2, round(sx * ASPECT))


def render_lines(lines, cols=None, sx=2):
    return crt(text_mask(lines, cols), sx)
