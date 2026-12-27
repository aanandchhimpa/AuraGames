"""Living people. For now: the dialogue portrait of Nora Quill (task F-36b).

Nora (05 section 2): 30 years old. "A triangle on top of a square": thick dark hair cut straight at the chin,
wider at the bottom, flat fringe; round glasses; a thick mustard scarf that hides mouth and neck; plum coat;
on her back a square wooden tool case with two straps; a pencil stands in her hair. Never mint.

What makes her read as an adult here (the first portrait read as a child, 09 section 11):
  - the eyes are small and sit in the middle of the head, inside the glasses, with lids
  - the face is longer than wide, with a nose line and cheek planes
  - the head takes less than half of the frame: scarf-wrapped neck, wide coat shoulders, case straps
Feeling is shown with brows, lids, gaze and the angle of the head (R7 section 5): the mouth stays hidden.

    nora(cx, cy, s, expr)                 the bust alone; (cx, cy) = middle of the portrait oval
    portrait(cx, cy, expr, s)             the bust in the brass oval of 09 section 4.8 (236 x 256 at s = 1)
    expressions: 'neutral', 'thinking', 'surprised', 'kind'

Standard library only.
"""
from .draw import *

HAIR = ('#77527E', '#4E335E', '#2F2044')
SKIN = ('#F9D2AE', '#EDB78F', '#C98A78')
SCARF = ('#F7CC66', '#DFA63C', '#A8692F')
COAT_T = PLUM
STRAP = ('#B0705A', '#8A4C48', '#5A3148')

# brow: (inner lift, outer lift) for her right and left eye (left and right on screen); + is DOWN (screen y)
# open: how far the eyes are open (1 = normal). gaze: where the irises look. tilt: head angle in degrees.
# low: how far the lower lid is pushed up by a smile (0..1). lift: the head moves up (px). slip: glasses slide down.
EXPR = {
    'neutral':   {'brow': ((-1.5, 0), (-1.5, 0)), 'open': 1.1, 'gaze': (0, 0), 'tilt': 0, 'low': .22, 'lift': 0, 'slip': 0},
    'thinking':  {'brow': ((2, 1), (-6, -3)), 'open': .82, 'gaze': (3.2, -2.2), 'tilt': 5, 'low': 0, 'lift': 0, 'slip': 0},
    'surprised': {'brow': ((-6, -5), (-6, -5)), 'open': 1.38, 'gaze': (0, 0), 'tilt': -2, 'low': 0, 'lift': 3, 'slip': 2.5},
    'kind':      {'brow': ((-3.5, 1), (-3.5, 1)), 'open': 1.08, 'gaze': (0, 0), 'tilt': -6, 'low': .8, 'lift': 0, 'slip': 0},
}


def _eye(k, e):
    """One eye inside its lens. k = -1 left on screen, +1 right. Small, almond, with a lid: an adult eye."""
    o, (gx, gy), low = e['open'], e['gaze'], e['low']
    top, bot = -6.2 * o, 4.2 * o - 4.6 * low
    d = f'M-8.5 .6Q0 {top * 2 - .6:.1f} 8.5 .6Q0 {bot * 2 - .6:.1f} -8.5 .6Z'
    path(d, '#FFFDF6')
    with clip(d):
        el('circle', cx=gx, cy=gy - .6, r=5.1, fill='#5B3A4E')
        el('circle', cx=gx, cy=gy - .6, r=2.6, fill=INK)
        el('rect', x=-9, y=top - 3, width=18, height=4.2, fill=SHADOW, opacity=.18)        # shade of the lid
        el('circle', cx=gx - 1.8, cy=gy - 2.6, r=1.5, fill='#FFFFFF')
    line(f'M-9.4 1Q0 {top * 2 - 1.2:.1f} 9.4 .8', 3, INK)                                   # upper lid
    line(f'M{k * 9.2:.1f} .9l{k * 2.6:.1f} -2.2', 2.4, INK)                                 # outer corner
    if low > .4:
        line(f'M-7.4 {1.2 - 1.6 * low:.1f}Q0 {bot * 2:.1f} 7.4 {1.2 - 1.6 * low:.1f}', 2, '#A8665E', .9)   # smiling lower lid
    else:
        line(f'M-5.6 {bot + 1.4:.1f}Q0 {bot * 2 - .2:.1f} 5.6 {bot + 1.4:.1f}', 1.5, '#B87868', .7)


def nora(cx, cy, s=1.0, expr='neutral'):
    """Head and shoulders. Fits the inner oval of the portrait (196 x 216 at s = 1)."""
    e = EXPR[expr]
    with at(cx, cy, s):
        # ---- wooden tool case on her back: its square top shows behind both shoulders
        plank(-90, 30, 180, 80, OAK, 5, 6)
        for q in (-90, 74):
            solid(box(q, 30, 16, 18, 3), soft(BRASS), 3.5, edge=.4)
        # ---- coat: wide, straight shoulders (the "square")
        d = poly([(-112, 124), (-104, 70), (-64, 50), (64, 50), (104, 70), (112, 124)], 14)
        solid(d, soft(COAT_T), 5.5, lo=.35)
        for k in (-1, 1):
            line(f'M{k * 58} 58Q{k * 76} 80 {k * 80} 124', 3.5, COAT_T[2], .8)             # shoulder seam
            # case straps over the shoulders
            sd = poly([(k * 38, 52), (k * 56, 50), (k * 66, 124), (k * 46, 124)], 3)
            solid(sd, soft(STRAP), 4.5, edge=.5)
            solid(box(k * 56 - 12 - (0 if k > 0 else 0), 88, 24, 15, 3), soft(BRASS), 3.5, edge=.4)
        # lapels below the scarf
        for k in (-1, 1):
            path(poly([(k * 4, 66), (k * 34, 60), (k * 22, 104), (k * 3, 112)], 4), COAT_T[0], stroke=INK, stroke_width=4, stroke_linejoin='round')
        el('circle', cx=0, cy=116, r=5, fill=BRASS[1], stroke=INK, stroke_width=3)

        with g(transform=f'translate(0 {-e["lift"]}) rotate({e["tilt"]} 0 30)'):
            # ---- hair behind the face: the "triangle", cut straight at the chin
            back = 'M0 -92C34 -92 48 -68 54 -34L74 30Q0 40 -74 30L-54 -34C-48 -68 -34 -92 0 -92Z'
            solid(back, soft(HAIR, .3), 5.5, hi=.3, lo=.3)
            # ---- neck (almost hidden) and face: longer than wide
            path('M-17 20L17 20L19 56L-19 56Z', SKIN[2])
            face = 'M-33 -50C-35 -18 -33 6 -24 22C-16 34 -8 40 0 40C8 40 16 34 24 22C33 6 35 -18 33 -50Z'
            solid(face, lin(((0, SKIN[0]), (.7, SKIN[1]), (1, SKIN[2]))), 4.5, hi=.3, lo=.2, edge=.6)
            with clip(face):
                el('rect', x=-40, y=-54, width=80, height=17, fill=SHADOW, opacity=.3, style=MULT, filter=blur(3))   # fringe shadow
                for k in (-1, 1):
                    el('ellipse', cx=k * 34, cy=4, rx=11, ry=30, fill=SHADOW, opacity=.2, style=MULT, filter=blur(4))  # cheek planes
                    el('ellipse', cx=k * 21, cy=7, rx=9, ry=5, fill='#E8806C', opacity=.22 + .2 * e['low'], filter=blur(2))
            # nose: bridge and tip, a little to one side (the head is turned a few degrees)
            line('M-2.5 -13Q-5.5 -2 -6 4Q-3.5 8.5 2.5 7', 3, INK_SOFT)
            line('M3.2 5.4q1.6 .8 2 2.4', 2.2, INK_SOFT, .8)
            # ---- eyes, brows, glasses
            gy = -15
            for i, k in enumerate((-1, 1)):
                with at(k * 18.5, gy):
                    _eye(k, e)
                bi, bo = e['brow'][i]
                by = gy - 20.5
                line(f'M{k * 8:.1f} {by + .5 + bi:.1f}Q{k * 19:.1f} {by - 5 + (bi + bo) / 2:.1f} {k * 30:.1f} {by + 1 + bo:.1f}', 4.4, HAIR[2])
            gs = e['slip']
            for k in (-1, 1):
                path(ell(k * 18.5, gy + gs + 1, 15.5, 15.5), '#FFFFFF', opacity=.1)
                path(ell(k * 18.5, gy + gs + 1, 15.5, 15.5), stroke=INK, stroke_width=3.6)
                line(f'M{-27 + k * 18.5:.1f} {gy + gs - 6:.1f}q2 -5 7 -7', 2, '#FFFFFF', .7)       # glint on the glass
                line(f'M{k * 34:.1f} {gy + gs - 1:.1f}L{k * 40:.1f} {gy + gs - 4:.1f}', 3, INK)
            line(f'M-3.4 {gy + gs - 2:.1f}Q0 {gy + gs - 5.5:.1f} 3.4 {gy + gs - 2:.1f}', 3.4, INK)
            # ---- hair in front: flat fringe and the two straight sides
            fringe = 'M-40 -30C-42 -64 -24 -84 0 -84C24 -84 42 -64 40 -30L34 -44Q0 -48 -34 -44Z'
            path(fringe, HAIR[1])
            with clip(fringe):
                for q, t in ((-28, -74), (-12, -82), (6, -84), (24, -78)):
                    line(f'M{q * .6:.0f} {t}Q{q} -62 {q * 1.1:.0f} -44', 3, HAIR[2], .7)
                line('M-30 -62Q-12 -76 12 -72', 8, HAIR[0], .7)
            line('M-34 -44Q0 -48 34 -44', 4, INK)
            line('M-12 -46.5l1 5M9 -46.8l-1 4', 2.5, INK)
            for k in (-1, 1):
                side = (f'M{k * 30} -52C{k * 44} -50 {k * 50} -34 {k * 54} -12L{k * 74} 30L{k * 38} 35'
                        f'C{k * 39} 16 {k * 36} -8 {k * 33} -30Z')
                path(side, lin(((0, HAIR[0]), (.5, HAIR[1]), (1, HAIR[2])), 0, 0, .3, 1))
                line(f'M{k * 33} -32C{k * 36} -8 {k * 39} 16 {k * 38} 35', 4, INK)
                line(f'M{k * 46} -22Q{k * 53} 4 {k * 56} 30', 3, HAIR[2], .8)
            line('M-74 30Q0 40 74 30', 5, INK)                                              # the straight cut
            # pencil in the hair, like a small feather
            line('M30 -62L60 -104', 12, INK)
            line('M30 -62L60 -104', 6, '#F0A23F')
            line('M54 -95L60 -104', 6, '#F7D9B0')
            line('M58.6 -102L60 -104', 4, INK)

        # ---- scarf: thick, wound twice, hides mouth and neck. Drawn last: it does not turn with the head.
        def knit(x0, x1, y0, y1, lean=4):
            return lambda: [line(f'M{q} {y0}q{lean} {(y1 - y0) / 2:.0f} 0 {y1 - y0}', 2.6, SCARF[2], .6) for q in range(x0, x1, 9)]
        lo = poly([(-50, 42), (50, 42), (58, 72), (-58, 72)], 14)
        solid(lo, soft(SCARF), 5, tex=knit(-58, 64, 40, 78, -4), lo=.35)
        up = 'M-42 26C-38 13 -20 17 0 20C20 17 38 13 42 26C47 36 44 48 38 52Q0 60 -38 52C-44 48 -47 36 -42 26Z'
        solid(up, soft(SCARF), 5, tex=knit(-56, 60, 10, 66), lo=.3)
        tail = poly([(-50, 64), (-27, 66), (-26, 114), (-47, 112)], 6)
        solid(tail, soft(SCARF), 5, tex=knit(-50, -20, 62, 120, 0), lo=.3)
        for q in (-43, -36, -30):
            line(f'M{q} 113l0 8', 3, INK)


def portrait(cx, cy, expr='neutral', s=1.0):
    """The dialogue portrait of 09 section 4.8: brass oval 236 x 256, Nora inside."""
    with at(cx, cy, s):
        d = ell(0, 0, 118, 128)
        path(d, SHADOW, opacity=.6, filter=blur(10), style=MULT, transform='translate(6 14)')
        path(ell(0, 9, 118, 128), BRASS[2], stroke=INK, stroke_width=6)
        path(d, tone(BRASS), stroke=INK, stroke_width=6)
        line('M-96 -60Q-70 -112 -10 -120', 5, '#FFF6D8', .7)
        e = ell(0, 0, 98, 108)
        path(e, lin(((0, '#F3C98A'), (1, '#8DB5AE'))), stroke=INK, stroke_width=5)
        with clip(e):
            el('ellipse', cx=-10, cy=-30, rx=90, ry=80, fill=rad((((0, '#FFE9B8', .7)), (1, '#FFE9B8', 0))))
            nora(0, 10, .86, expr)
            path(e, stroke=SHADOW, stroke_width=22, opacity=.3, style=MULT)
        path(e, stroke=INK, stroke_width=5)
