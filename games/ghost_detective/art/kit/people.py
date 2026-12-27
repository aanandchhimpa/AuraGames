"""Living people. For now: the dialogue portrait of Nora Quill (tasks F-36b, F-36c).

Nora (05 section 2, version 1.2): 30 years old. "A triangle on top of a square": thick dark hair cut straight at
the chin, wider at the bottom, flat fringe; round glasses; a thick mustard scarf that sits LOW, at the neck and
collar, so chin, mouth and a little neck show; plum coat; on her back a square wooden tool case with two straps;
a pencil stands in her hair. Never mint.

What makes her read as an adult (the first portrait read as a child, 09 section 11):
  - the eyes are small and sit in the middle of the head, inside the glasses, with lids
  - the face is longer than wide, with a nose line, cheek planes, a real mouth with a lower lip, a chin and a neck
  - wide coat shoulders below the scarf
Feeling is shown with mouth, brows, eye shape and the angle of the head. Each expression has ONE big sign that
still shows when the portrait is 86 px high (see EXPR).

    nora(cx, cy, s, expr)                 the bust alone; (cx, cy) = middle of the portrait oval
    portrait(cx, cy, expr, s)             the bust in the brass oval of 09 section 4.8 (236 x 256 at s = 1)
    expressions: EXPRESSIONS

Standard library only.
"""
from .draw import *

HAIR = ('#77527E', '#4E335E', '#2F2044')
SKIN = ('#F9D2AE', '#EDB78F', '#C98A78')
SCARF = ('#F7CC66', '#DFA63C', '#A8692F')
COAT_T = PLUM
STRAP = ('#B0705A', '#8A4C48', '#5A3148')
LIP, MOUTH_IN = '#963C3C', '#5A2638'

EXPRESSIONS = ('neutral', 'kind', 'thinking', 'surprised', 'worried', 'pleased')

# brow: (inner lift, outer lift) for the eye on the left and on the right of the screen; + is DOWN (screen y)
# open: how far the eyes are open (1 = normal). gaze: where the irises look. tilt: head angle in degrees.
# low: how far the lower lid is pushed up by a smile (0..1). lift: the head moves up (px). slip: glasses slide down.
# eyes: 'open' or 'happy' (closed, two arcs). mouth: see _mouth. iris: size of the iris (1 = normal).
# The one big sign of each expression at phone size:
#   neutral    level brows, level closed mouth
#   kind       head tilted, closed smile from cheek to cheek, rosy cheeks
#   thinking   eyes far to the side and up, one brow high, mouth pushed to that side
#   surprised  brows high, round eyes, mouth a dark "o", glasses slipped
#   worried    brows steep like a roof, mouth a small bow turned down, head a little down
#   pleased    eyes closed in two arcs, open smile with a white row of teeth, chin up
EXPR = {
    'neutral':   {'brow': ((0, 0), (0, 0)), 'open': 1.08, 'gaze': (0, 0), 'tilt': 0, 'low': .15, 'lift': 0, 'slip': 0,
                  'mouth': 'level', 'blush': .2},
    'kind':      {'brow': ((-3, 0), (-3, 0)), 'open': 1.0, 'gaze': (0, 0), 'tilt': -7, 'low': .75, 'lift': 0, 'slip': 0,
                  'mouth': 'smile', 'blush': .5},
    'thinking':  {'brow': ((3, 2), (-8, -6)), 'open': .86, 'gaze': (4.2, -3), 'tilt': 6, 'low': 0, 'lift': 0, 'slip': 0,
                  'mouth': 'side', 'blush': .15},
    'surprised': {'brow': ((-9, -8), (-9, -8)), 'open': 1.5, 'gaze': (0, 0), 'tilt': -1, 'low': 0, 'lift': 4, 'slip': 3,
                  'mouth': 'oh', 'blush': .15, 'iris': .8},
    'worried':   {'brow': ((-9, 4), (-9, 4)), 'open': 1.12, 'gaze': (-1.5, 1.8), 'tilt': 3, 'low': 0, 'lift': -3, 'slip': 0,
                  'mouth': 'down', 'blush': .1},
    'pleased':   {'brow': ((-5, -3), (-5, -3)), 'open': 1.0, 'gaze': (0, 0), 'tilt': 4, 'low': 1, 'lift': 3, 'slip': 0,
                  'mouth': 'grin', 'blush': .6, 'eyes': 'happy'},
}


def _eye(k, e):
    """One eye inside its lens. k = -1 left on screen, +1 right. Small, almond, with a lid: an adult eye."""
    if e.get('eyes') == 'happy':                                                           # closed by a wide smile
        line('M-9 2.5Q0 -8.5 9 2.5', 4, INK)
        line(f'M{k * 9:.1f} 2.5l{k * 3:.1f} -1', 2.6, INK)
        return
    o, (gx, gy), low = e['open'], e['gaze'], e['low']
    ir = e.get('iris', 1)
    top, bot = -6.2 * o, 4.2 * o - 4.6 * low
    d = f'M-8.5 .6Q0 {top * 2 - .6:.1f} 8.5 .6Q0 {bot * 2 - .6:.1f} -8.5 .6Z'
    path(d, '#FFFDF6')
    with clip(d):
        el('circle', cx=gx, cy=gy - .6, r=5.1 * ir, fill='#5B3A4E')
        el('circle', cx=gx, cy=gy - .6, r=2.8 * ir, fill=INK)
        el('rect', x=-9, y=top - 3, width=18, height=4.2, fill=SHADOW, opacity=.18)        # shade of the lid
        el('circle', cx=gx - 1.8, cy=gy - 2.6, r=1.5, fill='#FFFFFF')
    line(f'M-9.4 1Q0 {top * 2 - 1.2:.1f} 9.4 .8', 3.2, INK)                                 # upper lid
    line(f'M{k * 9.2:.1f} .9l{k * 2.6:.1f} -2.2', 2.4, INK)                                 # outer corner
    if low > .4:
        line(f'M-7.4 {1.2 - 1.6 * low:.1f}Q0 {bot * 2:.1f} 7.4 {1.2 - 1.6 * low:.1f}', 2, '#A8665E', .9)   # smiling lower lid
    else:
        line(f'M-5.6 {bot + 1.4:.1f}Q0 {bot * 2 - .2:.1f} 5.6 {bot + 1.4:.1f}', 1.5, '#B87868', .7)


def _mouth(kind, y=25.0):
    """The mouth, round (0, y). Lips are a dark rose line; an open mouth is dark inside. A short shade below is the lower lip."""
    def lower(x0, x1, yy, op=.55):
        line(f'M{x0} {yy}Q{(x0 + x1) / 2} {yy + 2.4} {x1} {yy}', 2.4, SKIN[2], op)
    if kind == 'level':                      # calm, a little dry: level, one corner a hair higher
        line(f'M-9.5 {y}Q-2 {y + 1.6} 9.5 {y - .8}', 4.6, LIP)
        lower(-5, 5, y + 5.6)
    elif kind == 'smile':                    # closed, from cheek to cheek, with a fold at each corner
        line(f'M-14 {y - 4.5}Q0 {y + 8} 14 {y - 4.5}', 4.8, LIP)
        for k in (-1, 1):
            line(f'M{k * 14.5} {y - 8}q{k * 3.5} 3 {k * .5} 6.5', 2.6, SKIN[2], .9)
        lower(-5, 5, y + 7.5, .5)
    elif kind == 'side':                     # pressed together and pushed to the side she looks to
        line(f'M-3 {y + 1.5}Q5 {y + 1.5} 11.5 {y - 4}', 4.8, LIP)
        line(f'M12 {y - 7.5}q3.5 3 .5 6.5', 2.6, SKIN[2], .9)
        lower(0, 8, y + 5.5)
    elif kind == 'oh':                       # a small dark "o"
        el('ellipse', cx=0, cy=y + 2.5, rx=5.8, ry=7.4, fill=MOUTH_IN, stroke=LIP, stroke_width=3.2)
        el('ellipse', cx=0, cy=y + 6, rx=3.4, ry=3, fill='#C96A6A', opacity=.8)
    elif kind == 'down':                     # a small bow turned down, the lower lip pushed up
        line(f'M-9.5 {y + 4.5}Q0 {y - 5} 9.5 {y + 4.5}', 4.8, LIP)
        lower(-5, 5, y + 6.5, .7)
    elif kind == 'grin':                     # open smile: a white row of teeth over a dark mouth
        d = f'M-15 {y - 5.5}Q0 {y - 1} 15 {y - 5.5}Q13 {y + 10.5} 0 {y + 10.5}Q-13 {y + 10.5} -15 {y - 5.5}Z'
        path(d, MOUTH_IN)
        with clip(d):
            el('rect', x=-16, y=y - 7, width=32, height=8.4, fill='#FFFDF6')
            el('ellipse', cx=0, cy=y + 11, rx=7, ry=4, fill='#C96A6A')
        path(d, stroke=LIP, stroke_width=3.4, stroke_linejoin='round')
        for k in (-1, 1):
            line(f'M{k * 16} {y - 9.5}q{k * 3.5} 3 {k * .5} 6.5', 2.6, SKIN[2], .9)


def nora(cx, cy, s=1.0, expr='neutral'):
    """Head, neck and shoulders. Made for the inner oval of the portrait (196 x 216) at s = 1."""
    e = EXPR[expr]
    with at(cx, cy, s):
        # ---- wooden tool case on her back: its square top shows beside the hair, behind both shoulders
        plank(-94, 32, 188, 100, OAK, 5, 6)
        for q in (-94, 78):
            solid(box(q, 32, 16, 18, 3), soft(BRASS), 3.5, edge=.4)
        with at(0, 8):
            # ---- coat: wide, straight shoulders (the "square")
            d = poly([(-112, 124), (-104, 70), (-64, 50), (64, 50), (104, 70), (112, 124)], 14)
            solid(d, soft(COAT_T), 5.5, lo=.35)
            for k in (-1, 1):
                line(f'M{k * 58} 58Q{k * 76} 80 {k * 80} 124', 3.5, COAT_T[2], .8)         # shoulder seam
                sd = poly([(k * 40, 52), (k * 58, 50), (k * 68, 124), (k * 48, 124)], 3)   # case straps
                solid(sd, soft(STRAP), 4.5, edge=.5)
                solid(box(k * 58 - 12, 92, 24, 15, 3), soft(BRASS), 3.5, edge=.4)
            for k in (-1, 1):                                                              # lapels
                path(poly([(k * 4, 70), (k * 34, 62), (k * 22, 106), (k * 3, 114)], 4), COAT_T[0], stroke=INK, stroke_width=4, stroke_linejoin='round')
            el('circle', cx=0, cy=118, r=5, fill=BRASS[1], stroke=INK, stroke_width=3)

        # the coat collar stands up behind the neck, so the case does not show round the neck
        solid(poly([(-46, 40), (46, 40), (66, 76), (-66, 76)], 8), soft(COAT_T), 5, lo=.3)
        # ---- neck: a short column from the chin into the scarf. It does not turn with the head.
        neck = 'M-15 26L15 26L17 66L-17 66Z'
        path(neck, lin(((0, SKIN[2]), (.45, SKIN[1]), (1, SKIN[1]))))
        line('M-15 34L-17 66M15 34L17 66', 4, INK)

        with g(transform=f'translate(0 {-e["lift"]}) rotate({e["tilt"]} 0 34)'):
            # ---- hair behind the face: the "triangle", cut straight at the chin
            back = 'M0 -92C34 -92 48 -68 54 -34L74 30Q0 37 -74 30L-54 -34C-48 -68 -34 -92 0 -92Z'
            solid(back, soft(HAIR, .3), 5.5, hi=.3, lo=.3)
            path('M-34 0L34 0L40 33Q0 37 -40 33Z', HAIR[2])                                 # the dark inside of the hair, beside the jaw
            # ---- face: longer than wide, with a chin
            face = 'M-33 -50C-35 -18 -33 6 -25 22C-17 35 -8 41 0 41C8 41 17 35 25 22C33 6 35 -18 33 -50Z'
            solid(face, lin(((0, SKIN[0]), (.7, SKIN[1]), (1, SKIN[2]))), 4.5, hi=.3, lo=.2, edge=.6)
            with clip(face):
                el('rect', x=-40, y=-54, width=80, height=17, fill=SHADOW, opacity=.3, style=MULT, filter=blur(3))   # fringe shadow
                for k in (-1, 1):
                    el('ellipse', cx=k * 34, cy=4, rx=11, ry=30, fill=SHADOW, opacity=.2, style=MULT, filter=blur(4))  # cheek planes
                    el('ellipse', cx=k * 20, cy=11, rx=9, ry=5.5, fill='#E8806C', opacity=e['blush'], filter=blur(2))
            # nose: bridge and tip, a little to one side (the head is turned a few degrees)
            line('M-2.5 -8Q-5.5 3 -6 8.5Q-3.5 13 2.5 11.5', 3, INK_SOFT)
            line('M3.2 9.9q1.6 .8 2 2.4', 2.2, INK_SOFT, .8)
            _mouth(e['mouth'])
            # ---- eyes, glasses
            gy = -11
            for k in (-1, 1):
                with at(k * 18.5, gy):
                    _eye(k, e)
            gs = e['slip']
            for k in (-1, 1):
                path(ell(k * 18.5, gy + gs + 1, 15.5, 15.5), '#FFFFFF', opacity=.1)
                path(ell(k * 18.5, gy + gs + 1, 15.5, 15.5), stroke=INK, stroke_width=3.8)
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
                side = (f'M{k * 30} -52C{k * 44} -50 {k * 50} -34 {k * 54} -12L{k * 74} 30L{k * 37} 34'
                        f'C{k * 38} 16 {k * 36} -8 {k * 33} -30Z')
                path(side, lin(((0, HAIR[0]), (.5, HAIR[1]), (1, HAIR[2])), 0, 0, .3, 1))
                line(f'M{k * 33} -32C{k * 36} -8 {k * 38} 16 {k * 37} 34', 4, INK)
                line(f'M{k * 46} -22Q{k * 53} 4 {k * 56} 30', 3, HAIR[2], .8)
                line(f'M{k * 74} 30Q{k * 56} 33.5 {k * 37} 34', 5, INK)                     # the straight cut
            # ---- brows: drawn last and thick. They are the part of the face that is read first at phone size.
            for i, k in enumerate((-1, 1)):
                bi, bo = e['brow'][i]
                by = gy - 21
                line(f'M{k * 7:.1f} {by + .5 + bi:.1f}Q{k * 19:.1f} {by - 5 + (bi + bo) / 2:.1f} {k * 31:.1f} {by + 1 + bo:.1f}', 6.4, HAIR[2])
            # pencil in the hair, like a small feather
            line('M27 -64L43 -102', 12, INK)
            line('M27 -64L43 -102', 6, '#F0A23F')
            line('M40 -94.5L43 -102', 6, '#F7D9B0')
            line('M42.3 -100.2L43 -102', 4, INK)

        # ---- scarf: thick, wound twice, LOW at the neck and on the collar (05, 2.4 version 1.2). It does not turn with the head.
        def knit(x0, x1, y0, y1, lean=4):
            return lambda: [line(f'M{q} {y0}q{lean} {(y1 - y0) / 2:.0f} 0 {y1 - y0}', 2.6, SCARF[2], .6) for q in range(x0, x1, 9)]
        with at(0, 8):
            lo = poly([(-54, 56), (54, 56), (62, 84), (-62, 84)], 14)
            solid(lo, soft(SCARF), 5, tex=knit(-62, 68, 52, 90, -4), lo=.35)
            up = 'M-44 46C-40 36 -22 42 0 47C22 42 40 36 44 46C49 54 47 63 40 66Q0 75 -40 66C-47 63 -49 54 -44 46Z'
            solid(up, soft(SCARF), 5, tex=knit(-56, 60, 32, 80), lo=.3)
            tail = poly([(-52, 74), (-29, 76), (-28, 120), (-49, 118)], 6)
            solid(tail, soft(SCARF), 5, tex=knit(-52, -22, 72, 126, 0), lo=.3)
            for q in (-45, -38, -32):
                line(f'M{q} 119l0 8', 3, INK)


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
            nora(0, 16, 1.0, expr)
            path(e, stroke=SHADOW, stroke_width=22, opacity=.3, style=MULT)
        path(e, stroke=INK, stroke_width=5)
