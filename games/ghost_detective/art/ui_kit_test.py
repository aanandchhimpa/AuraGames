#!/usr/bin/env python3
"""UI kit test: draws the "House-Call Case" UI parts at real size on a stand-in background.

Standard library only. Repeatable (seeded random). Same drawing approach as
assets/art_test/make_room_svg.py. Rules and sizes: docs/09_UI_STYLE.md.
Run:  python ui_kit_test.py   ->  assets/art_test/ui_kit.svg (2400 x 1080)
Fonts are system fallbacks. The final fonts are Laila Bold and Mukta.
"""
import math
import random
import xml.etree.ElementTree as ET
from contextlib import contextmanager
from pathlib import Path

W, H = 2400, 1080
OUT = Path(__file__).resolve().parent.parent / 'assets' / 'art_test' / 'ui_kit.svg'

# ------------------------------------------------------------------ tokens (09, section 2)
INK, INK_SOFT, SHADOW = '#2B2140', '#5A3148', '#3E2F78'
PAPER = ('#FFF3DC', '#F6E7C8', '#E4CFB2')
BRASS = ('#FFDD8A', '#E3A93B', '#A8692F')
TEAL = ('#4B8794', '#2E6673', '#1D4350')
RED = ('#D9604A', '#B23A2B', '#7A2438')
LEATHER = ('#8A4C48', '#6B3947', '#46284A')
FELT = ('#3A2E5C', '#4A3766')
OAK = ('#D79A62', '#B87647', '#7C4A4C')
PLUM = ('#7C6AA0', '#57497F', '#3A2E5C')
VIOLET = ('#D29BFF', '#9A5BE0', '#5B3592')
LEAF = ('#8DBB6A', '#5B9159', '#356457')
GLOW, CREAM, DIM = '#FFC76B', '#FFF3DC', '#CDB9A8'
DISPLAY = "Laila, Constantia, Georgia, serif"
BODY = "Mukta, 'Trebuchet MS', 'Segoe UI', sans-serif"
MULT = 'mix-blend-mode:multiply'

defs, body, _memo = [], [], {}
R = random.Random(11)


# ------------------------------------------------------------------ writer
def n(v):
    return f'{v:.1f}'.rstrip('0').rstrip('.') if isinstance(v, float) else str(v)


def attrs(kw):
    return ''.join(f' {k.rstrip("_").replace("_", "-")}="{n(v)}"' for k, v in kw.items() if v is not None)


def el(tag, **kw):
    body.append(f'<{tag}{attrs(kw)}/>')


def path(d, fill='none', **kw):
    el('path', d=d, fill=fill, **kw)


@contextmanager
def g(**kw):
    body.append(f'<g{attrs(kw)}>')
    yield
    body.append('</g>')


def at(x, y, s=1.0, rot=0):
    t = f'translate({n(float(x))} {n(float(y))})'
    if rot:
        t += f' rotate({n(float(rot))})'
    if s != 1:
        t += f' scale({s})'
    return g(transform=t)


def _def(key, make):
    if key not in _memo:
        _memo[key] = f'u{len(_memo)}'
        defs.append(make(_memo[key]))
    return f'url(#{_memo[key]})'


def _stops(stops):
    return ''.join(f'<stop offset="{s[0]}" stop-color="{s[1]}"' + (f' stop-opacity="{s[2]}"' if len(s) > 2 else '')
                   + '/>' for s in stops)


def lin(stops, x1=0, y1=0, x2=0, y2=1):
    return _def(('l', tuple(stops), x1, y1, x2, y2), lambda i:
                f'<linearGradient id="{i}" x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}">{_stops(stops)}</linearGradient>')


def rad(stops, cx=.5, cy=.5, r=.5):
    return _def(('r', tuple(stops), cx, cy, r), lambda i:
                f'<radialGradient id="{i}" cx="{cx}" cy="{cy}" r="{r}">{_stops(stops)}</radialGradient>')


def tone(t, x2=.35):
    return lin(((0, t[0]), (.45, t[1]), (1, t[2])), 0, 0, x2, 1)


def soft(t, x2=.15):
    return lin(((0, t[0]), (.5, t[1]), (1, t[1])), 0, 0, x2, 1)


def blur(px):
    return _def(('b', px), lambda i: f'<filter id="{i}" x="-60%" y="-60%" width="220%" height="220%">'
                                     f'<feGaussianBlur stdDeviation="{px}"/></filter>')


@contextmanager
def clip(d):
    u = _def(('c', d), lambda i: f'<clipPath id="{i}"><path d="{d}"/></clipPath>')
    with g(clip_path=u):
        yield


# ------------------------------------------------------------------ shapes
def poly(pts, r=8, j=1.5, bow=2.0):
    """Closed polygon, rounded corners, small jitter and slightly bowed edges."""
    p = [(x + R.uniform(-j, j), y + R.uniform(-j, j)) for x, y in pts]
    m, d, prev = len(p), '', None
    for i in range(m):
        a, b, c = p[i - 1], p[i], p[(i + 1) % m]
        la, lc = math.dist(a, b) or 1, math.dist(b, c) or 1
        ra, rc = min(r, la / 2.05), min(r, lc / 2.05)
        q1 = (b[0] + (a[0] - b[0]) * ra / la, b[1] + (a[1] - b[1]) * ra / la)
        q2 = (b[0] + (c[0] - b[0]) * rc / lc, b[1] + (c[1] - b[1]) * rc / lc)
        if not d:
            d = f'M{q1[0]:.1f} {q1[1]:.1f}'
        else:
            k = R.uniform(-bow, bow)
            mx, my = (prev[0] + q1[0]) / 2, (prev[1] + q1[1]) / 2
            nx, ny = -(q1[1] - prev[1]) / la, (q1[0] - prev[0]) / la
            d += f'Q{mx + nx * k:.1f} {my + ny * k:.1f} {q1[0]:.1f} {q1[1]:.1f}'
        d += f'Q{b[0]:.1f} {b[1]:.1f} {q2[0]:.1f} {q2[1]:.1f}'
        prev = q2
    return d + 'Z'


def box(x, y, w, h, r=10, j=1.5, bow=2.0):
    return poly([(x, y), (x + w, y), (x + w, y + h), (x, y + h)], r, j, bow)


def plate(x, y, w, h, c=20):
    """Enamel sign outline: the corners are scooped inwards. Our button silhouette."""
    k = 7
    return (f'M{x + c + k} {y}H{x + w - c - k}Q{x + w - c} {y} {x + w - c} {y + k}'
            f'Q{x + w - c + 2} {y + c - 2} {x + w - k} {y + c}Q{x + w} {y + c} {x + w} {y + c + k}'
            f'V{y + h - c - k}Q{x + w} {y + h - c} {x + w - k} {y + h - c}'
            f'Q{x + w - c + 2} {y + h - c + 2} {x + w - c} {y + h - k}Q{x + w - c} {y + h} {x + w - c - k} {y + h}'
            f'H{x + c + k}Q{x + c} {y + h} {x + c} {y + h - k}Q{x + c - 2} {y + h - c + 2} {x + k} {y + h - c}'
            f'Q{x} {y + h - c} {x} {y + h - c - k}V{y + c + k}Q{x} {y + c} {x + k} {y + c}'
            f'Q{x + c - 2} {y + c - 2} {x + c} {y + k}Q{x + c} {y} {x + c + k} {y}Z')


def ell(cx, cy, rx, ry=None):
    ry = ry or rx
    return f'M{cx - rx:.1f} {cy:.1f}A{rx:.1f} {ry:.1f} 0 1 1 {cx + rx:.1f} {cy:.1f}A{rx:.1f} {ry:.1f} 0 1 1 {cx - rx:.1f} {cy:.1f}Z'


def line(d, w=4, c=INK, op=1, **kw):
    path(d, stroke=c, stroke_width=w, opacity=op, stroke_linecap='round', stroke_linejoin='round', **kw)


def solid(d, fill, sw=6, hi=.45, lo=.3, tex=None, edge=1.0):
    """The one way to draw a thing: body, texture, lit top-left edge, violet lower-right edge, plum line."""
    path(d, fill)
    with clip(d):
        if tex:
            tex()
        if lo:
            path(d, stroke=SHADOW, stroke_width=20 * edge, opacity=lo, style=MULT,
                 transform=f'translate({-4 * edge} {-5 * edge})')
        if hi:
            path(d, stroke='#FFF1D2', stroke_width=7 * edge, opacity=hi,
                 transform=f'translate({4 * edge} {4 * edge})')
    if sw:
        path(d, stroke=INK, stroke_width=sw, stroke_linejoin='round')


def drop(d, dx=8, dy=14, b=9, op=.5):
    path(d, SHADOW, opacity=op, filter=blur(b), style=MULT, transform=f'translate({dx} {dy})')


def text(x, y, s, size=40, fill=INK, font=BODY, weight=600, anchor='start', **kw):
    body.append(f'<text x="{n(x)}" y="{n(y)}" font-size="{size}" fill="{fill}" font-family="{font}" '
                f'font-weight="{weight}" style="font-variant-numeric:lining-nums" text-anchor="{anchor}"{attrs(kw)}>{s}</text>')


def title(x, y, s, size=56, fill=INK, anchor='middle', **kw):
    text(x, y, s, size, fill, DISPLAY, 700, anchor, **kw)


def engraved(x, y, s, size, fill, under, anchor='middle'):
    """Display text pressed into a surface: one light or dark copy 3 px below."""
    title(x, y + 3, s, size, under, anchor, opacity=.6)
    title(x, y, s, size, fill, anchor)


def screw(x, y, r=9, a=30):
    el('circle', cx=x + 1, cy=y + 3, r=r + 1, fill=INK, opacity=.45)
    el('circle', cx=x, cy=y, r=r, fill=rad(((0, BRASS[0]), (.6, BRASS[1]), (1, BRASS[2])), .35, .3, .8), stroke=INK,
       stroke_width=3)
    c, s = math.cos(math.radians(a)) * r * .6, math.sin(math.radians(a)) * r * .6
    line(f'M{x - c:.1f} {y - s:.1f}L{x + c:.1f} {y + s:.1f}', 3)


def stitch(d, c='#E0A878', w=4, op=.9):
    path(d, stroke=INK, stroke_width=w, stroke_dasharray='15 11', opacity=.45, stroke_linecap='round',
         transform='translate(0 2.5)')
    path(d, stroke=c, stroke_width=w, stroke_dasharray='15 11', opacity=op, stroke_linecap='round')


def specks(x, y, w, h, k, c, op=.25, r=(1.5, 4)):
    for _ in range(k):
        el('circle', cx=x + R.random() * w, cy=y + R.random() * h, r=R.uniform(*r), fill=c, opacity=op)


# ------------------------------------------------------------------ materials
def enamel_button(x, y, w, h, t, label, size=60, icon=None, pressed=False):
    """Enamel sign as a push button: shadow, dark side (lip), domed face, cream line, gloss, two screws."""
    lip = 14
    fh = h - lip
    primary = t is BRASS
    drop(plate(x, y + 6, w, h - 4), 6, 14, 10, .6)
    d = plate(x, y + lip, w, fh)
    path(d, t[2], stroke=INK, stroke_width=6)
    fy = y + (lip - 3 if pressed else 0)
    d = plate(x, fy, w, fh)
    path(d, lin(((0, t[0]), (.5, t[1]), (1, t[1])), 0, 0, .06, 1))
    with clip(d):
        path(d, stroke=t[2], stroke_width=26, opacity=.45, transform='translate(-3 -6)')
        path(f'M{x} {fy}H{x + w}V{fy + fh * .20}Q{x + w * .5} {fy + fh * .32} {x} {fy + fh * .24}Z', '#FFFFFF',
             opacity=.2)
        path(d, stroke='#FFF8E4', stroke_width=8, opacity=.6, transform='translate(3 4)')
    path(plate(x + 15, fy + 14, w - 30, fh - 28, 14), stroke=INK_SOFT if primary else CREAM, stroke_width=4,
         opacity=.75 if primary else .9)
    path(d, stroke=INK, stroke_width=6, stroke_linejoin='round')
    screw(x + 38, fy + fh / 2, 9, 20)
    screw(x + w - 38, fy + fh / 2, 9, -35)
    cx = x + w / 2 + (38 if icon else 0)
    engraved(cx, fy + fh / 2 + size * .33, label, size, INK if primary else CREAM, '#FFE9B0' if primary else TEAL[2])
    if icon:
        with at(cx - len(label) * size * .215 - 52, fy + fh / 2, .62):
            icon()


def disc(cx, cy, r, t=TEAL, icon=None, s=1.0, rim=True):
    """Round enamel button with a brass rim."""
    drop(ell(cx, cy + 6, r), 6, 12, 9, .6)
    path(ell(cx, cy + 9, r), BRASS[2] if rim else t[2], stroke=INK, stroke_width=6)
    if rim:
        path(ell(cx, cy - 3, r), tone(BRASS), stroke=INK, stroke_width=6)
        path(ell(cx, cy - 3, r - 6), stroke='#FFF3CC', stroke_width=3, opacity=.75)
    ri = r - 14 if rim else r
    path(ell(cx, cy - 3, ri), rad(((0, t[0]), (.6, t[1]), (1, t[2])), .4, .3, .85), stroke=INK, stroke_width=5)
    with clip(ell(cx, cy - 3, ri)):
        el('ellipse', cx=cx - 4, cy=cy - ri * .72, rx=ri * .82, ry=ri * .42, fill='#FFFFFF', opacity=.2)
    if icon:
        with at(cx, cy - 3, s):
            icon()


def leather(x, y, w, h, r=26, t=LEATHER, st=True):
    d = box(x, y, w, h, r, 1, 3)
    drop(d, 8, 16, 12, .6)
    path(box(x, y + 9, w, h, r, 0, 0), t[2], stroke=INK, stroke_width=6)

    def tex():
        specks(x, y, w, h, int(w * h / 700), '#2B1636', .16)
        specks(x, y, w, h, int(w * h / 1500), '#D9927A', .2, (1, 3))
    solid(d, soft(t, .3), tex=tex, hi=.32)
    if st:
        stitch(box(x + 14, y + 14, w - 28, h - 28, r - 10, 0, 0))


def paper(x, y, w, h, r=10, tilt=0, deckle=True):
    d = box(x, y, w, h, r, 3 if deckle else 1, 4)
    drop(d, 8, 16, 11, .55)
    path(box(x + 5, y + 9, w - 4, h, r, 2, 3), PAPER[2], stroke=INK, stroke_width=5)

    def tex():
        for _ in range(int(w * h / 9000)):
            a, b = x + R.random() * w, y + R.random() * h
            line(f'M{a:.0f} {b:.0f}q{R.uniform(4, 16):.0f} {R.uniform(-5, 5):.0f} {R.uniform(14, 34):.0f} 0', 2, '#C79E78',
                 .28)
        el('ellipse', cx=x + w * .9, cy=y + h * .95, rx=w * .3, ry=h * .28, fill='#D9B48C', opacity=.28,
           filter=blur(22))
    solid(d, lin(((0, PAPER[0]), (.7, PAPER[1]), (1, '#EFD9B8')), 0, 0, .3, 1), tex=tex, lo=.14, hi=.9)


# ------------------------------------------------------------------ icons (128 grid, centre 0,0)
def i_book():
    solid(poly([(-44, -44), (30, -50), (46, -40), (46, 42), (-30, 50), (-44, 40)], 8), soft(RED), 6)
    path(poly([(-32, 34), (40, 28), (40, 40), (-30, 46)], 3), CREAM, stroke=INK, stroke_width=4)
    line('M-28 -44V34', 5)
    solid(ell(8, -10, 17), soft(BRASS), 5, edge=.5)
    line('M8 -18V-6M8 0V0', 5)
    path('M22 32v22l8 -7 8 7V30Z', BRASS[1], stroke=INK, stroke_width=4)


def i_map():
    solid(poly([(-52, -34), (-18, -46), (18, -34), (52, -46), (52, 34), (18, 46), (-18, 34), (-52, 46)], 5), soft(PAPER), 6)
    path('M-18 -44L18 -33V44L-18 33Z', '#C9A07C', opacity=.38)
    line('M-18 -44V33M18 -33V44', 4)
    solid(poly([(-42, 6), (-42, -10), (-34, -20), (-26, -12), (-26, 4)], 2), TEAL[0], 4, edge=.4)
    line('M-32 18C-10 30 -8 -14 10 -4S28 18 34 6', 5, RED[1], stroke_dasharray='9 9')
    line('M28 -20L42 -8M42 -20L28 -8', 6, RED[1])


def i_case():
    line('M-18 -34V-48H18V-34', 12)
    line('M-18 -34V-48H18V-34', 5, BRASS[1])
    solid(box(-50, -34, 100, 78, 10), soft(OAK), 6, tex=lambda: [
        line(f'M-50 {q}q50 {R.uniform(-6, 6):.0f} 100 0', 2, OAK[2], .5) for q in (-22, 0, 12, 34)])
    line('M-50 -4H50', 4)
    for a in (-30, 30):
        solid(box(a - 8, -36, 16, 82, 3), soft(LEATHER), 4, edge=.4)
        solid(box(a - 11, -12, 22, 18, 4), soft(BRASS), 4, edge=.4)


def i_emf():
    line('M-14 -34L-24 -56M14 -34L24 -56', 12)
    line('M-14 -34L-24 -56M14 -34L24 -56', 5, BRASS[1])
    for a in (-1, 1):
        path(ell(25 * a, -60, 9), stroke=INK, stroke_width=11)
        path(ell(25 * a, -60, 9), stroke=BRASS[1], stroke_width=5)
    solid(box(-44, -38, 88, 98, 14), soft(PLUM), 6)
    path('M-32 14A32 34 0 0 1 32 14Z', PAPER[0], stroke=INK, stroke_width=5)
    line('M-22 6A24 24 0 0 1 -8 -10', 6, LEAF[0])
    line('M10 -10A24 24 0 0 1 22 6', 6, '#E0603F')
    line('M0 12L15 -12', 5)
    el('circle', cx=0, cy=12, r=5, fill=INK)
    for a, c in ((-22, LEAF[0]), (0, BRASS[0]), (22, DIM)):
        solid(ell(a, 36, 8), c, 4, edge=.3)


def i_uv():
    with at(0, 0, 1, -32):
        path('M50 -26L78 -36Q86 0 78 36L50 26Z', lin(((0, '#E9CCFF', .95), (1, VIOLET[0], .15)), 0, 0, 1, 0))
        solid(box(-62, -17, 84, 34, 9), lin(((0, VIOLET[0]), (.5, VIOLET[1]), (1, VIOLET[2]))), 6)
        for a in (-44, -34, -24):
            line(f'M{a} -13V13', 4, VIOLET[2])
        solid(poly([(18, -18), (46, -32), (46, 32), (18, 18)], 5), soft(PLUM), 6)
        solid(ell(47, 0, 10, 31), '#F0DCFF', 5, edge=.4)
        solid(box(-12, -25, 22, 11, 4), soft(BRASS), 4, edge=.3)
        solid(box(-68, -14, 13, 28, 4), soft(BRASS), 4, edge=.3)


def i_radio():
    solid(poly([(-56, 48), (-56, -18), (-36, -46), (36, -46), (56, -18), (56, 48)], 16), soft(OAK), 6)
    solid(box(-44, -28, 42, 62, 8), '#6B4A52', 5, edge=.5)
    for a in (-34, -23, -12):
        line(f'M{a} -20V26', 5, BRASS[1])
    solid(ell(27, -12, 20), PAPER[0], 5, edge=.5)
    line('M27 -12L37 -22', 4, RED[1])
    for a in (15, 39):
        solid(ell(a, 26, 9), soft(BRASS), 4, edge=.3)


def i_gear():
    d = ''
    for i in range(8):
        a = math.pi * i / 4
        for k, (rr, da) in enumerate(((34, -.26), (47, -.17), (47, .17), (34, .26))):
            d += f'{"M" if not d else "L"}{math.cos(a + da) * rr:.1f} {math.sin(a + da) * rr:.1f}'
    path(d + 'Z', soft(BRASS), stroke=INK, stroke_width=6, stroke_linejoin='round')
    path(ell(0, 0, 25), stroke='#FFF3CC', stroke_width=4, opacity=.7)
    path(ell(0, 0, 14), TEAL[2], stroke=INK, stroke_width=5)


def i_bell():
    line('M0 -36V-46', 9)
    solid(ell(0, -48, 9, 7), soft(BRASS), 5, edge=.3)
    solid('M-48 22C-48 -58 48 -58 48 22Z', tone(BRASS), 6)
    line('M-32 8C-30 -18 -20 -28 -8 -32', 7, '#FFF8E0', .9)
    solid(box(-58, 20, 116, 20, 9), soft(OAK), 6, edge=.6)


def i_back():
    d = 'M-46 0L-4 -40V-17H22C52 -17 52 38 20 38H-2V18H16C26 18 26 9 16 9H-4V34L-4 40Z'
    path(d, soft(PAPER), stroke=INK, stroke_width=7, stroke_linejoin='round')


def i_next():
    path('M-20 -36L34 0L-20 36Z', soft(PAPER), stroke=INK, stroke_width=8, stroke_linejoin='round')


def i_flame():
    path('M0 -46C26 -18 34 0 30 18C26 40 -26 40 -30 18C-32 2 -14 -6 0 -46Z', soft(('#FFF3CC', '#FF9E4A')), stroke=INK,
         stroke_width=8)
    path('M2 -8C14 6 16 14 12 22C8 30 -10 30 -12 20C-12 10 0 8 2 -8Z', '#FFF6D8')


def token(cx, cy, r=30):
    """Points: an octagonal brass cloakroom token with one lit window."""
    p = [(cx + r * math.cos(math.pi * (i + .5) / 4), cy + r * math.sin(math.pi * (i + .5) / 4)) for i in range(8)]
    path(poly(p, 4, 0, 0), BRASS[2], stroke=INK, stroke_width=5, transform='translate(0 5)')
    solid(poly(p, 4, 0, 0), tone(BRASS), 5, edge=.5)
    k = r / 30
    path(f'M{cx - 11 * k} {cy + 14 * k}V{cy - 4 * k}Q{cx} {cy - 22 * k} {cx + 11 * k} {cy - 4 * k}V{cy + 14 * k}Z',
         '#FFF3C4', stroke=INK, stroke_width=4)
    line(f'M{cx} {cy - 11 * k}V{cy + 13 * k}M{cx - 10 * k} {cy + 1}H{cx + 10 * k}', 3)


# items for the tray
def t_key():
    with at(0, 0, 1, 38):
        path(ell(0, -32, 19), stroke=INK, stroke_width=24)
        path(ell(0, -32, 19), stroke=BRASS[1], stroke_width=12)
        solid(box(-7, -12, 14, 68, 4), soft(BRASS), 5, edge=.3)
        solid(box(4, 30, 22, 12, 3), soft(BRASS), 5, edge=.3)
        solid(box(4, 46, 16, 11, 3), soft(BRASS), 5, edge=.3)
        path(ell(-3, -36, 19), stroke='#FFF3CC', stroke_width=3, opacity=.8, stroke_dasharray='26 100')


def t_note():
    with at(0, 0, 1, -8):
        solid('M-38 -46L36 -48L38 10L24 16L30 28L12 32L16 46L-36 48Z', soft(PAPER), 5)
        for a, b in ((-24, 24), (-10, 26), (4, 12), (18, 2)):
            line(f'M-24 {a}H{b}', 5, INK_SOFT, .8)


def t_oil():
    line('M18 -14L52 -44', 13)
    line('M18 -14L52 -44', 5, BRASS[1])
    path('M-26 6C-58 -6 -58 34 -28 34', stroke=INK, stroke_width=14)
    path('M-26 6C-58 -6 -58 34 -28 34', stroke=RED[1], stroke_width=6)
    solid('M-32 46L-22 -6Q0 -30 22 -6L32 46Z', soft(RED), 6)
    solid(box(-12, -34, 24, 16, 5), soft(BRASS), 5, edge=.4)


def t_cup():
    path(ell(38, 2, 15), stroke=INK, stroke_width=18)
    path(ell(38, 2, 15), stroke=PAPER[1], stroke_width=8)
    solid('M-42 -28H36Q36 40 6 42H-12Q-42 40 -42 -28Z', soft(PAPER), 6)
    solid(ell(-3, -28, 39, 11), '#8A5A60', 5, edge=.4)
    line('M-38 0Q-3 14 33 0', 7, TEAL[1])


def t_candle():
    solid(box(-14, -40, 28, 80, 5), soft(PAPER), 5)
    line('M0 -42V-54', 5)


# ------------------------------------------------------------------ compound parts
def proof_icon(kind, cx, cy):
    solid(ell(cx, cy, 27), PAPER[0], 5, edge=.4)
    if kind == 'paper':
        path(f'M{cx - 11} {cy - 15}H{cx + 5}L{cx + 12} {cy - 7}V{cy + 15}H{cx - 11}Z', 'none', stroke=INK, stroke_width=4,
             stroke_linejoin='round')
        line(f'M{cx - 4} {cy - 1}H{cx + 6}M{cx - 4} {cy + 7}H{cx + 6}', 3)
    elif kind == 'meter':
        line(f'M{cx - 16} {cy + 9}A16 16 0 0 1 {cx + 16} {cy + 9}M{cx} {cy + 9}L{cx + 9} {cy - 8}', 5)
    else:
        path(ell(cx, cy, 7), stroke=INK, stroke_width=4)
        for i in range(8):
            a = math.pi * i / 4
            line(f'M{cx + 13 * math.cos(a):.1f} {cy + 13 * math.sin(a):.1f}L{cx + 18 * math.cos(a):.1f} {cy + 18 * math.sin(a):.1f}', 4)


def clue_card(x, y, kind, tab, name, picture, rot=0, stamp=None):
    """300 x 430 index card: colour tab with proof icon, punched hole, mounted picture, name in two lines."""
    w, h = 300, 430
    with at(x + w / 2, y + h / 2, 1, rot):
        with at(-w / 2, -h / 2):
            d = plate(150, -30, 126, 70, 10)
            drop(d, 6, 10, 7, .4)
            solid(box(168, -32, 108, 80, 14, 0, 0), soft(tab), 6)
            paper(0, 0, w, h, 14, deckle=False)
            proof_icon(kind, 222, 0)
            el('circle', cx=38, cy=34, r=12, fill=SHADOW, opacity=.75, stroke=INK, stroke_width=4)
            line('M88 34H176', 4, tab[1], .9)
            d = box(24, 62, w - 48, 208, 6)
            path(d, '#FFFFFF', stroke=INK, stroke_width=5)
            with clip(d):
                picture()
                path(d, stroke=SHADOW, stroke_width=14, opacity=.35, style=MULT, transform='translate(4 5)')
            path(d, stroke=INK, stroke_width=5)
            line('M26 338H274M26 394H274', 3, '#7FA9C0', .55)
            for i, s in enumerate(name):
                text(w / 2, 328 + i * 54, s, 42, anchor='middle', weight=700)
            if stamp:
                stamp()


def p_page():
    el('rect', x=24, y=62, width=252, height=208, fill=TEAL[0])
    solid(poly([(46, 92), (148, 102), (148, 262), (40, 250)], 5), soft(PAPER), 5)
    solid(poly([(152, 102), (258, 90), (264, 248), (152, 262)], 5), soft(PAPER), 5)
    for q in range(5):
        line(f'M60 {124 + q * 22}L132 {128 + q * 22}', 5, INK_SOFT, .75)
        if q < 3:
            line(f'M168 {128 + q * 22}L242 {122 + q * 22}', 5, INK_SOFT, .75)
    path('M164 206C178 184 236 190 246 208S228 246 200 240S158 226 164 206Z', '#B98A5C', opacity=.6)


def p_strip():
    el('rect', x=24, y=62, width=252, height=208, fill=PLUM[1])
    specks(24, 62, 252, 208, 40, '#2B1636', .25)
    solid(box(34, 104, 232, 122, 4), soft(PAPER), 5)
    for a in range(48, 262, 22):
        line(f'M{a} 112V218', 2, '#E0A878', .8)
    line('M44 204C60 204 62 132 86 132S110 204 128 204H150C168 204 170 132 194 132S218 204 236 204H258', 8, RED[1])


def p_print():
    el('rect', x=24, y=62, width=252, height=208, fill='#3B2A78')
    el('ellipse', cx=150, cy=168, rx=120, ry=100, fill=rad(((0, '#7B4BD0', 1), (1, '#3B2A78', 0))))
    with at(148, 178, 1.0, -12):
        for fx, fy, fr, fl in ((-44, -34, -18, 44), (-16, -52, -5, 54), (12, -52, 6, 54), (38, -36, 17, 42)):
            with at(fx, fy, 1, fr):
                path(box(-10, -fl / 2, 20, fl, 10, 0, 0), VIOLET[0], stroke='#F3E2FF', stroke_width=3)
        path('M-44 0C-30 -14 30 -14 44 0C48 40 24 62 0 62S-46 40 -44 0Z', VIOLET[0], stroke='#F3E2FF', stroke_width=3)
        with at(64, 14, 1, 48):
            path(box(-11, -26, 22, 50, 11, 0, 0), VIOLET[0], stroke='#F3E2FF', stroke_width=3)
        for q in range(-30, 34, 12):
            line(f'M{q} 0L{q - 14} 48', 3, VIOLET[2], .8)


def s_match():
    """Pressed ink stamp MATCH: two closed rings, slightly turned, uneven ink."""
    with at(148, 204, .9, -12):
        with g(opacity=.94):
            path(box(-134, -50, 268, 100, 14, 2, 3), PAPER[0], opacity=.86)
            path(box(-134, -50, 268, 100, 14, 2, 3), stroke='#A63327', stroke_width=9)
            path(box(-122, -39, 244, 78, 8, 1, 2), stroke='#A63327', stroke_width=3)
            path(ell(-88, 0, 19), stroke='#A63327', stroke_width=7)
            path(ell(-64, 0, 19), stroke='#A63327', stroke_width=7)
            title(42, 15, 'MATCH', 42, '#A63327')
        specks(-134, -50, 268, 100, 70, PAPER[0], .7, (1, 3))


def tool_button(x, y, icon, active=False, size=150):
    """A leather pocket. The tool itself lies in it. Active: brass frame, lamp light, tool lifted."""
    if active:
        el('rect', x=x - 10, y=y - 10, width=size + 20, height=size + 20, rx=36, fill='#FFE09A', opacity=1, filter=blur(16))
    d = box(x + 3, y + 3, size - 6, size - 12, 24, 1, 2)
    path(box(x + 3, y + 12, size - 6, size - 12, 24, 0, 0), BRASS[2] if active else LEATHER[2], stroke=INK, stroke_width=6)
    solid(d, tone(BRASS) if active else soft(LEATHER), 6)
    inner = box(x + 17, y + 16, size - 34, size - 40, 16, 0, 1)
    path(inner, lin(((0, '#FFF9E2'), (1, '#FFD27A'))) if active else lin(((0, '#5B4A86'), (1, '#8F7BB5'))), stroke=INK,
         stroke_width=5)
    with clip(inner):
        path(inner, stroke=SHADOW, stroke_width=16, opacity=.5, style=MULT, transform='translate(3 5)')
    with at(x + size / 2 + 5, y + size / 2 + 6, .88):
        el('ellipse', cx=2, cy=48, rx=46, ry=12, fill=INK, opacity=.5, filter=blur(5))
    with at(x + size / 2, y + size / 2 - (10 if active else 2), .92 if active else .82):
        icon()


def slot(x, y, item, selected=False, w=150, h=150):
    """Felt pocket in the tray. 150 x 150 touch, 134 visible."""
    d = box(x + 8, y + 8, w - 16, h - 16, 18, 0, 1.5)
    path(d, lin(((0, '#4A3B74'), (.3, '#65528F'), (1, '#8F7BB5'))), stroke=INK, stroke_width=5)
    with clip(d):
        path(d, stroke='#1E1633', stroke_width=16, opacity=.5, transform='translate(3 6)')
        path(d, stroke='#B9A5DC', stroke_width=5, opacity=.45, transform='translate(-3 -4)')
    if selected:
        path(d, stroke=GLOW, stroke_width=20, opacity=.55, filter=blur(7))
        path(d, stroke=INK, stroke_width=16)
        path(d, stroke=BRASS[1], stroke_width=8)
    el('ellipse', cx=x + w / 2 + 4, cy=y + h * .76, rx=44, ry=10, fill=INK, opacity=.5, filter=blur(5))
    with at(x + w / 2, y + h / 2 - (12 if selected else 0), 1.08 if selected else .98):
        item()


def bell_marks(x, y, k, on=True):
    for i in range(k):
        with at(x + i * 56, y, .44):
            i_bell()


# ------------------------------------------------------------------ stand-in background
def background():
    el('rect', width=W, height=H, fill=lin(((0, '#A9CBC2'), (1, '#7FA5A6'))))
    for x in range(0, W, 120):
        el('rect', x=x, y=0, width=56, height=800, fill='#C4DDD5', opacity=.35)
    with g(filter=blur(12)):
        el('rect', x=0, y=800, width=W, height=280, fill=lin(((0, '#A8705A'), (1, '#D29B68'))))
        el('rect', x=150, y=190, width=350, height=650, fill='#7E4A48')
        for i, c in enumerate((TEAL[0], RED[0], BRASS[1], LEAF[1], PLUM[0], TEAL[1])):
            el('rect', x=190 + i * 46, y=260 + (i % 3) * 16, width=36, height=120, fill=c)
            el('rect', x=200 + i * 44, y=470 + (i % 2) * 18, width=34, height=120, fill=c)
        el('rect', x=720, y=90, width=430, height=450, fill='#F6E7C8')
        el('rect', x=745, y=115, width=380, height=400, fill=lin(((0, '#6B70B8'), (1, '#F2B59A'))))
        el('rect', x=640, y=90, width=130, height=480, fill='#A85F76')
        el('rect', x=1100, y=90, width=130, height=480, fill='#A85F76')
        el('rect', x=640, y=650, width=1240, height=250, fill='#97523F')
        el('rect', x=1930, y=170, width=330, height=670, fill='#8E4B3C')
        el('rect', x=1980, y=230, width=230, height=230, fill='#FFDFA0')
        el('ellipse', cx=1200, cy=990, rx=520, ry=90, fill='#4B8794')
    el('ellipse', cx=1500, cy=430, rx=560, ry=430, fill=rad(((0, GLOW, .7), (1, GLOW, 0))))
    el('rect', width=W, height=H, fill=rad(((0, SHADOW, 0), (.7, SHADOW, .05), (1, SHADOW, .5)), .5, .5, .72))


# ------------------------------------------------------------------ the sheet
def goal_ribbon():
    x, y, w = 700, 34, 860
    drop(f'M{x} {y}H{x + w}V{y + 100}H{x}Z', 6, 16, 10, .55)
    for s in (-1, 1):
        ex = x if s < 0 else x + w
        solid(f'M{ex - s * 40} {y + 24}L{ex + s * 66} {y + 28}L{ex + s * 40} {y + 72}L{ex + s * 66} {y + 118}L{ex - s * 40} {y + 112}Z',
              soft((RED[1], '#94303A', RED[2])), 6)
        path(f'M{ex} {y + 96}L{ex - s * 40} {y + 112}V{y + 96}Z', '#4A1A30', stroke=INK, stroke_width=5, stroke_linejoin='round')
    d = f'M{x} {y + 4}Q{x + w / 2} {y - 10} {x + w} {y + 4}V{y + 98}Q{x + w / 2} {y + 84} {x} {y + 98}Z'
    def folds():
        for q in range(16):
            a = x + 20 + q * 54 + R.uniform(-12, 12)
            line(f'M{a:.0f} {y}q{R.uniform(-9, 9):.0f} 50 {R.uniform(-5, 5):.0f} 100', R.choice((5, 9, 14)),
                 '#FFD0B0' if q % 3 == 0 else RED[2], .13)
        el('rect', x=x, y=y, width=70, height=110, fill=lin(((0, RED[2], .6), (1, RED[2], 0)), 0, 0, 1, 0))
        el('rect', x=x + w - 70, y=y, width=70, height=110, fill=lin(((0, RED[2], 0), (1, RED[2], .6)), 0, 0, 1, 0))
    solid(d, soft(RED), 6, hi=.35, tex=folds)
    stitch(f'M{x + 16} {y + 17}Q{x + w / 2} {y + 4} {x + w - 16} {y + 17}', '#FFD9A0', 3)
    stitch(f'M{x + 16} {y + 83}Q{x + w / 2} {y + 70} {x + w - 16} {y + 83}', '#FFD9A0', 3)
    text(x + w / 2, y + 60, 'Find out who worked here', 48, CREAM, anchor='middle', weight=700)


def points():
    x, y, w, h = 1796, 40, 300, 96
    d = plate(x, y, w, h, 16)
    drop(d, 6, 14, 9, .6)
    path(plate(x, y + 9, w, h, 16), LEATHER[2], stroke=INK, stroke_width=6)
    solid(d, soft(LEATHER), 6)
    stitch(plate(x + 12, y + 12, w - 24, h - 24, 12), w=3)
    token(x + 60, y + 46, 38)
    engraved(x + 188, y + 66, '1,240', 54, CREAM, INK)


def left_column():
    x = 138
    disc(x + 75, 135, 72, TEAL, i_book, .82)
    disc(x + 75, 305, 72, TEAL, i_map, .82)
    leather(316, 208, 186, 530, 34)
    path('M322 446L286 475L322 504Z', LEATHER[1], stroke=INK, stroke_width=6, stroke_linejoin='round')
    el('rect', x=318, y=452, width=14, height=46, fill=LEATHER[1])
    tool_button(334, 236, i_emf, True)
    tool_button(334, 398, i_uv)
    tool_button(334, 560, i_radio)
    disc(x + 75, 475, 72, TEAL, i_case, .82)
    tool_button(x, 570, i_emf)
    disc(x + 75, 815, 72, TEAL, i_back, .9)


def right_column():
    x = 2190
    disc(x + 75, 107, 70, TEAL, i_gear, .9)
    leather(x - 16, 198, 182, 684, 30, st=False)
    d = f'M{x - 4} 210H{x + 154}V870H{x - 4}Z'
    with clip(d):
        for i, it in enumerate((t_key, t_note, t_oil, t_cup, t_candle)):
            if i != 1:
                slot(x, 212 + i * 150, it)
        slot(x, 212 + 150, t_note, True)
        el('rect', x=x - 4, y=800, width=160, height=72, fill=lin(((0, LEATHER[2], 0), (1, LEATHER[2], .85))))
    for a, b in ((x - 6, 208), (x + 156, 208), (x - 6, 872), (x + 156, 872)):
        s, q = (1 if a < x + 50 else -1), (1 if b < 500 else -1)
        solid(f'M{a - 12 * s} {b - 12 * q}H{a + 34 * s}Q{a + 24 * s} {b + 24 * q} {a - 12 * s} {b + 34 * q}Z', soft(BRASS), 5, edge=.5)
        el('circle', cx=a + 2 * s, cy=b + 2 * q, r=4, fill=INK)
    path(f'M{x + 52} 846h46l-23 24Z', soft(BRASS), stroke=INK, stroke_width=5, stroke_linejoin='round')
    disc(x + 75, 973, 74, RED, i_bell, .86)
    # free level mark on the hint button
    d = plate(x - 52, 1004, 124, 56, 10)
    path(d, PAPER[0], stroke=INK, stroke_width=5)
    text(x + 10, 1046, 'Free', 40, anchor='middle', weight=700)


def pickup():
    x, y, w, h = 556, 640, 880, 104
    d = plate(x, y, w, h, 16)
    drop(d, 6, 14, 9, .55)
    path(plate(x, y + 9, w, h, 16), TEAL[2], stroke=INK, stroke_width=6)
    solid(d, soft(TEAL), 6)
    path(plate(x + 13, y + 12, w - 26, h - 24, 12), stroke=CREAM, stroke_width=3, opacity=.9)
    solid(ell(x + 84, y + 50, 62), rad(((0, '#FFF3C4'), (1, GLOW))), 6)
    with at(x + 84, y + 50, .86):
        t_key()
    text(x + 172, y + 68, 'New item:', 44, '#FFDD8A', weight=700)
    title(x + 392, y + 68, 'Small brass key', 50, CREAM, 'start')


def portrait(cx, cy):
    """Nora: a triangle on top of a square. Round glasses, scarf over the mouth, pencil in the hair."""
    d = ell(cx, cy, 118, 128)
    drop(d, 6, 14, 10, .6)
    path(ell(cx, cy + 9, 118, 128), BRASS[2], stroke=INK, stroke_width=6)
    path(d, tone(BRASS), stroke=INK, stroke_width=6)
    e = ell(cx, cy, 98, 108)
    path(e, lin(((0, '#F3C98A'), (1, '#8DB5AE'))), stroke=INK, stroke_width=5)
    with clip(e):
        solid(poly([(cx - 100, cy + 130), (cx - 86, cy + 66), (cx + 86, cy + 66), (cx + 100, cy + 130)], 16), soft(PLUM), 6)
        hair = ('#80588A', '#583A6C', '#38264E')
        solid(f'M{cx} {cy - 92}C{cx + 58} {cy - 92} {cx + 66} {cy - 40} {cx + 90} {cy + 46}L{cx + 84} {cy + 56}'
              f'H{cx - 84}L{cx - 90} {cy + 46}C{cx - 66} {cy - 40} {cx - 58} {cy - 92} {cx} {cy - 92}Z', soft(hair), 6)
        for s in (-1, 1):
            line(f'M{cx + 62 * s} {cy - 8}Q{cx + 66 * s} {cy + 20} {cx + 74 * s} {cy + 44}', 4, hair[2], .8)
        solid(ell(cx, cy + 10, 53, 56), soft(('#F7CBA4', '#E3A882')), 5, edge=.7)
        # fringe: same mass as the hair, so only its cut edge gets a line
        path(f'M{cx - 62} {cy + 20}Q{cx - 64} {cy - 60} {cx} {cy - 62}Q{cx + 64} {cy - 60} {cx + 62} {cy + 20}'
             f'L{cx + 46} {cy - 14}L{cx - 46} {cy - 12}Z', hair[1])
        line(f'M{cx - 56} {cy + 22}L{cx - 47} {cy - 12}L{cx - 24} {cy - 15}L{cx - 20} {cy - 10}L{cx + 6} {cy - 15}'
             f'L{cx + 10} {cy - 10}L{cx + 47} {cy - 14}L{cx + 56} {cy + 22}', 5)
        for q, t in ((-34, -58), (-14, -70), (8, -74), (30, -66)):
            line(f'M{cx + q * .6} {cy + t}Q{cx + q} {cy - 44} {cx + q * 1.1} {cy - 24}', 4, hair[2], .75)
        line(f'M{cx - 46} {cy - 46}Q{cx - 24} {cy - 60} {cx + 4} {cy - 58}', 9, '#B08BC0', .75)
        for s in (-1, 1):
            path(ell(cx + 25 * s, cy + 12, 20), '#FFFFFF', opacity=.4)
            path(ell(cx + 25 * s, cy + 12, 20), stroke=INK, stroke_width=6)
            el('ellipse', cx=cx + 22 * s, cy=cy + 13, rx=6, ry=9, fill=INK)
            el('circle', cx=cx + 20 * s, cy=cy + 10, r=2.5, fill='#FFFFFF')
            el('ellipse', cx=cx + 37 * s, cy=cy + 38, rx=9, ry=6, fill='#E77F6A', opacity=.5)
        line(f'M{cx - 5} {cy + 10}H{cx + 5}', 5)
        line(f'M{cx - 3} {cy + 26}q-7 11 5 12', 4, INK_SOFT)
        solid(poly([(cx - 72, cy + 54), (cx, cy + 50), (cx + 72, cy + 54), (cx + 78, cy + 92), (cx, cy + 104), (cx - 78, cy + 92)], 18), soft(BRASS), 6)
        for q in (-50, -25, 0, 25, 50):
            line(f'M{cx + q} {cy + 60}q5 16 0 32', 4, BRASS[2], .9)
        line(f'M{cx + 34} {cy - 54}L{cx + 80} {cy - 92}', 15)
        line(f'M{cx + 34} {cy - 54}L{cx + 80} {cy - 92}', 7, '#F0A23F')
    path(e, stroke=INK, stroke_width=5)


def dialogue():
    x, y, w, h = 330, 806, 1146, 240
    paper(x, y, w, h, 18)
    line(f'M{x + 236} {y + 118}H{x + w - 190}M{x + 236} {y + 186}H{x + w - 190}', 3, '#7FA9C0', .5)
    portrait(x + 104, y + 98)
    d = plate(x + 226, y - 44, 330, 82, 15)
    drop(d, 5, 11, 7, .5)
    path(plate(x + 226, y - 36, 330, 82, 15), TEAL[2], stroke=INK, stroke_width=6)
    solid(d, soft(TEAL), 6)
    path(plate(x + 237, y - 33, 308, 60, 11), stroke=CREAM, stroke_width=3)
    screw(x + 260, y - 3, 7)
    screw(x + 522, y - 3, 7, -40)
    title(x + 391, y + 14, 'Nora Quill', 46, CREAM)
    text(x + 240, y + 106, 'She wore this apron every day.', 48)
    text(x + 240, y + 174, 'So why is it silent?', 48)
    disc(x + w - 92, y + 140, 68, BRASS, i_next, .85, rim=False)


def popup():
    x, y, w, h = 1540, 200, 540, 506
    leather(x - 14, y - 10, w + 28, h + 22, 34)
    paper(x + 14, y + 52, w - 28, h - 84, 14)
    d = plate(x + 96, y - 44, 348, 96, 18)
    drop(d, 5, 11, 7, .5)
    path(plate(x + 96, y - 35, 348, 96, 18), RED[2], stroke=INK, stroke_width=6)
    solid(d, soft(RED), 6)
    path(plate(x + 108, y - 32, 324, 72, 13), stroke=CREAM, stroke_width=3)
    title(x + 270, y + 23, 'Ring for help', 46, CREAM)
    rows = (('Nudge', 1, None), ('Rule', 2, '30'), ('Answer', 3, '80'))
    for i, (s, k, price) in enumerate(rows):
        yy = y + 70 + i * 130
        if i:
            line(f'M{x + 38} {yy - 4}H{x + w - 38}', 4, '#C79E78', .8, stroke_dasharray='2 13')
        with g(opacity=1 if i < 2 else .8):
            bell_marks(x + 66, yy + 38, k)
            text(x + 42, yy + 104, s, 46, weight=700)
        bx, bw = x + w - 252, 208
        if i == 0:
            with at(x + w - 146, yy + 62, 1, -7):
                path(box(-88, -34, 176, 68, 10), stroke='#2E6673', stroke_width=7)
                title(0, 16, 'OPEN', 46, '#2E6673')
        elif i == 1:
            drop(plate(bx, yy + 12, bw, 100, 14), 4, 10, 6, .5)
            path(plate(bx, yy + 20, bw, 100, 14), BRASS[2], stroke=INK, stroke_width=6)
            solid(plate(bx, yy + 8, bw, 98, 14), soft(BRASS), 6)
            token(bx + 62, yy + 57, 30)
            engraved(bx + 136, yy + 76, price, 56, INK, '#FFE9B0')
        else:
            path(plate(bx, yy + 14, bw, 98, 14), DIM, stroke=INK_SOFT, stroke_width=5)
            path(f'M{bx + 46} {yy + 58}V{yy + 46}a16 16 0 0 1 32 0V{yy + 58}', stroke=INK_SOFT, stroke_width=7)
            path(box(bx + 38, yy + 56, 48, 36, 6), INK_SOFT)
            title(bx + 138, yy + 81, price, 56, INK_SOFT)
    disc(x + w - 8, y + 14, 50, TEAL, lambda: (line('M-24 -24L24 24M24 -24L-24 24', 22), line('M-24 -24L24 24M24 -24L-24 24', 11, CREAM)), .8)


def sheet():
    background()
    goal_ribbon()
    points()
    clue_card(536, 180, 'paper', TEAL, ('Day book', '28 June 1968'), p_page, -2)
    clue_card(852, 172, 'meter', BRASS, ('Desk lamp:', 'misses it'), p_strip, .8, s_match)
    clue_card(1168, 180, 'light', VIOLET, ('Hand on the', 'oven door'), p_print, 2.2)
    left_column()
    right_column()
    pickup()
    dialogue()
    popup()
    enamel_button(1540, 744, 540, 160, BRASS, 'Light it', 70, i_flame)
    enamel_button(1590, 924, 440, 130, TEAL, 'Not yet', 54)


def main():
    sheet()
    svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">'
           f'<defs>{"".join(defs)}</defs>\n' + '\n'.join(body) + '</svg>')
    ET.fromstring(svg)
    OUT.write_text(svg, encoding='utf-8')
    print(OUT, len(svg) // 1024, 'KB')


if __name__ == '__main__':
    main()
