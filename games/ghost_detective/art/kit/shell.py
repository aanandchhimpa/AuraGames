"""Room shell: wall with wallpaper, wainscot, floor boards, side walls, rug."""
import math

from .draw import *


def wall():
    el('rect', x=0, y=0, width=W, height=H, fill=lin(((0, '#A9CCC3'), (.5, WALL[1]), (1, '#86AEAC'))))
    # wallpaper: broad stripes with our own motif (a moth over a sprig), 5-7 L* contrast
    leaf = 'M0 0C10 -8 20 -9 28 -2C20 6 10 8 0 0Z'
    motif = lambda ox, oy: (
        f'<g transform="translate({ox} {oy})" fill="#CBE3D6" opacity=".62">'
        '<path d="M0 -14C-10 -32 -30 -34 -34 -22C-36 -10 -20 -4 -3 -6C-16 0 -20 12 -12 16C-5 18 -1 8 0 -2'
        'C1 8 5 18 12 16C20 12 16 0 3 -6C20 -4 36 -10 34 -22C30 -34 10 -32 0 -14Z"/>'
        '<path d="M-1.5 20L1.5 20L1 72L-1 72Z"/>'
        + ''.join(f'<path d="{leaf}" transform="translate(0 {yy}) rotate({a}) scale({s})"/>'
                  for yy, a, s in ((36, -32, .8), (36, 212, .8), (52, -26, 1), (52, 206, 1), (70, -20, .8), (70, 200, .8)))
        + '</g>')
    defs.append('<pattern id="wp" width="144" height="230" patternUnits="userSpaceOnUse">'
                '<rect width="72" height="230" fill="#7FAAA6" opacity=".32"/>'
                '<rect x="4" width="3" height="230" fill="#D8EADF" opacity=".4"/>'
                '<rect x="65" width="3" height="230" fill="#D8EADF" opacity=".4"/>'
                + motif(36, 60) + motif(108, 175) + '</pattern>')
    el('rect', x=0, y=0, width=W, height=590, fill='url(#wp)')
    # soft uneven paint
    for _ in range(26):
        el('ellipse', cx=R.uniform(0, W), cy=R.uniform(40, 580), rx=R.uniform(90, 260), ry=R.uniform(50, 130),
           fill=R.choice(('#E4F2E4', SHADOW, '#FFE2B8')), opacity=R.uniform(.05, .10), filter=blur(40))
    # shade under the ceiling
    el('rect', x=0, y=0, width=W, height=190, fill=lin(((0, SHADOW, .32), (1, SHADOW, 0))), style=MULT)


def wainscot():
    y0 = 590
    el('rect', x=0, y=y0, width=W, height=WALL_BOTTOM - y0, fill=lin(((0, WAINS[0]), (1, WAINS[1]))))
    x = 76
    while x < W - 80:
        d = box(x, y0 + 38, 148, 128, 6)
        path(d, lin(((0, WAINS[1]), (1, WAINS[0])), 0, 0, .3, 1))
        with clip(d):
            path(d, stroke=SHADOW, stroke_width=14, opacity=.4, style=MULT, transform='translate(3 4)')
            path(d, stroke='#DDF0E6', stroke_width=6, opacity=.5, transform='translate(-3 -3)')
        path(d, stroke='#3D4E70', stroke_width=3)
        x += 176
    # dado rail and skirting
    el('rect', x=0, y=y0 + 16, width=W, height=26, fill=SHADOW, opacity=.4, filter=blur(7), style=MULT)
    for y, h in ((y0 - 14, 28), (WALL_BOTTOM - 42, 46)):
        d = box(-20, y, W + 40, h, 4)
        solid(d, lin(((0, CREAM[0]), (.4, CREAM[1]), (1, CREAM[2]))), 4, lo=.2)
        line(f'M-10 {y + h * .62:.0f}L{W + 10} {y + h * .62 + 1:.0f}', 2.5, INK_SOFT, .5)


def mouse_hole(x, y=WALL_BOTTOM + 2, s=1.0):
    with at(x, y, s):
        path('M-24 0C-26 -44 26 -46 24 0Z', lin(((0, INK), (1, '#5A3A5C'))), stroke=INK, stroke_width=4)
        el('circle', cx=-6, cy=-14, r=3, fill='#FFF3DC')
        el('circle', cx=7, cy=-14, r=3, fill='#FFF3DC')
        path('M34 4L58 -8L56 6Z', BRASS[0], stroke=INK, stroke_width=3, stroke_linejoin='round')


def floor():
    y0 = WALL_BOTTOM
    el('rect', x=0, y=y0, width=W, height=H - y0, fill=FLOOR[1])
    k0 = (y0 - VP[1]) / (H - VP[1])
    xs, x = [], -760.0
    while x < W + 760:
        xs.append(x)
        x += R.uniform(118, 142)
    for a, b in zip(xs, xs[1:]):
        ta, tb = VP[0] + (a - VP[0]) * k0, VP[0] + (b - VP[0]) * k0
        d = f'M{ta:.1f} {y0}L{tb:.1f} {y0}L{b:.1f} {H}L{a:.1f} {H}Z'
        c = R.choice(('#D9A370', '#CF9764', '#C88D5D', '#DDAA78', '#C58A60'))
        path(d, c)
        for _ in range(5):                       # grain follows perspective
            u = R.uniform(.1, .9)
            v0 = R.uniform(0, .6)
            v1 = v0 + R.uniform(.2, .4)
            q = lambda u, v: ((ta + (tb - ta) * u) * (1 - v) + (a + (b - a) * u) * v, y0 + (H - y0) * v)
            p1, p2, pm = q(u, v0), q(u, v1), q(u + R.uniform(-.06, .06), (v0 + v1) / 2)
            line(f'M{p1[0]:.0f} {p1[1]:.0f}Q{pm[0]:.0f} {pm[1]:.0f} {p2[0]:.0f} {p2[1]:.0f}', R.choice((1.5, 2.5)),
                 R.choice(('#8A5A60', '#8A5A60', '#FFE0B0')), .38)
        line(f'M{ta + 3:.1f} {y0}L{a + 5:.1f} {H}', 3, '#FFE3B5', .4)
        line(f'M{ta:.1f} {y0}L{a:.1f} {H}', 3.5, '#6E4058', .8)
        v = R.choice((.18, .3, .45, .62, .8))
        p1, p2 = q(0, v), q(1, v)
        line(f'M{p1[0]:.0f} {p1[1]:.0f}L{p2[0]:.0f} {p2[1]:.0f}', 3, '#6E4058', .75)
        for u in (.2, .8):
            p = q(u, v + .035)
            el('circle', cx=p[0], cy=p[1], r=2.5, fill='#6E4058', opacity=.7)
    el('rect', x=0, y=y0, width=W, height=70, fill=lin(((0, SHADOW, .55), (1, SHADOW, 0))), style=MULT)
    line(f'M0 {y0 + 3}L{W} {y0 + 3}', 5)


def side_walls_and_ceiling():
    """Thin perspective returns so the picture reads as a stage box."""
    cx, cy = 46, 40
    path(f'M0 0L{W} 0L{W - cx} {cy}L{cx} {cy}Z', lin(((0, '#C9B4B4'), (1, '#EBD9C2'))), stroke=INK, stroke_width=4)
    for sx, sign in ((0, 1), (W, -1)):
        q = lambda a: sx + sign * a
        path(f'M{q(0)} 0L{q(cx)} {cy}L{q(cx)} {WALL_BOTTOM}L{q(0)} {WALL_BOTTOM + 22}Z', '#6F97A0' if sign > 0 else '#5F8296',
             stroke=INK, stroke_width=4, stroke_linejoin='round')
        path(f'M{q(0)} 582L{q(cx)} 576L{q(cx)} 604L{q(0)} 612Z', CREAM[2], stroke=INK, stroke_width=3)
        path(f'M{q(0)} {WALL_BOTTOM - 30}L{q(cx)} {WALL_BOTTOM - 42}L{q(cx)} {WALL_BOTTOM}L{q(0)} {WALL_BOTTOM + 24}Z', CREAM[2],
             stroke=INK, stroke_width=3)
    el('rect', x=cx, y=66, width=W - 2 * cx, height=26, fill=SHADOW, opacity=.4, filter=blur(8), style=MULT)
    d = box(cx, 38, W - 2 * cx, 34, 4)
    solid(d, lin(((0, CREAM[0]), (.4, CREAM[1]), (1, CREAM[2]))), 5)
    line(f'M{cx} 58L{W - cx} 58', 2.5, INK_SOFT, .5)


def rug(x, y, s=1.0):
    """Woven oval rug lying in perspective."""
    with at(x, y, s):
        el('ellipse', cx=10, cy=12, rx=500, ry=92, fill=SHADOW, opacity=.5, filter=blur(8), style=MULT)
        for i in range(120):                     # fringe
            a = i / 120 * math.tau
            c, sn = math.cos(a), math.sin(a)
            line(f'M{486 * c:.0f} {84 * sn:.0f}L{(503 + R.uniform(-3, 5)) * c:.0f} {(93 + R.uniform(-2, 2)) * sn:.0f}', 6, INK_SOFT)
            line(f'M{486 * c:.0f} {84 * sn:.0f}L{501 * c:.0f} {92 * sn:.0f}', 3.5, CREAM[1])
        rings = ((488, 86, TEAL[2]), (462, 80, '#F0D9B0'), (440, 75.5, TEAL[1]), (330, 56, '#D9A24A'), (314, 53, TEAL[2]), (296, 50, '#4C8590'))
        for rx, ry, c in rings:
            el('ellipse', cx=0, cy=0, rx=rx, ry=ry, fill=c, stroke=INK, stroke_width=5 if rx == 488 else 2.5)
        for i in range(28):                      # diamonds round the band
            a = i / 28 * math.tau
            cx, cy, k = 385 * math.cos(a), 65.5 * math.sin(a), 1
            path(f'M{cx - 17:.0f} {cy:.0f}L{cx:.0f} {cy - 7:.0f}L{cx + 17:.0f} {cy:.0f}L{cx:.0f} {cy + 7:.0f}Z',
                 '#F0D9B0' if i % 2 else '#C9808A', stroke=INK, stroke_width=1.5)
        with g(transform='scale(1 .17)'):         # centre rosette, drawn round then flattened
            for i in range(12):
                big = i % 2 == 0
                L_ = 232 if big else 170
                path(f'M0 0C{L_ * .35:.0f} -46 {L_ * .8:.0f} -40 {L_} 0C{L_ * .8:.0f} 40 {L_ * .35:.0f} 46 0 0Z', '#F0D9B0' if big else '#C9808A',
                     stroke=INK, stroke_width=4, transform=f'rotate({i * 30})')
        el('ellipse', cx=0, cy=0, rx=46, ry=9, fill='#D9A24A', stroke=INK, stroke_width=2)
        with clip(ell(0, 0, 488, 86)):           # weave
            for yy in range(-84, 88, 6):
                line(f'M-490 {yy}Q0 {yy + 3} 490 {yy}', 1.6, INK if yy % 4 else '#FFF6E2', .17, stroke_dasharray='7 5')
