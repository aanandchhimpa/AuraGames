"""Object drawing functions. Each is f(x, y, s): x = centre, y = foot (or centre for wall items), s = scale.

Objects with a state take a keyword (drawer_open, on, key, opened). The state-dependent part sits in
`with part(...)` so the random numbers of the rest of the object stay the same.
"""
import math

from .draw import *


# ================================================================== WALL OBJECTS

def curtain(side, x, top, w, h):
    """side -1 = left curtain, +1 = right curtain; tied back at 62% height."""
    k = side
    X = lambda v: x + k * v
    d = (f'M{X(-w * .62):.0f} {top}L{X(w * .5):.0f} {top}C{X(w * .52):.0f} {top + h * .3:.0f} {X(w * .5):.0f} {top + h * .5:.0f} {X(w * .36):.0f} {top + h * .62:.0f}'
         f'C{X(w * .5):.0f} {top + h * .75:.0f} {X(w * .52):.0f} {top + h * .9:.0f} {X(w * .5):.0f} {top + h:.0f}'
         f'Q{X(w * .1):.0f} {top + h + 10:.0f} {X(-w * .22):.0f} {top + h - 2:.0f}'
         f'C{X(-w * .2):.0f} {top + h * .85:.0f} {X(-w * .1):.0f} {top + h * .72:.0f} {X(0):.0f} {top + h * .62:.0f}'
         f'C{X(-w * .35):.0f} {top + h * .45:.0f} {X(-w * .6):.0f} {top + h * .25:.0f} {X(-w * .62):.0f} {top}Z')
    cast(d, 18, 14, 8, .4)

    def folds():
        for i in range(6):
            t = -.5 + i * .19
            xa, xb, xc = X(w * t), X(w * (.05 + i * .055)), X(w * (-.16 + i * .12))
            f = (f'M{xa:.0f} {top}C{xa:.0f} {top + h * .3:.0f} {xb:.0f} {top + h * .5:.0f} {xb:.0f} {top + h * .62:.0f}'
                 f'C{xb:.0f} {top + h * .75:.0f} {xc:.0f} {top + h * .85:.0f} {xc:.0f} {top + h:.0f}')
            line(f, 15, ROSE[2], .42)
            line(f, 7, '#F0B7B2', .5, transform='translate(-12 0)')
            line(f, 2.5, INK_SOFT, .8)
    solid(d, lin(((0, ROSE[0]), (.6, ROSE[1]), (1, '#8E4E6E'))), 6, tex=folds)
    b = f'M{X(w * -.03):.0f} {top + h * .61:.0f}Q{X(w * .2):.0f} {top + h * .66:.0f} {X(w * .44):.0f} {top + h * .6:.0f}'
    line(b, 17, INK)
    line(b, 9, BRASS[1])
    line(b, 3, BRASS[0], 1, transform='translate(0 -2)')


def window(x, y, s=1.0):
    """Centre x, top y. Dusk sky, rooftops, tree, curtains."""
    w, h = 350, 340
    L = -w / 2
    with at(x, y, s):
        fr = box(L - 30, -28, w + 60, h + 54, 9)
        cast(fr, 24, 20, 10)
        solid(fr, soft(CREAM), 6)
        view = box(L, 0, w, h, 5)
        path(view, lin(((0, '#5F6DB8'), (.38, '#9C93D0'), (.66, '#F0AFA6'), (.9, '#FFD59A'))))
        with clip(view):
            el('circle', cx=88, cy=70, r=90, fill=rad(((0, '#FFF6DA', .75), (1, '#FFF6DA', 0))))
            el('circle', cx=88, cy=70, r=29, fill='#FFF6DA')
            el('circle', cx=80, cy=64, r=6, fill='#E9D9C0', opacity=.8)
            el('circle', cx=97, cy=80, r=4, fill='#E9D9C0', opacity=.8)
            for cx, cy, k in ((-90, 105, 1), (60, 150, 1.25), (-30, 180, .8)):
                path(f'M{cx - 60 * k} {cy}C{cx - 50 * k} {cy - 16 * k} {cx - 25 * k} {cy - 14 * k} {cx - 16 * k} {cy - 18 * k}'
                     f'C{cx} {cy - 32 * k} {cx + 24 * k} {cy - 22 * k} {cx + 28 * k} {cy - 12 * k}C{cx + 50 * k} {cy - 14 * k} {cx + 60 * k} {cy - 4 * k} {cx + 66 * k} {cy}Z',
                     '#FFE1D0', opacity=.6)
            for sx, sy in ((-140, 30), (-95, 52), (-45, 22), (10, 44), (150, 28), (-155, 80)):
                el('circle', cx=sx, cy=sy, r=2.4, fill='#FFFDF0', opacity=.9)
            path('M-180 268L-150 235L-120 262L-120 250L-80 215L-42 250L-42 272L10 272L10 240L52 205L96 242L96 262L130 232L180 262L180 345L-180 345Z',
                 '#8A7DB4', opacity=.75)                     # far roofs
            path('M-180 300L-176 300L-128 254L-80 298L-80 312L-52 312L-52 276L-38 276L-38 290L4 252L58 302L58 318L96 318L96 290L138 262L180 296L180 345L-180 345Z',
                 lin(((0, '#574B86'), (1, '#463A70'))), stroke=INK, stroke_width=2.5)   # near roofs
            path('M-104 250L-104 222L-88 222L-88 262Z', '#574B86', stroke=INK, stroke_width=2.5)
            for wx, wy in ((-138, 298), (-118, 298), (-6, 294), (16, 294), (134, 300), (150, 318)):
                el('circle', cx=wx + 6, cy=wy + 8, r=20, fill=rad(((0, GLOW, .7), (1, GLOW, 0))))
                el('rect', x=wx, y=wy, width=12, height=16, fill='#FFD98C', rx=1.5)
            for d, sw in (('M176 345C160 280 164 220 150 160', 13), ('M156 215C130 190 118 170 112 140', 6), ('M152 175C160 140 158 118 170 96', 6),
                          ('M128 186C112 184 100 178 92 168', 4), ('M162 255C184 235 184 220 190 206', 6)):
                line(d, sw, '#3F3163')
            for _ in range(26):
                a, b = R.uniform(88, 180), R.uniform(88, 200)
                el('ellipse', cx=a, cy=b, rx=9, ry=5, fill=R.choice(('#6D5C93', '#C9808A', '#8A6FA0')), transform=f'rotate({R.randint(-50, 50)} {a:.0f} {b:.0f})')
            for a in (-150, 20):                          # glass sheen
                path(f'M{a} -5L{a + 60} -5L{a - 60} 345L{a - 120} 345Z', '#FFFFFF', opacity=.17)
                path(f'M{a + 76} -5L{a + 90} -5L{a - 30} 345L{a - 44} 345Z', '#FFFFFF', opacity=.17)
            path(view, stroke=SHADOW, stroke_width=22, opacity=.5, style=MULT, transform='translate(4 5)')
        path(view, stroke=INK, stroke_width=5)
        for bar in (box(-9, 2, 18, h - 4, 3), box(L + 2, 130, w - 4, 16, 3)):
            solid(bar, soft(CREAM), 4, edge=.5)
        sill = box(L - 56, h + 22, w + 112, 30, 8)
        cast(sill, 14, 20, 8, .45)
        solid(sill, soft(CREAM), 6)
        curtain(-1, L - 14, -44, 118, 424)
        curtain(1, -L + 14, -44, 118, 424)
        # rod
        rod = box(-268, -62, 536, 16, 8)
        cast(rod, 12, 16, 6, .4)
        solid(rod, lin(((0, BRASS[0]), (.5, BRASS[1]), (1, BRASS[2]))), 5, edge=.5)
        for a in (-276, 276):
            knob(a, -54, 17)
        for i in range(6):
            for k in (-1, 1):
                el('ellipse', cx=k * (252 - i * 24), cy=-52, rx=6, ry=15, fill='none', stroke=INK, stroke_width=8)
                el('ellipse', cx=k * (252 - i * 24), cy=-52, rx=6, ry=15, fill='none', stroke=BRASS[1], stroke_width=3.5)


def clock(x, y, s=1.0):
    with at(x, y, s):
        sh = 'M-62 -20A62 62 0 1 1 62 -20L44 40L44 150L0 178L-44 150L-44 40Z'
        cast(sh, 24, 18, 9)
        plank(-44, 30, 88, 122, WOOD)
        wood(poly([(-52, 146), (52, 146), (0, 184)], 8), (-52, 146, 104, 40), WOOD)
        d = box(-27, 50, 54, 88, 6)
        path(d, lin(((0, '#3D2A52'), (1, '#6B4760'))), stroke=INK, stroke_width=4)
        line('M0 40L9 104', 5, BRASS[1])
        knob(10, 112, 15)
        with clip(d):
            path('M-30 50L-6 50L-26 140L-50 140Z', '#FFFFFF', opacity=.2)
        solid(ell(0, -14, 72, 72), soft(WOOD), 6, tex=grain(-72, -86, 144, 144))
        solid(ell(0, -14, 54, 54), rad(((0, '#FFFBEF'), (.75, CREAM[1]), (1, '#D9BFA8')), .4, .35, .7), 4, hi=0, lo=.22, edge=.8)
        for i in range(12):
            a = i * math.pi / 6
            r0 = 38 if i % 3 == 0 else 42
            line(f'M{r0 * math.sin(a):.1f} {-14 - r0 * math.cos(a):.1f}L{47 * math.sin(a):.1f} {-14 - 47 * math.cos(a):.1f}', 5 if i % 3 == 0 else 3)
        line('M0 -14L-20 4', 7)
        line('M0 -14L-3 -48', 5)
        el('circle', cx=0, cy=-14, r=6, fill=BRASS[1], stroke=INK, stroke_width=3)
        line('M-36 -38A44 44 0 0 1 -8 -57', 6, '#FFFFFF', .8)
        wood('M-34 -80C-30 -108 30 -108 34 -80Z', (-34, -104, 68, 26), WOOD)
        knob(0, -104, 9)


def painting(x, y, s=1.0):
    """Landscape: a lonely house on a moonlit hill above water."""
    with at(x, y, s):
        fr = box(-140, -98, 280, 196, 9)
        cast(fr, 26, 22, 10)
        line('M-70 -98L0 -138L70 -98', 3, INK_SOFT)
        knob(0, -140, 7)
        with tap('painting'):
            solid(fr, soft(DARKWOOD), 6, tex=grain(-140, -98, 280, 196))
            solid(box(-119, -77, 238, 154, 5), lin(((0, BRASS[0]), (.4, BRASS[1]), (1, BRASS[2]))), 3.5, edge=.5)
            solid(box(-108, -66, 216, 132, 3), CREAM[1], 3, hi=0, lo=.2, edge=.6)
            v = box(-90, -50, 180, 100, 2)
            path(v, lin(((0, '#4F6E9C'), (.6, '#A9B4D8'), (1, '#F4CDB0'))))
            with clip(v):
                el('circle', cx=-44, cy=-20, r=34, fill=rad(((0, '#FFF6DA', .8), (1, '#FFF6DA', 0))))
                el('circle', cx=-44, cy=-20, r=11, fill='#FFF6DA')
                path('M-92 24C-60 12 -30 18 0 20C40 24 60 20 92 16L92 52L-92 52Z', '#6E93A8')
                path('M-20 52C0 14 30 -6 60 0C76 4 86 14 94 20L94 52Z', '#5D8068', stroke=INK, stroke_width=2)
                path('M44 0L44 -22L56 -34L68 -22L68 2Z', '#7A4B5F', stroke=INK, stroke_width=2.5, stroke_linejoin='round')
                el('rect', x=52, y=-16, width=8, height=10, fill='#FFD98C')
                for yy, a, b in ((30, -56, -30), (36, -64, -24), (43, -58, -34)):
                    line(f'M{a} {yy}L{b} {yy}', 2.5, '#FFF6DA', .75)
            path(v, stroke=INK, stroke_width=3)
            with clip(box(-108, -66, 216, 132, 3)):
                path('M-70 -70L-20 -70L-80 70L-130 70Z', '#FFFFFF', opacity=.2)
                path('M-6 -70L8 -70L-52 70L-66 70Z', '#FFFFFF', opacity=.2)


def key_plaque(x, y, s=1.0, key=True):
    """Big old key on a dark board, so brass never sits on the wall colour. key=False: only the hook is left."""
    with at(x, y, s):
        d = poly([(-54, -112), (0, -132), (54, -112), (54, 104), (0, 122), (-54, 104)], 14)
        cast(d, 20, 18, 8)
        wood(d, (-54, -132, 108, 254), DARKWOOD, vertical=True)
        for yy in (-106, 98):
            el('circle', cx=0, cy=yy, r=4, fill=BRASS[1], stroke=INK, stroke_width=2)
        body_d = ('M0 -84C-36 -84 -42 -36 -10 -24L-9 72C-9 82 9 82 9 72L9 66L34 66L34 50L26 50L26 40L34 40L34 24L9 24'
                  'L10 -24C42 -36 36 -84 0 -84Z M0 -68C18 -68 18 -40 0 -40C-18 -40 -18 -68 0 -68Z')
        if not key:
            line('M0 -96C-10 -96 -10 -76 2 -76', 11, INK)
            line('M0 -96C-10 -96 -10 -76 2 -76', 5, BRASS[1])
            return
        path(body_d, SHADOW, opacity=.7, filter=blur(4), style=MULT, transform='translate(9 9)')
        with tap('key'), at(0, 0, 1, -4):
            path(body_d, lin(((0, '#FFE9A8'), (.45, '#F0B848'), (1, '#B87530')), 0, 0, .6, 1), fill_rule='evenodd', stroke=INK, stroke_width=5.5, stroke_linejoin='round')
            line('M-22 -66C-14 -78 0 -78 8 -76', 5, '#FFFBE6', .95)
            line('M-4 -16L-4 66', 4, '#FFF3C4', .9)
            line('M-13 -14L13 -14M-13 2L13 2', 5)
        line('M0 -96C-10 -96 -10 -76 2 -76', 11, INK)
        line('M0 -96C-10 -96 -10 -76 2 -76', 5, BRASS[1])


def ceiling_lamp(x, y=0, s=1.0):
    """Unlit milk-glass pendant with a brass cap."""
    with at(x, y, s):
        el('ellipse', cx=60, cy=150, rx=70, ry=52, fill=SHADOW, opacity=.3, filter=blur(14), style=MULT)
        line('M0 30L0 92', 9)
        line('M0 30L0 92', 3.5, BRASS[1])
        solid(trap(-22, 22, 30, -34, 34, 46), soft(BRASS), 5, edge=.5)
        solid('M-70 142C-72 96 -34 92 0 92C34 92 72 96 70 142C66 176 34 188 0 188C-34 188 -66 176 -70 142Z',
              rad(((0, '#FFFDF2'), (.6, '#F2E4D2'), (1, '#BFA9BC')), .36, .3, .8), 6, lo=.3)
        solid(trap(-22, 22, 80, -40, 40, 102), soft(BRASS), 5, edge=.5)
        glint('M-50 132C-48 116 -36 110 -26 108', 7)
        knob(0, 190, 9)


# ================================================================== FURNITURE

def books(x0, x1, y, hmax):
    """Fills a shelf bay from x0 to x1 standing on y."""
    x = x0
    last = None
    while x < x1 - 20:
        w = R.randint(19, 34)
        if x + w > x1:
            break
        h = R.uniform(.68, .97) * hmax
        t = R.choice([b for b in BOOKS if b is not last])
        last = t
        rot = 0
        if R.random() < .12 and x + w + 26 < x1:
            rot = 9
            x += 14
        with at(x, y, 1, rot):
            d = box(0, -h, w, h, 4, 1)
            solid(d, lin(((0, t[0]), (.4, t[1]), (1, t[2])), 0, 0, 1, .15), 4, hi=.3, lo=.2, edge=.55)
            c = '#FFE7B0' if t is not CREAM and t is not BRASS else INK_SOFT
            for f in R.choice(((.14, .2, .82), (.18, .8, .86), (.12, .88), (.3, .7))):
                line(f'M4 {-h * (1 - f):.0f}L{w - 4} {-h * (1 - f):.0f}', 3, c, .8)
            if w > 25 and R.random() < .6:
                path(f'M{w / 2} {-h * .62:.0f}l6 8l-6 8l-6 -8Z', c, opacity=.85)
        x += w + 1.5 + (8 if rot else 0)


def case_files(x, y, s=1.0, k=5, w=130):
    """A leaning stack of tied case folders with paper corners."""
    with at(x, y, s):
        contact(0, 0, w * 1.05, 12)
        yy = 0
        for i in range(k):
            h = R.randint(17, 25)
            ox, ww = R.uniform(-9, 9), w + R.uniform(-14, 6)
            c = (('#EBC98F', '#D3A768', '#A3756A'), CREAM, ('#D8A48F', '#B9796C', '#7E4A60'), ('#A9BFA8', '#7E9E90', '#52707A'))[i % 4]
            path(poly([(ox - ww / 2 + 8, yy - h + 5), (ox + ww / 2 + 7, yy - h + 3), (ox + ww / 2 + 5, yy - 5), (ox - ww / 2 + 8, yy - 4)], 2), '#FFFBEF', stroke=INK, stroke_width=3)
            d = box(ox - ww / 2, yy - h, ww, h, 5, 1.5)
            solid(d, soft(c), 4.5, edge=.6)
            line(f'M{ox - ww * .2:.0f} {yy - h + 1:.0f}L{ox - ww * .2 + 1:.0f} {yy - 1:.0f}', 5, '#8B3A4A')
            yy -= h
        path(f'M-18 {yy + 2}C-34 {yy - 16} -16 {yy - 18} -10 {yy + 1}C-4 {yy - 18} 14 {yy - 16} -2 {yy + 2}Z', '#B9505A', stroke=INK, stroke_width=3)


def bookshelf(x, y, s=1.0):
    w, h = 330, 660
    L = -w / 2
    with at(x, y, s):
        cast(box(L, -h, w, h - 20, 8), 34, 12, 12, .5)
        contact(0, 0, w)
        plank(L, -h, w, h, WOOD, r=10)
        bays = ((-h + 38, 122), (-h + 182, 132), (-h + 336, 128), (-h + 486, 124))
        for i, (top, bh) in enumerate(bays):
            d = box(L + 24, top, w - 48, bh, 4)
            path(d, lin(((0, '#3F2647'), (1, '#6A3D50'))))
            with clip(d):
                grain(L + 24, top, w - 48, bh, op=.25)()
                by = top + bh - 2
                a, b = L + 30, -L - 32
                if i == 0:
                    books(a, a + 165, by, 108)
                    with at(b - 48, by, .62):
                        case_files(0, 0, 1, 4, 130)
                elif i == 1:
                    globe(a + 48, by, .8)
                    books(a + 108, b, by, 116)
                elif i == 2:
                    books(a, b, by, 112)
                else:
                    books(a, b, by, 108)
                el('rect', x=L + 20, y=top, width=w - 40, height=46, fill=lin(((0, INK, .72), (1, INK, 0))), style=MULT)
                el('rect', x=L + 20, y=top, width=26, height=bh, fill=lin(((0, INK, .5), (1, INK, 0)), 0, 0, 1, 0), style=MULT)
            path(d, stroke=INK, stroke_width=4.5)
            plank(L + 14, top + bh - 3, w - 28, 19, WOOD, 4, 4, edge=.5)
        plank(L - 14, -h - 14, w + 28, 32, WOOD, 6)
        plank(L - 8, -26, w + 16, 30, WOOD, 6)
        # on top: one small trailing plant
        with at(70, -h - 13, .8):
            pot(0, 0, TEAL)
            trailing(0, -58)


def globe(x, y, s=1.0):
    with at(x, y, s):
        solid(trap(-10, 10, -22, -34, 34, 0), soft(BRASS), 4, edge=.5)
        line('M-34 -98A48 48 0 1 0 38 -34', 10)
        line('M-34 -98A48 48 0 1 0 38 -34', 4, BRASS[1])
        solid(ell(0, -68, 39, 39), rad(((0, '#8FC4D0'), (.6, '#4F8C9E'), (1, '#2E4C68')), .35, .3, .75), 4, hi=0, lo=.2)
        with clip(ell(0, -68, 37, 37)):
            path('M-30 -90C-10 -104 8 -92 0 -78C-8 -66 -20 -74 -24 -64C-34 -66 -38 -80 -30 -90Z', '#E8CF92')
            path('M8 -64C24 -74 38 -62 32 -50C26 -36 12 -34 10 -46C8 -54 0 -58 8 -64Z', '#E8CF92')
        glint('M-22 -88C-16 -96 -8 -98 -4 -98', 5)


def jar(x, y, s=1.0):
    """Glass jar of buttons."""
    with at(x, y, s):
        d = 'M-30 -76C-36 -66 -36 -62 -36 -54L-36 -8Q-36 0 -28 0L28 0Q36 0 36 -8L36 -54C36 -62 36 -66 30 -76Z'
        path(d, '#CFE6E4', opacity=.5)
        with clip(d):
            for _ in range(24):
                a, b = R.uniform(-30, 30), R.uniform(-42, -4)
                el('circle', cx=a, cy=b, r=7, fill=R.choice((RED[1], BRASS[1], CREAM[0], LEAF[1], TEAL[0], ROSE[0])), stroke=INK, stroke_width=2)
        path(d, stroke=INK, stroke_width=4)
        glint('M-26 -58L-26 -14', 5, .75)
        plank(-32, -96, 64, 22, OAK, 4, 5, edge=.5)


def pot(x, y, t=RED, s=1.0):
    with at(x, y, s):
        d = trap(-42, 42, -56, -30, 30, 0, 7)
        solid(d, tone(t, 1, .4), 5)
        solid(box(-49, -72, 98, 22, 6), soft(t), 5, edge=.6)


def trailing(x, y):
    with at(x, y):
        for _ in range(13):
            a = R.uniform(-1, 1)
            ex, ey = a * 74, R.uniform(-60, 40) if abs(a) > .6 else R.uniform(-72, -40)
            line(f'M0 -8Q{ex * .6:.0f} -58 {ex:.0f} {ey:.0f}', 4, LEAF[2])
            for t in (.4, .7, 1):
                bx = 2 * (1 - t) * t * ex * .6 + t * t * ex
                bz = (1 - t) ** 2 * -8 + 2 * (1 - t) * t * -58 + t * t * ey
                el('ellipse', cx=bx, cy=bz, rx=14, ry=9, fill=R.choice(LEAF[:2]), stroke=INK, stroke_width=3,
                   transform=f'rotate({R.randint(-60, 60)} {bx:.0f} {bz:.0f})')


def leaf_plant(x, y, s=1.0):
    """Parlour plant with broad leaves on a stool: calm green shape for the left edge."""
    with at(x, y, s):
        contact(0, 0, 150)
        for a in (-50, 36):
            plank(a, -128, 16, 126, OAK, 5, 4, edge=.5)
        plank(-40, -62, 82, 13, OAK, 4, 4, edge=.5)
        plank(-68, -140, 136, 22, OAK, 6)
        with at(0, -140, 1.25):
            pot(0, 0, ('#E39A74', '#C0694F', '#7A3A50'))
        #        angle, length, width, bend, tone
        for a, ln, wd, bend, dark in ((-78, 190, 36, -34, 1), (74, 185, 36, 34, 1), (-46, 270, 40, -26, 1), (44, 262, 40, 28, 1), (-12, 320, 42, -12, 1),
                                      (18, 300, 44, 16, 0), (-30, 236, 42, -22, 0), (54, 196, 40, 34, 0), (-62, 176, 38, -30, 0), (2, 206, 42, 10, 0)):
            with at(0, -222, 1, a):
                d = (f'M-4 0C{-wd * .5:.0f} {-ln * .3:.0f} {-wd + bend * .4:.0f} {-ln * .62:.0f} {bend} {-ln}'
                     f'C{wd + bend * .5:.0f} {-ln * .7:.0f} {wd * .8:.0f} {-ln * .3:.0f} 4 0Z')
                c = ('#4F8A66', '#3D7460', '#2F5560') if dark else ('#A5CC78', '#67A060', '#3F7560')

                def veins():
                    for q in range(1, 8):
                        v = -ln * (.16 + q * .1)
                        for k in (-1, 1):
                            line(f'M{bend * (q / 9) ** 2:.0f} {v:.0f}Q{k * wd * .4:.0f} {v - 14:.0f} {k * wd} {v - 34:.0f}', 2.5, c[2], .5)
                solid(d, lin(((0, c[0]), (.6, c[1]), (1, c[2])), 0, 0, .4, 1), 5, hi=.25, lo=.22, tex=veins, edge=.7)
                line(f'M0 -4Q{bend * .1:.0f} {-ln * .55:.0f} {bend * .9:.0f} {-ln * .9:.0f}', 4, c[2])


def ghost(x, y, s=1.0):
    """The shy ghost as a solid sprite on a see-through page. x = centre, y = middle of the body.

    Mint is used only here. The lowest third fades out, so there are no legs. The app adds the
    see-through, the mist and the slow movement (03, 3.3); the picture itself is solid so it reads at phone size.
    """
    with at(x, y, s):
        el('ellipse', cx=0, cy=0, rx=230, ry=280, fill=rad(((0, MINT, .6), (.5, MINT, .28), (1, MINT, 0))))
        d = ('M0 -190C70 -190 112 -140 112 -70C112 0 104 70 124 150C104 176 86 150 66 170C46 190 30 158 6 176'
             'C-18 194 -34 160 -58 172C-82 184 -98 158 -122 150C-104 70 -112 0 -112 -70C-112 -140 -70 -190 0 -190Z')
        path(d, lin(((0, '#F6FFFC', .98), (.5, '#CFFFF1', .95), (.74, MINT, .8), (1, '#4FD6C2', 0))))
        with clip(d):
            el('ellipse', cx=70, cy=10, rx=70, ry=190, fill=lin(((0, '#4FD6C2', .45), (.8, '#4FD6C2', 0))), filter=blur(14))
            el('ellipse', cx=-52, cy=-120, rx=34, ry=48, fill='#FFFFFF', opacity=.7, filter=blur(10))
        path(d, stroke=lin(((0, '#2F8F86', .95), (.62, '#2F8F86', .7), (.95, '#2F8F86', 0))), stroke_width=5, stroke_linejoin='round')
        line('M-6 -188C-10 -214 12 -222 22 -208', 5, '#2F8F86', .9)          # curl of hair
        for ex in (-40, 36):
            el('ellipse', cx=ex, cy=-86, rx=10, ry=15, fill='#26506A')
            el('circle', cx=ex - 3, cy=-92, r=3.6, fill='#FFFFFF')
        line('M-60 -116Q-44 -126 -26 -118', 5, '#26506A')                   # brows, a little worried
        line('M22 -118Q40 -126 56 -116', 5, '#26506A')
        for ex in (-62, 58):
            el('ellipse', cx=ex, cy=-56, rx=14, ry=7, fill='#FF9D9A', opacity=.4, filter=blur(2))
        line('M-12 -50Q-2 -42 8 -50', 5, '#26506A')
        for k in (-1, 1):                                                     # old-fashioned collar: an adult
            path(f'M0 -6L{k * 44} -20L{k * 34} 14Z', '#F6FFFC', stroke='#2F8F86', stroke_width=4, stroke_linejoin='round', opacity=.9)
        el('circle', cx=0, cy=-4, r=7, fill='#2F8F86', opacity=.9)


def coat_stand(x, y, s=1.0):
    with at(x, y, s):
        cast('M-8 -590L14 -590L14 0L-8 0Z', 34, 10, 9, .4)
        contact(0, 0, 170, 20)
        for d in ('M0 -40C-30 -34 -60 -22 -78 -4', 'M0 -40C30 -34 60 -22 78 -4', 'M0 -40C4 -20 6 -6 8 10'):
            line(d, 27, INK)
            line(d, 16, WOOD[1])
            line(d, 5, WOOD[0], .9, transform='translate(-2 -4)')
        plank(-12, -600, 24, 575, WOOD, 6)
        for yy in (-90, -540):
            solid(box(-18, yy, 36, 20, 7), soft(BRASS), 5, edge=.5)
        for k in (-1, 1):
            for r_, yy in ((76, -512),):
                d = f'M0 {yy + 26}C{k * 34} {yy + 30} {k * r_} {yy + 16} {k * r_} {yy - 20}'
                line(d, 17)
                line(d, 8, WOOD[0])
                knob(k * r_, yy - 24, 11)
        solid(ell(0, -612, 20, 20), rad(((0, BRASS[0]), (.6, BRASS[1]), (1, BRASS[2])), .35, .3, .8), 5, hi=0)
        # coat, hanging from the left hook
        d = ('M-60 -520C-86 -510 -104 -486 -112 -440C-122 -370 -128 -300 -122 -226C-116 -214 -100 -214 -92 -224L-90 -300'
             'C-92 -240 -98 -180 -100 -128C-70 -112 -20 -110 34 -124C32 -190 28 -250 26 -310L34 -226C42 -214 58 -216 62 -228'
             'C64 -310 56 -400 40 -450C28 -488 -4 -512 -30 -520Z')
        cast(d, 26, 16, 10, .4)

        def folds():
            for f in ('M-70 -470C-84 -380 -82 -240 -78 -110', 'M-30 -400C-24 -300 -26 -200 -34 -110', 'M4 -440C14 -330 10 -220 14 -110', 'M-104 -420C-112 -350 -108 -290 -108 -220', 'M46 -400C54 -330 50 -280 50 -220'):
                line(f, 15, COAT[2], .4)
                line(f, 7, '#FFD79A', .5, transform='translate(-12 0)')
            for yy in range(-516, -100, 9):
                line(f'M-130 {yy}L70 {yy - 26}', 1.2, INK_SOFT, .16)
        solid(d, lin(((0, COAT[0]), (.6, COAT[1]), (1, '#94603F'))), 6, tex=folds)
        line('M-36 -506C-44 -400 -42 -240 -44 -116', 4)
        path('M-60 -520C-74 -480 -66 -440 -44 -408L-38 -470L-30 -520Z', COAT[0], stroke=INK, stroke_width=4.5, stroke_linejoin='round')
        path('M-30 -520C-8 -486 -18 -440 -40 -408L-40 -470Z', '#D39A4E', stroke=INK, stroke_width=4.5, stroke_linejoin='round')
        for yy in (-380, -320, -258):
            el('circle', cx=-26, cy=yy, r=8, fill=PLUM[1], stroke=INK, stroke_width=3)
        line('M-90 -300L-90 -262M28 -310L30 -262', 4)
        for a in (-84, -18):
            solid(poly([(a, -236), (a + 40, -240), (a + 42, -222), (a + 2, -218)], 4), COAT[0], 4, edge=.4)
        # scarf over the right hook
        for d2, c in (('M48 -546C70 -556 92 -544 92 -530C98 -460 90 -400 98 -336L60 -330C62 -400 50 -470 48 -546Z', PLUM),):
            def stripes():
                for yy in range(-510, -330, 42):
                    line(f'M40 {yy}L104 {yy - 8}', 13, CREAM[1])
            solid(d2, soft(c), 5, tex=stripes, edge=.8)
            for i in range(6):
                line(f'M{63 + i * 6.4:.0f} -331l{R.uniform(-3, 3):.0f} 22', 4)
        # hat on top
        with at(-4, -596, 1, -8):
            solid('M-56 6C-60 -62 -28 -74 0 -64C28 -76 58 -58 56 6Z', soft(TEAL), 6)
            path('M-57 -14Q0 2 57 -14L57 4Q0 22 -57 4Z', BRASS[1], stroke=INK, stroke_width=4)
            solid('M-92 8C-60 -8 60 -8 92 8C84 26 40 30 0 30C-40 30 -84 26 -92 8Z', soft(TEAL), 6, edge=.7)
            line('M-24 -56C-14 -46 8 -46 20 -58', 4, INK_SOFT)


def cabinet(x, y, s=1.0):
    w, h = 520, 234
    L = -w / 2
    with at(x, y, s):
        cast(box(L, -h, w, h - 40, 6), 30, 10, 10, .5)
        contact(0, 0, w)
        for a in (L + 16, -L - 46):
            plank(a, -24, 30, 26, DARKWOOD, 5, 5, edge=.5)
        plank(L + 8, -h + 18, w - 16, h - 36, PAINTED, 6)
        for a, ka in ((L + 28, L + 28 + 182), (L + 292, L + 310)):
            plank(a, -h + 42, 204, h - 76, PAINTED, 4.5)
            panel(a + 28, -h + 66, 148, h - 124, PAINTED)
            knob(ka, -h * .55, 12)
        plank(L - 10, -h, w + 20, 32, OAK, 6)
        el('rect', x=L + 10, y=-h + 34, width=w - 20, height=22, fill=lin(((0, INK, .5), (1, INK, 0))), style=MULT)


def on_top(cx, w):
    """Small contact shadow for things standing on furniture."""
    el('ellipse', cx=cx + 8, cy=2, rx=w * .56, ry=8, fill=INK, opacity=.6, filter=blur(4), style=MULT)


def radio(x, y, s=1.0):
    with at(x, y, s):
        d = 'M-104 -12L-104 -92C-104 -142 -80 -158 -40 -158L40 -158C80 -158 104 -142 104 -92L104 -12Q104 -4 96 -4L-96 -4Q-104 -4 -104 -12Z'
        cast(d, 24, 14, 9)
        on_top(0, 200)
        with tap('radio'):
            for a in (-84, 56):
                plank(a, -10, 28, 12, DARKWOOD, 4, 4, edge=.4)
            wood(d, (-104, -158, 208, 154), DARKWOOD)
            cloth = 'M-88 -28L-88 -92C-88 -128 -72 -142 -40 -142L-8 -142L-8 -28Z'
            path(cloth, lin(((0, '#F6E3B8'), (1, '#D3A878'))))
            with clip(cloth):
                for q in range(-150, 0, 7):
                    line(f'M-90 {q}L0 {q}', 1.4, '#8A5A60', .5)
                for q in range(-90, 0, 7):
                    line(f'M{q} -145L{q} -20', 1.4, '#8A5A60', .4)
                path(cloth, stroke=SHADOW, stroke_width=16, opacity=.45, style=MULT, transform='translate(3 4)')
            path(cloth, stroke=INK, stroke_width=4)
            for q in (-66, -48, -30):
                line(f'M{q} {-128 if q > -60 else -118}L{q} -30', 11)
                line(f'M{q} {-128 if q > -60 else -118}L{q} -32', 5, WOOD[0])
            solid(ell(46, -98, 38, 38), soft(BRASS), 5, edge=.5)
            solid(ell(46, -98, 28, 28), rad(((0, '#FFF9DA'), (.7, '#FFDf9A'), (1, '#E0A860'))), 3.5, hi=0, lo=0)
            for i in range(9):
                a = math.radians(-120 + i * 30)
                line(f'M{46 + 20 * math.sin(a):.1f} {-98 - 20 * math.cos(a):.1f}L{46 + 25 * math.sin(a):.1f} {-98 - 25 * math.cos(a):.1f}', 2.5)
            line('M46 -98L62 -114', 4.5, RED[1])
            el('circle', cx=46, cy=-98, r=5, fill=INK)
            glint('M28 -110C32 -118 38 -121 44 -122', 4)
            for a in (22, 70):
                knob(a, -34, 15)
                line(f'M{a} -34L{a + 6} -43', 3.5)
            glint('M-60 -150L20 -151', 5, .5, '#FFD9B0')


def emf_meter(x, y, s=1.0):
    """Our own ghost-field meter: chunky slate case, half-round dial, two loop aerials."""
    with at(x, y, s):
        d = box(-52, -122, 104, 120, 16)
        cast(d, 20, 12, 8)
        on_top(0, 104)
        with tap('emf_meter'):
            for k in (-1, 1):
                line(f'M{k * 26} -120L{k * 32} -142', 12)
                line(f'M{k * 26} -120L{k * 32} -142', 5, BRASS[1])
                el('circle', cx=k * 34, cy=-156, r=14, fill='none', stroke=INK, stroke_width=13)
                el('circle', cx=k * 34, cy=-156, r=14, fill='none', stroke=BRASS[1], stroke_width=5.5)
            solid(d, soft(PLUM), 6)
            f = 'M-38 -58C-38 -118 38 -118 38 -58Q38 -52 32 -52L-32 -52Q-38 -52 -38 -58Z'
            path(f, lin(((0, '#FFFBEA'), (1, '#F3DDB2'))), stroke=INK, stroke_width=4)
            for i, c in enumerate(('#7FC08A', '#B9CB74', '#F0C04E', '#EC8A4A', '#D9503E')):
                a0, a1 = math.radians(-66 + i * 27), math.radians(-66 + i * 27 + 23)
                line(f'M{30 * math.sin(a0):.1f} {-58 - 30 * math.cos(a0):.1f}A30 30 0 0 1 {30 * math.sin(a1):.1f} {-58 - 30 * math.cos(a1):.1f}', 9, c)
            line('M0 -58L15 -86', 4.5)
            el('circle', cx=0, cy=-58, r=6, fill=INK)
            glint('M-28 -76C-26 -86 -20 -92 -14 -95', 4)
            for i, c in enumerate(('#7FC08A', '#F0C04E', '#8A7DB0')):
                el('circle', cx=-28 + i * 28, cy=-32, r=8.5, fill=c, stroke=INK, stroke_width=3.5)
                el('circle', cx=-31 + i * 28, cy=-35, r=2.4, fill='#FFFFFF')
            line('M-26 -13L26 -13', 7)
            line('M-26 -13L26 -13', 2.5, BRASS[1])


def uv_torch(x, y, s=1.0):
    """Lies on two books, big lens to the right, a breath of violet light."""
    with at(x, y, s):
        for yy, ww, t in ((0, 150, TEAL), (-22, 134, CREAM)):
            if yy == 0:
                on_top(0, 150)
            solid(box(-ww / 2, yy - 22, ww, 22, 5), soft(t), 4.5, edge=.6)
            line(f'M{-ww / 2 + 22} {yy - 20}L{-ww / 2 + 22} {yy - 2}', 4, BRASS[1])
        el('ellipse', cx=126, cy=-78, rx=62, ry=58, fill=rad(((0, UV, .75), (1, UV, 0))), style=SCREEN)
        with tap('uv_torch'), at(0, -76, 1, -3):
            solid(box(-92, -21, 118, 42, 11), lin(((0, VIOLET[0]), (.45, VIOLET[1]), (1, VIOLET[2]))), 6)
            for q in range(-72, -20, 13):
                line(f'M{q} -17L{q} 17', 4, VIOLET[2])
            solid(poly([(22, -21), (58, -37), (84, -37), (84, 37), (58, 37), (22, 21)], 7), lin(((0, PLUM[0]), (.5, PLUM[1]), (1, PLUM[2]))), 6)
            solid(ell(84, 0, 13, 36), lin(((0, '#F6E6FF'), (.5, '#CE9BFF'), (1, UV))), 5, hi=0, lo=0)
            solid(box(-10, -30, 28, 14, 6), soft(BRASS), 4, edge=.4)
            solid(box(-102, -17, 16, 34, 6), soft(BRASS), 4.5, edge=.5)
            glint('M-66 -14L0 -14', 4.5, .8, '#F6E6FF')


def desk(x, y, s=1.0, drawer_open=False):
    """640 wide, 262 high. Two pedestals; the big right drawer (tap) is closed or pulled open."""
    w, h = 640, 262
    L = -w / 2
    with at(x, y, s):
        cast(box(L + 10, -h, w - 20, h - 60, 6), 34, 10, 12, .5)
        contact(0, 0, w, 20)
        # knee hole
        d = box(L + 190, -h + 40, 206, h - 74, 3)
        path(d, lin(((0, '#33224A'), (1, '#5A3550'))), stroke=INK, stroke_width=4)
        with clip(d):
            grain(L + 190, -h + 40, 206, h - 74, op=.25)()
        # pedestals
        for a, ww in ((L + 16, 178), (L + 392, 232)):
            plank(a, -h + 34, ww, h - 52, WOOD, 6)
            plank(a - 6, -26, ww + 12, 28, WOOD, 5, 5, edge=.6)
        panel(L + 40, -h + 62, 130, h - 116)
        # centre drawer
        plank(L + 194, -h + 36, 200, 52, WOOD, 4.5)
        knob(L + 294, -h + 62, 11)
        # right: small lower drawer
        plank(L + 408, -h + 208 - 12, 200, 34, WOOD, 4.5, 5, edge=.6)
        knob(L + 508, -h + 213, 8)
        # right: big drawer (tap), closed or pulled open
        DR = ('#E2A66E', '#C4834F', '#7C4A4C')       # honey front: the one drawer that matters stands out from the desk
        with part('cavity'):
            if drawer_open:
                el('rect', x=L + 404, y=-h + 48, width=208, height=152, fill=INK, opacity=.75, rx=5)
        with part('drawer'), tap('desk_drawer'):
            if drawer_open:
                path(poly([(L + 440, -h + 62), (L + 500, -h + 38), (L + 556, -h + 50), (L + 548, -h + 80)], 3), '#FFFBEF', stroke=INK, stroke_width=4)
                path(poly([(L + 470, -h + 70), (L + 530, -h + 44), (L + 588, -h + 60), (L + 580, -h + 86)], 3), '#F3DDB2', stroke=INK, stroke_width=4)
                el('ellipse', cx=L + 514, cy=-h + 204, rx=100, ry=10, fill=INK, opacity=.7, filter=blur(5), style=MULT)
                plank(L + 394, -h + 60, 228, 140, DR, 6, 9)
                panel(L + 418, -h + 80, 180, 100, DR)
                hy = -132
            else:
                plank(L + 404, -h + 50, 208, 148, DR, 5, 8, edge=.7)
                panel(L + 424, -h + 70, 168, 108, DR)
                hy = -140
            path(f'M150 {hy + 2}C152 {hy + 30} 226 {hy + 30} 228 {hy + 2}', SHADOW, opacity=.5, style=MULT, transform='translate(5 9)', filter=blur(3))
            line(f'M150 {hy}C152 {hy + 30} 226 {hy + 30} 228 {hy}', 19)
            line(f'M150 {hy}C152 {hy + 30} 226 {hy + 30} 228 {hy}', 10, BRASS[1])
            line(f'M154 {hy + 6}C160 {hy + 24} 214 {hy + 26} 222 {hy + 10}', 3, '#FFF3C4')
            knob(149, hy - 2, 11)
            knob(229, hy - 2, 11)
        # top: visible surface plus thick lip
        solid(poly([(L + 8, -h - 24), (-L - 8, -h - 24), (-L + 14, -h + 8), (L - 14, -h + 8)], 5), lin(((0, '#A05A46'), (1, '#CC8058'))), 6, tex=grain(L, -h - 24, w, 32), lo=0)
        plank(L - 16, -h + 4, w + 32, 32, WOOD, 6)
        el('rect', x=L + 14, y=-h + 38, width=w - 28, height=20, fill=lin(((0, INK, .55), (1, INK, 0))), style=MULT)


def desk_lamp(x, y, s=1.0, on=True):
    """Brass table lamp with a cloth shade. on=False: the shade is dull. The glow itself is a separate layer."""
    with at(x, y, s):
        on_top(0, 130)
        with tap('lamp'):
            solid('M-58 0C-58 -20 -34 -26 0 -26C34 -26 58 -20 58 0Q0 9 -58 0Z', soft(BRASS), 6)
            solid(box(-9, -152, 18, 130, 5), lin(((0, BRASS[0]), (.4, BRASS[1]), (1, BRASS[2])), 0, 0, 1, 0), 5, hi=0, lo=0)
            solid(ell(0, -84, 21, 21), rad(((0, '#A9DDD6'), (.6, TEAL[0]), (1, TEAL[2])), .35, .3, .8), 5, hi=0)
            glint('M-9 -94C-6 -98 -2 -99 1 -99', 4)
            line('M34 -146L34 -112', 3)
            knob(34, -106, 6)
            d = 'M-54 -258Q0 -268 54 -258L100 -146Q0 -128 -100 -146Z'
            with part('shade'):
                def fab():
                    for i in range(-12, 13):
                        line(f'M{i * 4.5:.0f} -266L{i * 8.4:.0f} -134', 3, '#C97A3A' if on else '#7E5050', .35)
                    for yy in range(-262, -130, 7):
                        line(f'M-104 {yy}Q0 {yy + 10} 104 {yy}', 1.3, '#A8692F', .3)
                    if on:
                        el('ellipse', cx=0, cy=-172, rx=84, ry=66, fill=rad(((0, '#FFFFF2', .98), (.5, '#FFF0B8', .6), (1, '#FFE08A', 0))))
                fill = lin(((0, '#FFC978'), (.5, '#FFE3A0'), (1, '#FFD07C'))) if on else lin(((0, '#DDB98E'), (.5, '#C29A78'), (1, '#96706C')))
                solid(d, fill, 6, tex=fab, lo=.12 if on else .3)
                for b in ('M-54 -254Q0 -264 54 -254', 'M-97 -150Q0 -132 97 -150'):
                    line(b, 6, '#C9573E' if on else '#8B3A4A')
                path('M-94 -143Q0 -124 94 -143Q0 -134 -94 -143Z', '#FFFBE0' if on else '#8E6E72', stroke=INK, stroke_width=3)


def red_box(x, y, s=1.0, opened=False):
    """The focus object: locked brick-red strongbox. opened=True: the lid stands up and shows the felt."""
    BODY = lin(((0, '#D2553A'), (.5, '#B8432F'), (1, '#8B2C40')))
    LID = lin(((0, '#E67052'), (.5, RED[1]), (1, '#A23838')))
    strap = lin(((0, BRASS[0]), (.45, BRASS[1]), (1, BRASS[2])))
    with at(x, y, s):
        with part('shadow'):
            d = box(-116, -152 - (60 if opened else 0), 232, 150 + (60 if opened else 0), 10)
            cast(d, 26, 8, 9, .4)
        on_top(0, 236)
        with tap('red_box'):
            with part('lid_back'):
                if opened:
                    lid = 'M-112 -92L-112 -196C-112 -214 -98 -224 -78 -224L78 -224C98 -224 112 -214 112 -196L112 -92Z'
                    solid(lid, LID, 6, tex=grain(-112, -224, 224, 130, dark='#7A2038', op=.25))
                    inner = 'M-94 -92L-94 -190C-94 -202 -86 -208 -74 -208L74 -208C86 -208 94 -202 94 -190L94 -92Z'
                    path(inner, lin(((0, '#65528F'), (1, '#8F7BB5'))), stroke=INK, stroke_width=4)
                    with clip(inner):
                        path(inner, stroke=SHADOW, stroke_width=22, opacity=.5, style=MULT, transform='translate(4 6)')
                        for q in range(-80, 90, 26):
                            line(f'M{q} -206L{q} -94', 2.5, '#4A3B74', .45)
                    for a in (-86, 62):
                        solid(box(a, -226, 24, 20, 4), strap, 4.5, edge=.5)
                    path('M-108 -112L108 -112L104 -92L-104 -92Z', '#3A2E5C', stroke=INK, stroke_width=4, stroke_linejoin='round')
            solid(box(-112, -98, 224, 98, 9), BODY, 6, tex=grain(-112, -98, 224, 98, dark='#7A2038', op=.25))
            with part('lid_front'):
                if not opened:
                    lid = 'M-118 -96L-118 -122C-118 -152 -96 -164 -66 -164L66 -164C96 -164 118 -152 118 -122L118 -96Z'
                    solid(lid, LID, 6, tex=grain(-118, -164, 236, 68, dark='#7A2038', op=.25))
                top = -98 if opened else -164
                for a in (-86, 62):
                    solid(box(a, top, 24, -2 - top, 4), strap, 4.5, edge=.5)
                    for yy in (-146, -112, -76, -18):
                        if yy > top + 8:
                            el('circle', cx=a + 12, cy=yy, r=4, fill=BRASS[0], stroke=INK, stroke_width=2)
            for k in (-1, 1):
                path(f'M{k * 113} -2L{k * 113} -34L{k * 98} -28L{k * 82} -2Z', BRASS[1], stroke=INK, stroke_width=4, stroke_linejoin='round')
            with at(0, 14 if opened else 0, .86 if opened else 1):
                path('M-26 -108L26 -108L26 -56C26 -40 0 -30 0 -30C0 -30 -26 -40 -26 -56Z', SHADOW, opacity=.6, filter=blur(4), style=MULT, transform='translate(6 7)')
                with part('shield'):
                    solid('M-27 -112L27 -112L27 -58C27 -42 0 -30 0 -30C0 -30 -27 -42 -27 -58Z', lin(((0, '#FFE9A8'), (.5, '#EDB243'), (1, BRASS[2]))), 5, edge=.6)
                el('circle', cx=0, cy=-82, r=9.5, fill=INK)
                path('M-5 -80L5 -80L9 -54L-9 -54Z', INK)
            # handle
            with at(0, -60 if opened else 0):
                line('M-34 -166C-34 -188 34 -188 34 -166', 17)
                line('M-34 -166C-34 -188 34 -188 34 -166', 8, BRASS[1])
                line('M-28 -174C-18 -183 14 -184 26 -176', 3, '#FFF3C4')
            if not opened:
                glint('M-54 -154L50 -155', 5, .45, '#FFD0B0')


def framed_photo(x, y, s=1.0):
    """Standing brass-and-wood frame; two people and a dog as simple shapes."""
    with at(x, y, s), at(0, 0, 1, 3):
        d = box(-74, -190, 148, 190, 9)
        cast(d, 24, 8, 9, .42)
        on_top(0, 140)
        with tap('framed_photo'):
            solid(d, soft(DARKWOOD), 6, tex=grain(-74, -190, 148, 190, True))
            solid(box(-60, -176, 120, 162, 6), lin(((0, BRASS[0]), (.4, BRASS[1]), (1, BRASS[2]))), 4, edge=.5)
            v = box(-48, -164, 96, 138, 3)
            path(v, lin(((0, '#FFF3DC'), (1, '#E6C49A'))))
            with clip(v):
                path('M-50 -70C-20 -84 20 -84 50 -68L50 -20L-50 -20Z', '#C79F80')
                path('M-40 -24C-42 -72 -34 -88 -18 -90C0 -88 6 -70 6 -24Z', '#6A4A66', stroke=INK, stroke_width=3)
                el('circle', cx=-18, cy=-106, r=17, fill='#F3CDA6', stroke=INK, stroke_width=3)
                path('M-37 -108C-38 -132 2 -134 1 -106C-8 -116 -22 -118 -37 -108Z', '#6B3947', stroke=INK, stroke_width=3)
                path('M2 -24C0 -58 6 -72 20 -74C36 -72 40 -56 40 -24Z', '#8FA6A0', stroke=INK, stroke_width=3)
                el('circle', cx=20, cy=-87, r=14, fill='#F3CDA6', stroke=INK, stroke_width=3)
                path('M4 -90C4 -110 38 -110 36 -88C28 -98 14 -98 4 -90Z', '#A8692F', stroke=INK, stroke_width=3)
                for a, b in ((-24, -104), (-12, -104), (15, -86), (25, -86)):
                    el('circle', cx=a, cy=b, r=2.2, fill=INK)
                path('M-50 -170L-14 -170L-50 -80Z', '#FFFFFF', opacity=.45)
                path('M2 -170L14 -170L-46 -20L-58 -20Z', '#FFFFFF', opacity=.35)
            path(v, stroke=INK, stroke_width=4)


def mug(x, y, s=1.0):
    with at(x, y, s):
        on_top(0, 44)
        line('M20 -36C42 -38 42 -10 20 -12', 13)
        line('M20 -36C42 -38 42 -10 20 -12', 5, CREAM[1])
        solid(trap(-22, 22, -48, -19, 19, 0, 6), lin(((0, CREAM[0]), (1, CREAM[2])), 0, 0, 1, .3), 5, edge=.6)
        line('M-20 -30L20 -30', 6, TEAL[1])
        for a in (-7, 8):
            line(f'M{a} -58C{a - 9} -70 {a + 9} -80 {a} -94', 5, '#FFF6E2', .5, filter=blur(2))


def chair(x, y, s=1.0):
    """Seen from the front, a few degrees crooked: open back so the room shows through."""
    with at(x, y, s):
        contact(4, -4, 190, 24)
        for a in (-62, 48):                                            # far legs
            plank(a, -150, 15, 128, DARKWOOD, 5, 4, edge=.5)
        for a, b in ((-70, -80), (70, 80)):                            # back posts
            wood(poly([(b - 9, -352), (b + 9, -352), (a + 9, -160), (a - 9, -160)], 7), (b - 14, -352, 34, 192), OAK, 5.5, True, edge=.7)
        for a in (-36, 0, 36):                                         # spindles
            wood(poly([(a * 1.1 - 6, -300), (a * 1.1 + 6, -300), (a + 6, -180), (a - 6, -180)], 4), (a - 10, -300, 20, 120), OAK, 4.5, True, edge=.4)
        top = 'M-92 -350C-60 -376 60 -376 92 -350L88 -296C50 -312 -50 -312 -88 -296Z'
        wood(top, (-92, -372, 184, 76), OAK, 6)
        path('M0 -350C-10 -362 -26 -354 -18 -340L0 -322L18 -340C26 -354 10 -362 0 -350Z', DARKWOOD[1], stroke=INK, stroke_width=3)
        solid('M-78 -196C-60 -206 60 -206 78 -196L94 -166Q0 -154 -94 -166Z', soft(('#A9CFA6', '#6F9F86', '#3D6470')), 6,
              tex=lambda: [line(f'M{q * .84:.0f} -208L{q} -154', 6, '#E4EFC8', .45) for q in range(-88, 100, 22)])
        plank(-98, -166, 196, 25, OAK, 6)
        for a in (-90, 68):
            plank(a, -143, 22, 143, OAK, 6, 5)
        plank(-70, -70, 140, 14, OAK, 5, 4, edge=.4)


def door(x, y, s=1.0):
    """Office door, warm corridor light behind frosted glass."""
    w, h = 256, 612
    L = -w / 2
    with at(x, y, s):
        fr = poly([(L - 38, 0), (L - 38, -h - 38), (-L + 38, -h - 38), (-L + 38, 0)], 8)
        cast(fr, 26, 12, 11, .45)
        solid(fr, soft(CREAM), 6)
        line(f'M{L - 18} 0L{L - 18} {-h - 18}L{-L + 18} {-h - 18}L{-L + 18} 0', 3, INK_SOFT, .7)
        plank(L - 48, -h - 58, w + 96, 26, CREAM, 6)
        d = box(L, -h, w, h, 5)
        wood(d, (L, -h, w, h), WOOD, 6, True)
        el('rect', x=L, y=-h, width=w, height=36, fill=lin(((0, INK, .5), (1, INK, 0))), style=MULT)
        # glass
        gl = box(L + 40, -h + 44, w - 80, 214, 7)
        path(gl, lin(((0, '#F6C98A'), (.55, '#FFE3AE'), (1, '#F0B87A'))))
        with clip(gl):
            for i in range(9):
                a = L + 40 + i * 21
                el('rect', x=a, y=-h + 40, width=9, height=222, fill='#FFF6DC', opacity=.4)
                line(f'M{a} {-h + 40}L{a} {-h + 262}', 2, '#C98A55', .5)
            path(gl, stroke=SHADOW, stroke_width=22, opacity=.4, style=MULT, transform='translate(4 5)')
            path(f'M{L + 60} {-h + 40}L{L + 110} {-h + 40}L{L + 40} {-h + 262}L{L - 10} {-h + 262}Z', '#FFFFFF', opacity=.3)
        path(gl, stroke=INK, stroke_width=5)
        panel(L + 34, -h + 298, w - 68, 70)
        panel(L + 34, -h + 396, 84, 180)
        panel(-L - 118, -h + 396, 84, 180)
        plank(L, -30, w, 30, BRASS, 5, 3, edge=.5)
        solid(box(L + 14, -300, 24, 66, 9), soft(BRASS), 4.5, edge=.5)
        knob(L + 26, -278, 19)
        el('rect', x=L - 38, y=-8, width=w + 76, height=20, fill=INK, opacity=.45, filter=blur(5), style=MULT)


def letter(x, y, s=1.0):
    """Envelope that has slid under the door, lying flat on the boards."""
    with at(x, y, s):
        d = poly([(-86, -34), (74, -42), (104, 36), (-98, 44)], 5)
        path(d, SHADOW, opacity=.6, filter=blur(5), style=MULT, transform='translate(7 10)')
        with tap('letter'):
            solid(d, lin(((0, '#FFFDF2'), (1, '#F0D9B4'))), 6, lo=.2, edge=.6)
            path('M-96 42L-4 -4L102 34', '#FFF6DF', stroke=INK, stroke_width=3.5, stroke_linejoin='round')
            path('M-85 -33L4 16L73 -41Z', '#FFF9E8', stroke=INK, stroke_width=4.5, stroke_linejoin='round')
            path('M-85 -33L4 16L73 -41Z', lin(((0, SHADOW, 0), (1, SHADOW, .25))), style=MULT)
            path('M-18 10C-22 -2 -4 -10 8 -8C24 -8 32 2 26 12C22 24 6 26 -4 24C-14 22 -20 18 -18 10Z', RED[1], stroke=INK, stroke_width=4)
            path('M4 0l5 6l7 1l-5 5l1 6l-8 -2l-7 3l1 -7l-5 -5l7 -1Z', '#F08A6A')


def cat_doorstop(x, y, s=1.0):
    """Cast-iron style sleeping-proud cat in slate plum."""
    with at(x, y, s):
        contact(0, 0, 112, 14)
        d = ('M-46 0C-52 -44 -38 -70 -30 -84C-44 -100 -44 -124 -40 -146L-22 -130C-14 -134 -2 -134 6 -130L24 -146C28 -122 26 -102 14 -86'
             'C40 -70 50 -36 46 0Z')
        line('M40 -8C74 -4 78 -44 58 -52', 21)
        line('M40 -8C74 -4 78 -44 58 -52', 10, PLUM[1])
        solid(d, soft(PLUM), 6)
        for a in (-22, 6):
            line(f'M{a - 7} -108Q{a} -101 {a + 7} -108', 4, '#F6E7C8')
        path('M-12 -99L-4 -99L-8 -94Z', '#E8A0A0')
        path('M-34 -84Q-8 -70 18 -85L16 -73Q-8 -58 -34 -73Z', RED[1], stroke=INK, stroke_width=4, stroke_linejoin='round')
        knob(-8, -66, 8)
        line('M-14 0L-14 -28M10 0L10 -28', 4)


def umbrella_stand(x, y, s=1.0):
    with at(x, y, s):
        cast(box(-46, -200, 92, 190, 8), 22, 8, 9, .4)
        contact(0, 0, 110)
        for ox, rot, t in ((-20, -7, ROSE), (20, 6, TEAL)):
            with at(ox, -120, 1, rot):
                line('M0 -150L0 -196C0 -226 36 -226 34 -198', 17)
                line('M0 -150L0 -196C0 -226 36 -226 34 -198', 8, OAK[0])
                solid('M-6 -164C-22 -110 -24 -40 -14 30L14 30C24 -40 22 -110 6 -164Z', soft(t), 5, edge=.8)
                line('M-2 -150C-6 -90 -6 -40 -4 30M5 -150C10 -90 10 -40 8 30', 3, INK_SOFT)
        d = 'M-50 -150C-42 -100 -42 -50 -48 0L48 0C42 -50 42 -100 50 -150Z'

        def glaze():
            for i in range(7):
                a = -42 + i * 14
                path(f'M{a} -96L{a + 7} -84L{a} -72L{a - 7} -84Z', CREAM[0], opacity=.85)
            for yy in (-112, -56):
                line(f'M-52 {yy}L52 {yy}', 5, CREAM[0], .85)
        solid(d, lin(((0, '#6FA4BC'), (.5, '#4C7D9A'), (1, '#34507A')), 0, 0, 1, .2), 6, tex=glaze)
        solid(box(-56, -162, 112, 20, 8), soft(CREAM), 5, edge=.5)
        glint('M-34 -128C-31 -90 -31 -50 -33 -18', 5, .6)
