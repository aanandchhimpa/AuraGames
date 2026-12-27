"""Painted light. Only local light shapes are baked into the room.

Glow, vignette and dust are separate layers that the app adds (R7 rule 25; 03, 3.3 layers 5 and 8):
they change pixels far away from their object, so a patch could never match them.
"""
from .draw import *


def window_light(matrix, op, b=3, gap=18):
    """Cool dusk light as four skewed panes; the gaps are the glazing-bar shadows. Baked: it never changes."""
    with g(transform=matrix, filter=blur(b), opacity=op, style=SCREEN):
        for a, c, h in ((0, 0, 116), (150 + gap, 0, 116), (0, 116 + gap, 170), (150 + gap, 116 + gap, 170)):
            el('rect', x=a, y=c, width=150, height=h, fill='#A9BCFF')


def lift(op=.3):
    """One even warm lift over the whole picture. Even, so it is safe to bake."""
    el('rect', x=0, y=0, width=W, height=H, fill='#FFF3DC', opacity=op, style=SOFTL)


def lamp_glow(x, y, s=1.0):
    """Glow of one lamp, drawn on a dark page. The app adds it to the room ("screen"), and can let it flicker.

    x, y = middle of the shade.
    """
    with at(x, y, s):
        el('ellipse', cx=0, cy=20, rx=640, ry=470, fill=rad(((0, '#FFD98C', .55), (.3, GLOW, .3), (1, GLOW, 0))))
        el('ellipse', cx=0, cy=0, rx=300, ry=250, fill=rad(((0, '#FFC871', .5), (.5, '#F2A650', .2), (1, '#F2A650', 0))))
        path('M-50 -90L50 -90L230 -370L-230 -370Z', lin(((0, '#FFE7A8', 0), (1, '#FFE0A0', .4))), filter=blur(18))
        el('ellipse', cx=30, cy=186, rx=270, ry=17, fill=rad(((0, '#FFE7A8', .75), (1, '#FFD07C', 0))))
        for _ in range(26):
            a, b = R.gauss(0, 150), R.gauss(20, 110)
            el('circle', cx=a, cy=b, r=R.uniform(1.2, 3), fill='#FFF3C4', opacity=R.uniform(.25, .7))
