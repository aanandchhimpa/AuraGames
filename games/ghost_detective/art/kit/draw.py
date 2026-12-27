"""Low-level SVG writer and the drawing helpers: gradients, outlines, wood grain, shadows, glints.

Standard library only. One global drawing buffer; begin() empties it, finish() returns the SVG text.
All randomness comes from R. A room reseeds R for each object (reseed / part), so changing one
object never moves a pixel of another one. This is what makes picture patches possible.
"""
import math
import random
import zlib
import xml.etree.ElementTree as ET
from contextlib import contextmanager

from .palette import *

defs, body, _memo = [], [], {}
R = random.Random(7)
_key = ['room']


def begin(seed=7):
    """Empties the drawing buffer. Call before each picture."""
    defs.clear()
    body.clear()
    _memo.clear()
    _key[:] = [seed]
    R.seed(seed)


def reseed(*key):
    """Gives R a fixed start that depends only on the key (room seed + object name)."""
    _key[:] = list(key)
    R.seed(zlib.crc32(repr(key).encode()))


@contextmanager
def part(name):
    """A state-dependent part of an object. Whatever it draws, the parts after it get the same random numbers."""
    base = tuple(_key)
    R.seed(zlib.crc32(repr(base + (name,)).encode()))
    yield
    R.seed(zlib.crc32(repr(base + (name, 'after')).encode()))


def finish(background=None, css=None, check=True):
    """Returns the finished SVG text. background=None leaves the page see-through (for sprites)."""
    bg = f'<rect width="{W}" height="{H}" fill="{background}"/>' if background else ''
    style = f'<style>{css}</style>' if css else ''
    svg = (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}">'
           f'{style}<defs>{"".join(defs)}</defs>\n{bg}<g style="isolation:isolate">\n' + '\n'.join(body) + '\n</g></svg>\n')
    root = ET.fromstring(svg)                                   # well-formed or crash
    if check:
        tags = [e.tag.split('}')[1] for e in root.iter()]
        assert 'text' not in tags, 'text is never part of a picture'
        assert '#000' not in svg, 'pure black is not in the palette'
    return svg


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


def tap(name):
    """Marks the visible body (no shadow) of a tappable object."""
    return g(id='tap_' + name)


def _def(key, make):
    if key not in _memo:
        _memo[key] = f'd{len(_memo)}'
        defs.append(make(_memo[key]))
    return f'url(#{_memo[key]})'


def _stops(stops):
    out = ''
    for s in stops:
        o, c = s[0], s[1]
        a = f' stop-opacity="{s[2]}"' if len(s) > 2 else ''
        out += f'<stop offset="{o}" stop-color="{c}"{a}/>'
    return out


def lin(stops, x1=0, y1=0, x2=0, y2=1):
    return _def(('l', tuple(stops), x1, y1, x2, y2), lambda i:
                f'<linearGradient id="{i}" x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}">{_stops(stops)}</linearGradient>')


def rad(stops, cx=.5, cy=.5, r=.5):
    return _def(('r', tuple(stops), cx, cy, r), lambda i:
                f'<radialGradient id="{i}" cx="{cx}" cy="{cy}" r="{r}">{_stops(stops)}</radialGradient>')


def tone(t, x2=.35, y2=1):
    """Three-tone body gradient, light from top left."""
    return lin(((0, t[0]), (.45, t[1]), (1, t[2])), 0, 0, x2, y2)


def soft(t, x2=.2, y2=1):
    """Gentler gradient: light -> base."""
    return lin(((0, t[0]), (.55, t[1]), (1, t[1])), 0, 0, x2, y2)


def blur(px):
    return _def(('b', px), lambda i: f'<filter id="{i}" x="-60%" y="-60%" width="220%" height="220%">'
                                     f'<feGaussianBlur stdDeviation="{px}"/></filter>')


@contextmanager
def clip(d):
    u = _def(('c', d), lambda i: f'<clipPath id="{i}"><path d="{d}"/></clipPath>')
    with g(clip_path=u):
        yield


MULT = 'mix-blend-mode:multiply'
SCREEN = 'mix-blend-mode:screen'
SOFTL = 'mix-blend-mode:soft-light'

# ------------------------------------------------------------------ shape helpers


def poly(pts, r=8, j=1.6, bow=1.5):
    """Closed polygon with rounded corners, jittered points and slightly bowed edges."""
    p = [(x + R.uniform(-j, j), y + R.uniform(-j, j)) for x, y in pts]
    m = len(p)
    d = ''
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


def box(x, y, w, h, r=8, j=1.6, bow=1.5):
    return poly([(x, y), (x + w, y), (x + w, y + h), (x, y + h)], r, j, bow)


def trap(x0, x1, y0, x2, x3, y1, r=6, j=1.4):
    """Top edge x0..x1 at y0, bottom edge x2..x3 at y1."""
    return poly([(x0, y0), (x1, y0), (x3, y1), (x2, y1)], r, j)


def ell(cx, cy, rx, ry):
    return f'M{cx - rx:.1f} {cy:.1f}A{rx:.1f} {ry:.1f} 0 1 1 {cx + rx:.1f} {cy:.1f}A{rx:.1f} {ry:.1f} 0 1 1 {cx - rx:.1f} {cy:.1f}Z'


def solid(d, fill, sw=6, hi=.4, lo=.3, tex=None, stroke=INK, edge=1.0):
    """The one way to draw a thing: body, texture, lit top-left edge, violet bottom-right edge, plum line."""
    path(d, fill)
    with clip(d):
        if tex:
            tex()
        if lo:
            path(d, stroke=SHADOW, stroke_width=24 * edge, opacity=lo, style=MULT,
                 transform=f'translate({-5 * edge} {-6 * edge})', stroke_linejoin='round')
        if hi:
            path(d, stroke='#FFF1D2', stroke_width=7 * edge, opacity=hi,
                 transform=f'translate({5 * edge} {5 * edge})', stroke_linejoin='round')
    if sw:
        path(d, stroke=stroke, stroke_width=sw, stroke_linejoin='round')


def grain(x, y, w, h, vertical=False, k=None, dark='#4A2340', op=.22):
    """Long wavering grain lines, a few light ones and a knot."""
    def draw():
        L, B = (h, w) if vertical else (w, h)
        cnt = k or max(3, int(B / 9))
        for i in range(cnt):
            b = (i + R.random()) * B / cnt
            a0 = R.uniform(-.1, .35) * L
            a1 = a0 + R.uniform(.35, .9) * L
            w1, w2 = R.uniform(-5, 5), R.uniform(-5, 5)
            pts = [(a0, b), (a0 + (a1 - a0) * .33, b + w1), (a0 + (a1 - a0) * .66, b + w2), (a1, b + R.uniform(-2, 2))]
            if vertical:
                pts = [(q, p) for p, q in pts]
            c = ' '.join(f'{x + px:.0f} {y + py:.0f}' for px, py in pts[1:])
            lite = R.random() < .3
            path(f'M{x + pts[0][0]:.0f} {y + pts[0][1]:.0f}C{c}', stroke='#FFD9A0' if lite else dark,
                 stroke_width=R.choice((1.5, 2, 3)), opacity=op * (.9 if lite else 1), stroke_linecap='round')
    return draw


def wood(d, bb, t=WOOD, sw=6, vertical=False, **kw):
    solid(d, soft(t, .5 if vertical else .15), sw, tex=grain(*bb, vertical), **kw)


def plank(x, y, w, h, t=WOOD, sw=6, r=7, **kw):
    wood(box(x, y, w, h, r), (x, y, w, h), t, sw, vertical=h > w, **kw)


def line(d, w=3, c=INK, op=1, **kw):
    path(d, stroke=c, stroke_width=w, opacity=op, stroke_linecap='round', stroke_linejoin='round', **kw)


def cast(d, dx=26, dy=16, b=9, op=.42):
    """Shadow of a shape on the wall behind it: down and to the right."""
    path(d, SHADOW, opacity=op, filter=blur(b), style=MULT, transform=f'translate({dx} {dy})')


def contact(cx, y, w, h=16, op=.6):
    """Shadow on the ground: wide soft one falling right plus tight dark one."""
    el('ellipse', cx=cx + w * .08, cy=y + h * .35, rx=w * .6, ry=h * 1.35, fill=SHADOW, opacity=op * .55,
       filter=blur(11), style=MULT)
    el('ellipse', cx=cx, cy=y, rx=w * .5, ry=h * .5, fill=INK, opacity=op, filter=blur(4), style=MULT)


def glint(d, w=5, op=.85, c='#FFFFFF'):
    line(d, w, c, op)


def knob(cx, cy, r=10):
    el('ellipse', cx=cx + 4, cy=cy + 6, rx=r * 1.1, ry=r, fill=SHADOW, opacity=.5, filter=blur(3), style=MULT)
    el('circle', cx=cx, cy=cy, r=r, fill=rad(((0, BRASS[0]), (.55, BRASS[1]), (1, BRASS[2])), .35, .3, .8),
       stroke=INK, stroke_width=4)
    el('ellipse', cx=cx - r * .32, cy=cy - r * .38, rx=r * .26, ry=r * .18, fill='#FFFBEA')


def panel(x, y, w, h, t=WOOD, r=8):
    """Recessed panel: dark at top-left lip, light on lower-right lip."""
    d = box(x, y, w, h, r)
    path(d, lin(((0, t[2]), (.25, t[1]), (1, t[1])), 0, 0, .1, 1))
    with clip(d):
        grain(x, y, w, h, h > w)()
        path(d, stroke=SHADOW, stroke_width=16, opacity=.45, style=MULT, transform='translate(3 4)')
        path(d, stroke='#FFD9A8', stroke_width=6, opacity=.45, transform='translate(-3 -3)')
    path(d, stroke=INK, stroke_width=3.5)
