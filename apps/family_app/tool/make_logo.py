"""Draws the Swapsitters logo as PNG files (same shape as SsLogo in the app).
Run from apps/family_app:  python tool/make_logo.py
"""
import math
from PIL import Image, ImageDraw

PRIMARY = (47, 75, 203, 255)   # SsColors.light.primary
CORAL = (255, 122, 89, 255)    # SsColors.light.coral
CANVAS = (250, 247, 242, 255)  # SsColors.light.canvas
SS = 4                          # draw 4x bigger, then shrink: smooth edges


def draw_logo(size):
    s = size * SS
    img = Image.new('RGBA', (s, s), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    stroke = s * 0.12
    oval = s * 0.62

    def arc(left, top, start, sweep, color):
        box = [left, top, left + oval, top + oval]
        d.arc(box, math.degrees(start), math.degrees(start + sweep),
              fill=color, width=round(stroke))
        # round ends, like StrokeCap.round
        cx, cy, r = left + oval / 2, top + oval / 2, oval / 2 - stroke / 2
        for a in (start, start + sweep):
            x, y = cx + r * math.cos(a), cy + r * math.sin(a)
            d.ellipse([x - stroke / 2, y - stroke / 2,
                       x + stroke / 2, y + stroke / 2], fill=color)

    # PIL draws the stroke inside the box; Flutter centres it on the box edge.
    grow = stroke / 2
    oval += stroke
    arc(s * 0.08 - grow, s * 0.10 - grow, 0.6, 5.2, PRIMARY)
    arc(s * 0.30 - grow, s * 0.28 - grow, 3.7, 5.2, CORAL)
    return img.resize((size, size), Image.LANCZOS)


def on_square(logo_size, full, background):
    out = Image.new('RGBA', (full, full), background)
    logo = draw_logo(logo_size)
    # the drawing sits slightly up-left inside its box; centre what is visible
    box = logo.getbbox()
    logo = logo.crop(box)
    out.alpha_composite(logo, ((full - logo.width) // 2, (full - logo.height) // 2))
    return out


on_square(640, 640, (0, 0, 0, 0)).save('assets/branding/logo.png')            # splash
on_square(620, 1024, CANVAS).convert('RGB').save('assets/branding/icon.png')  # app icon
on_square(480, 1024, (0, 0, 0, 0)).save('assets/branding/icon_foreground.png')  # Android adaptive
print('done')
