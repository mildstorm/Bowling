"""Draw ROM-A glyphs the way a green CRT monitor would show them.

The font dots are used exactly as stored (no dot stretching). Each dot is
spread out sideways the way the video signal is smeared by the monitor's
limited bandwidth, scan lines are visible, and a soft phosphor glow is added.
Dots that are one pixel apart (#.#.#) blur into a line; single dots stay thin.
"""
from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageOps

FONT = open("rom/romA_2764.bin", "rb").read()
ROWS = 10                       # scan lines per text row (CRTC R9 = 9)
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


def crt(mask, scale=4):
    """Turn a 1-px-per-dot mask into an RGB CRT-looking image."""
    w, h = mask.size
    # horizontal smear (video bandwidth): each dot leaks about half its
    # brightness into the dots beside it on the same scan line, so a gap
    # between two dots fills in while a lone dot only gets soft edges
    half = Image.new("L", mask.size, 118)
    side = ImageChops.add(ImageChops.multiply(ImageChops.offset(mask, 1, 0), half),
                          ImageChops.multiply(ImageChops.offset(mask, -1, 0), half))
    m = ImageChops.lighter(mask, side)
    a = m.resize((w * scale, h), Image.BICUBIC)
    # each scan line becomes a band, the last sub-line of it darker
    a = a.resize((w * scale, h * scale), Image.NEAREST)
    lines = Image.new("L", a.size, 255)
    d = ImageDraw.Draw(lines)
    for y in range(scale - 1, h * scale, scale):
        d.line([(0, y), (a.width, y)], fill=110)
    a = ImageChops.multiply(a, lines)
    # phosphor glow
    glow = a.filter(ImageFilter.GaussianBlur(scale * 0.9))
    a = ImageChops.screen(a, ImageChops.multiply(glow, Image.new("L", a.size, 150)))
    return ImageOps.colorize(a, black=BG, white=FG)


def render_lines(lines, cols=None, scale=4):
    return crt(text_mask(lines, cols), scale)
