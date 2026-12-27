"""Ghosts: one function builds every ghost of the game from a small description (task F-36b).

The look (05 section 3, R7 section 5, 02 section 9.1):
  - A PERSON, as they were in life: their build, the clothes of their time and work, one telling object.
    The object is the thing they still hold (ghost law 4), so it is the most finished part.
  - Painted only in mint light (the one colour that belongs to ghosts): six tones from almost white (skin,
    linen) to deep sea-green (dark cloth), with a sea-green line instead of the plum line of solid things.
  - Below the hips the figure fades like an old photograph that was never fully developed: the cloth thins
    out into a few hanging threads of light and some slow specks. No legs, no feet, no bedsheet hem.
  - Small quiet face: two small dark eyes, brows, a nose line, a small mouth. No blush, no big eyes.
  - "At peace": the line and the halo turn warm (05: "the mint light becomes warm at the edges").

A ghost is a dictionary, see AMBROSE below. Pieces are looked up by name in HAIR, HATS, NECK, OVER, OBJECTS,
so a new ghost normally needs no new drawing code, and a new kind of hat or object is one small function.

    ghost(x, y, s, spec, pose)      x = middle, y = base of the neck (shoulder line), s = scale
    poses: 'lost' (stage 2-3 of 02 9.1), 'upset' (a wrong card, a conflict), 'peace' (the Farewell)
    detail=False draws stage 2 "Outline": the figure and its shape sign, no face yet.

Standard library only. The picture is solid (so it reads at phone size); the app adds see-through,
mist and the slow movement (03, 3.3).
"""
import math

from .draw import *
from .draw import _def

# ------------------------------------------------------------------ light and colour

COOL = {'white': '#FBFFFD', 'lite': '#E6FFF7', 'pale': '#C9FCEE', 'mint': '#A8F4E2', 'mid': '#8CE6D5', 'deep': '#66CFC0',
        'dark': '#45AEA3', 'line': '#22757A', 'ink': '#1C4F63', 'halo': MINT, 'rim': '#FFFFFF'}
WARM = dict(COOL, line='#9A6A2C', ink='#4A4350', halo='#FFD98C', rim='#FFF3C4', white='#FFFDF2', lite='#F4FFF2')


def _mask(y0, y1, half_w, strands):
    """Fade towards the floor: full above y0, gone at y1; a few thin threads hang lower."""
    def make(i):
        gid = i + 'g'
        out = (f'<linearGradient id="{gid}" gradientUnits="userSpaceOnUse" x1="0" y1="{y0}" x2="0" y2="{y1}">'
               f'<stop offset="0" stop-color="#fff"/><stop offset=".5" stop-color="#fff" stop-opacity=".5"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient>'
               f'<linearGradient id="{gid}2" gradientUnits="userSpaceOnUse" x1="0" y1="{y0 + 40}" x2="0" y2="{y1 + 70}">'
               f'<stop offset="0" stop-color="#fff" stop-opacity="0"/><stop offset=".3" stop-color="#fff" stop-opacity=".6"/>'
               f'<stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient>'
               f'<mask id="{i}" maskUnits="userSpaceOnUse" x="{-half_w - 300}" y="-600" width="{2 * half_w + 600}" height="{y1 + 800}">'
               f'<rect x="{-half_w - 300}" y="-600" width="{2 * half_w + 600}" height="{y1 + 600}" fill="url(#{gid})"/>')
        for sx, sw, drop in strands:
            out += f'<rect x="{sx:.0f}" y="{y0 + 40}" width="{sw:.0f}" height="{y1 - y0 + 30 + drop:.0f}" rx="{sw / 2:.0f}" fill="url(#{gid}2)"/>'
        return out + '</mask>'
    return _def(('ghostmask', y0, y1, half_w, tuple(strands)), make)


class Fig:
    """Numbers of one figure in one pose. Units are pixels at scale 1; (0, 0) is the base of the neck."""

    def __init__(self, spec, pose, T, detail):
        b = dict(head_h=92, head_w=70, neck=16, neck_w=28, shoulders=150, chest=126, waist=104, hips=118,
                 arm_w=34, upper=96, fore=88, jaw=.5)
        b.update(spec.get('build', {}))
        self.b, self.spec, self.p, self.T, self.detail = b, spec, pose, T, detail
        self.hunch = pose.get('hunch', 0)
        self.sh_y = 12 - self.hunch

    # ---- paint helpers
    def body(self, d, tone, sw=5, hi=.55, lo=.3, tex=None):
        T = self.T
        path(d, T[tone] if tone in T else tone)
        with clip(d):
            if tex:
                tex()
            if lo:
                path(d, stroke=T['dark'], stroke_width=20, opacity=lo, transform='translate(-5 -6)', stroke_linejoin='round')
            if hi:
                path(d, stroke=T['rim'], stroke_width=6, opacity=hi, transform='translate(4 4)', stroke_linejoin='round')
        if sw:
            path(d, stroke=T['line'], stroke_width=sw * 1.22, stroke_linejoin='round')

    def ln(self, d, w=3.5, tone='line', op=1.0):
        line(d, w, self.T[tone] if tone in self.T else tone, op)

    # ---- skeleton
    def shoulder(self, side):
        w = self.b['arm_w']
        return (side * (self.b['shoulders'] / 2 - w / 2 - 1), self.sh_y + w / 2 + 9)

    def arm_points(self, side):
        a1, a2 = self.p['armL' if side < 0 else 'armR']
        sx, sy = self.shoulder(side)
        ex = sx + side * math.sin(math.radians(a1)) * self.b['upper']
        ey = sy + math.cos(math.radians(a1)) * self.b['upper']
        hx = ex + side * math.sin(math.radians(a2)) * self.b['fore']
        hy = ey + math.cos(math.radians(a2)) * self.b['fore']
        return (sx, sy), (ex, ey), (hx, hy)

    def head_centre(self):
        t, dx, dy = self.p.get('head', (0, 0, 0))
        return dx, -self.b['neck'] - self.b['head_h'] / 2 + 8 + dy + self.hunch * .35, t


# ------------------------------------------------------------------ body

def _torso(f):
    b = f.b
    sw, cw, ww, hw, nw = b['shoulders'] / 2, b['chest'] / 2, b['waist'] / 2, b['hips'] / 2, b['neck_w'] / 2
    y = f.sh_y
    pts = [(-nw - 4, -6), (-sw + 16, y - 4), (-sw, y + 14), (-cw, 62), (-ww, 150), (-hw, 204),
           (hw, 204), (ww, 150), (cw, 62), (sw, y + 14), (sw - 16, y - 4), (nw + 4, -6)]
    return poly(pts, 16, 0, 0)


def _lower(f):
    """What hangs below the waist. It is long on purpose: the fade mask cuts it."""
    b, T, kind = f.b, f.T, f.spec.get('lower', 'trousers')
    hw, ww = b['hips'] / 2, b['waist'] / 2
    tone = f.spec.get('lower_tone', 'deep')
    if kind == 'trousers':
        for k in (-1, 1):
            d = poly([(k * 3, 186), (k * (hw + 1), 186), (k * (hw + 3), 560), (k * 9, 560)], 6, 0, 0)
            f.body(d, tone, 5, hi=.4)
            f.ln(f'M{k * (hw * .5 + 3):.0f} 214L{k * (hw * .5 + 6):.0f} 540', 3, 'dark', .7)      # crease
    else:                                   # skirt or the skirt of a long coat
        flare = 1.5 if kind == 'skirt' else 1.22
        d = poly([(-ww - 2, 150), (ww + 2, 150), (hw * flare, 560), (-hw * flare, 560)], 8, 0, 0)

        def folds():
            for q in (-.62, -.25, .15, .5, .8):
                f.ln(f'M{q * ww:.0f} 176Q{q * hw * 1.1:.0f} 330 {q * hw * flare * .95:.0f} 556', 3.5, 'dark', .55)
        f.body(d, tone, 5, hi=.4, tex=folds)
        if kind == 'long_coat':
            f.ln('M2 150L6 556', 4)
            for yy in (176, 216):
                el('circle', cx=-12, cy=yy, r=5.5, fill=T['pale'], stroke=T['line'], stroke_width=3)


def _arm_geo(f, side):
    S, E, Hd = f.arm_points(side)
    ux, uy = Hd[0] - E[0], Hd[1] - E[1]
    ul = math.hypot(ux, uy) or 1
    return S, E, Hd, (ux / ul, uy / ul)


def _upper_arm(f, side):
    """Shoulder to elbow. Drawn BEFORE the torso, so the shoulder joint is hidden and the arm grows out of the body."""
    T, spec, w = f.T, f.spec, f.b['arm_w']
    S, E, Hd, u = _arm_geo(f, side)
    tone = spec.get('sleeve_tone', spec.get('torso_tone', 'pale'))
    d = f'M{S[0]:.1f} {S[1]:.1f}L{E[0]:.1f} {E[1]:.1f}'
    path(d, stroke=T['line'], stroke_width=w + 12, stroke_linecap='round')
    path(d, stroke=T[tone], stroke_width=w, stroke_linecap='round')
    path(d, stroke=T['rim'], stroke_width=w * .2, stroke_linecap='round', opacity=.38, transform='translate(-5 -3)')
    if spec.get('sleeves') == 'bands':      # sleeve bands of a clerk: a dark ring round the upper arm
        ax, ay = E[0] - S[0], E[1] - S[1]
        al = math.hypot(ax, ay) or 1
        mx, my = S[0] + ax * .62, S[1] + ay * .62
        px, py = -ay / al * w / 2, ax / al * w / 2
        line(f'M{mx - px:.1f} {my - py:.1f}L{mx + px:.1f} {my + py:.1f}', 9.5, T['line'])
        line(f'M{mx - px * .8:.1f} {my - py * .8:.1f}L{mx + px * .8:.1f} {my + py * .8:.1f}', 4.5, T['deep'])


def _fore_arm(f, side):
    """Elbow to wrist, in front of the body. Returns the hand point and the direction of the forearm."""
    T, spec, w = f.T, f.spec, f.b['arm_w']
    S, E, Hd, (ux, uy) = _arm_geo(f, side)
    tone = spec.get('sleeve_tone', spec.get('torso_tone', 'pale'))
    style = spec.get('sleeves', 'plain')
    px, py = -uy * w / 2, ux * w / 2
    if style == 'rolled':                   # sleeve ends below the elbow, bare forearm
        cut = (E[0] + ux * 20, E[1] + uy * 20)
        d_arm = f'M{cut[0]:.1f} {cut[1]:.1f}L{Hd[0]:.1f} {Hd[1]:.1f}'
        path(d_arm, stroke=T['line'], stroke_width=w - 6 + 9, stroke_linecap='round')
        path(d_arm, stroke=T['lite'], stroke_width=w - 6, stroke_linecap='round')
        end = cut
    else:
        end = (Hd[0] - ux * 10, Hd[1] - uy * 10)
    d = f'M{E[0]:.1f} {E[1]:.1f}L{end[0]:.1f} {end[1]:.1f}'
    # the line starts flat at the elbow (no ring round the joint): the forearm grows out of the upper arm
    path(f'M{E[0] + ux * 2:.1f} {E[1] + uy * 2:.1f}L{end[0]:.1f} {end[1]:.1f}', stroke=T['line'], stroke_width=w + 12)
    el('circle', cx=end[0], cy=end[1], r=w / 2 + 6, fill=T['line'])
    path(d, stroke=T[tone], stroke_width=w, stroke_linecap='round')
    path(d, stroke=T['rim'], stroke_width=w * .2, stroke_linecap='round', opacity=.38, transform='translate(-4 -4)')
    f.ln(f'M{E[0] + ux * 6 - px * .5:.1f} {E[1] + uy * 6 - py * .5:.1f}l{px * .8:.1f} {py * .8:.1f}', 3, 'dark', .8)   # fold at the elbow
    if style == 'rolled':
        line(f'M{end[0] - px:.1f} {end[1] - py:.1f}L{end[0] + px:.1f} {end[1] + py:.1f}', 15, T['line'])
        line(f'M{end[0] - px:.1f} {end[1] - py:.1f}L{end[0] + px:.1f} {end[1] + py:.1f}', 8, T['white'])
    else:
        wx, wy = Hd[0] - ux * 12, Hd[1] - uy * 12
        line(f'M{wx - px:.1f} {wy - py:.1f}L{wx + px:.1f} {wy + py:.1f}', 13, T['line'])
        line(f'M{wx - px:.1f} {wy - py:.1f}L{wx + px:.1f} {wy + py:.1f}', 6.5, T['white'] if style != 'plain' else T[tone])
    return Hd, (ux, uy)


def _hand(f, Hd, u):
    T = f.T
    ang = math.degrees(math.atan2(u[1], u[0])) - 90
    with at(Hd[0] + u[0] * 5, Hd[1] + u[1] * 5, 1, ang):
        d = 'M-11 -8C-12 -15 12 -15 11 -8L12 8C12 19 -12 19 -12 8Z'
        path(d, T['lite'], stroke=T['line'], stroke_width=4.5, stroke_linejoin='round')
        if f.detail:
            line('M-3 6L-3 14M4 6L4 14', 2.5, T['mid'])


# ------------------------------------------------------------------ pieces: neck, over-clothes

def n_high_collar(f):
    """Stiff standing collar with a small dark tie: old-fashioned office dress."""
    T, nw = f.T, f.b['neck_w'] / 2
    for k in (-1, 1):
        d = poly([(k * 2, 12), (k * 3, -14), (k * (nw + 4), -24), (k * (nw + 10), 6)], 4, 0, 0)
        f.body(d, 'white', 4.5, hi=0, lo=.18)
    path('M-8 8L8 8L6 22L10 64L0 76L-10 64L-6 22Z', T['dark'], stroke=T['line'], stroke_width=4, stroke_linejoin='round')
    f.ln('M-7 22L7 22', 3)


def n_bow(f):
    T = f.T
    for k in (-1, 1):
        path(f'M0 8L{k * 26} -4L{k * 24} 22Z', T['dark'], stroke=T['line'], stroke_width=4, stroke_linejoin='round')
    el('circle', cx=0, cy=9, r=6, fill=T['deep'], stroke=T['line'], stroke_width=3.5)


def n_round_collar(f):
    """Soft round collar with a brooch."""
    T, nw = f.T, f.b['neck_w'] / 2
    for k in (-1, 1):
        d = f'M{k * 2} 2C{k * 12} -8 {k * (nw + 16)} -8 {k * (nw + 20)} 6C{k * (nw + 14)} 22 {k * 10} 26 {k * 2} 14Z'
        path(d, T['white'], stroke=T['line'], stroke_width=4, stroke_linejoin='round')
    el('ellipse', cx=0, cy=14, rx=7, ry=8, fill=T['mid'], stroke=T['line'], stroke_width=3.5)


def n_muffler(f):
    """Thick wound muffler of somebody who works outside."""
    T, nw = f.T, f.b['neck_w'] / 2
    d = poly([(-nw - 16, -14), (nw + 16, -14), (nw + 20, 14), (-nw - 20, 14)], 12, 0, 0)
    f.body(d, 'mid', 4.5, hi=.4, lo=.25, tex=lambda: [f.ln(f'M{q} -14l-5 28', 3, 'dark', .6) for q in range(-36, 44, 13)])
    d = poly([(6, 8), (30, 8), (34, 84), (10, 88)], 5, 0, 0)
    f.body(d, 'mid', 4.5, hi=.4, lo=.25)
    for q in (14, 22, 30):
        f.ln(f'M{q} 86l1 12', 3)


def o_waistcoat(f):
    b, T = f.b, f.T
    cw, ww, nw = b['chest'] / 2, b['waist'] / 2, b['neck_w'] / 2
    y = f.sh_y
    d = poly([(-nw - 12, y - 6), (-nw - 2, 0), (0, 78), (nw + 2, 0), (nw + 12, y - 6), (cw - 6, 60), (ww + 1, 150), (ww + 2, 190),
              (16, 208), (0, 190), (-16, 208), (-ww - 2, 190), (-ww - 1, 150), (-cw + 6, 60)], 5, 0, 0)
    f.body(d, f.spec.get('over_tone', 'mid'), 4.5, hi=.4, lo=.28)
    if f.detail:
        f.ln('M0 80L0 190', 3.5)
        for yy in (100, 128, 156):
            el('circle', cx=7, cy=yy, r=4.5, fill=T['white'], stroke=T['line'], stroke_width=3)
        f.ln(f'M9 130Q{ww * .45:.0f} 152 {ww * .72:.0f} 136', 3, 'white')           # watch chain
        f.ln(f'M{ww * .45:.0f} 134l{ww * .4:.0f} -3', 3.5)                              # pocket
        f.ln(f'M{-ww * .85:.0f} 134l{ww * .4:.0f} 3', 3.5)


def o_apron(f):
    """Bib apron: bib on the chest, tied at the waist, long front."""
    b, T = f.b, f.T
    ww, hw = b['waist'] / 2, b['hips'] / 2
    for k in (-1, 1):                                                              # straps
        f.ln(f'M{k * 30} 44L{k * (b["neck_w"] / 2 + 12)} {f.sh_y - 2}', 12, 'line')
        f.ln(f'M{k * 30} 44L{k * (b["neck_w"] / 2 + 12)} {f.sh_y - 2}', 5.5, 'white')
    d = poly([(-36, 40), (36, 40), (40, 150), (ww + 6, 152), (hw * 1.25, 560), (-hw * 1.25, 560), (-ww - 6, 152), (-40, 150)], 6, 0, 0)

    def tex():
        for q in (-.5, .1, .6):
            f.ln(f'M{q * ww:.0f} 176Q{q * hw:.0f} 330 {q * hw * 1.2:.0f} 556', 3.5, 'mint', .9)
    f.body(d, 'lite', 4.5, hi=.5, lo=.22, tex=tex)
    f.ln(f'M{-ww - 6:.0f} 152Q0 162 {ww + 6:.0f} 152', 4)
    if f.detail:
        d = poly([(-ww * .2, 214), (ww * .7, 214), (ww * .68, 268), (-ww * .18, 268)], 6, 0, 0)
        path(d, T['lite'], stroke=T['line'], stroke_width=3.5)


def o_coat_front(f):
    """Double-breasted front of a uniform coat: lapels and two rows of buttons."""
    b, T = f.b, f.T
    nw, cw = b['neck_w'] / 2, b['chest'] / 2
    for k in (-1, 1):
        d = poly([(k * (nw + 2), -2), (k * (nw + 30), f.sh_y + 6), (k * 8, 84), (k * 0, 60)], 4, 0, 0)
        f.body(d, 'mid', 4, hi=.3, lo=.2)
    f.ln('M2 84L4 204', 4)
    if f.detail:
        for yy in (104, 138, 172):
            for q in (-18, 24):
                el('circle', cx=q, cy=yy, r=6, fill=T['white'], stroke=T['line'], stroke_width=3)
    f.ln(f'M{-b["waist"] / 2:.0f} 152L{b["waist"] / 2:.0f} 152', 13)                 # belt
    f.ln(f'M{-b["waist"] / 2 + 3:.0f} 152L{b["waist"] / 2 - 3:.0f} 152', 6, 'mid')
    path(box(-9, 142, 22, 20, 3, 0, 0), T['white'], stroke=T['line'], stroke_width=3.5)


NECK = {'high_collar': n_high_collar, 'bow': n_bow, 'round_collar': n_round_collar, 'muffler': n_muffler}
OVER = {'waistcoat': o_waistcoat, 'apron': o_apron, 'coat_front': o_coat_front}


# ------------------------------------------------------------------ head: hair, hats, face
# All head pieces are drawn in head space: (0, 0) = middle of the head, H = head height, Wd = head width.

def _head_shape(H, Wd, jaw):
    hw = Wd / 2
    j = hw * (.72 - .26 * jaw)
    return (f'M0 {-H / 2:.1f}C{hw * 1.05:.1f} {-H / 2:.1f} {hw + 2:.1f} {-H * .2:.1f} {hw:.1f} {H * .02:.1f}'
            f'C{hw:.1f} {H * .24:.1f} {j:.1f} {H * .5:.1f} 0 {H * .5:.1f}'
            f'C{-j:.1f} {H * .5:.1f} {-hw:.1f} {H * .24:.1f} {-hw:.1f} {H * .02:.1f}'
            f'C{-hw - 2:.1f} {-H * .2:.1f} {-hw * 1.05:.1f} {-H / 2:.1f} 0 {-H / 2:.1f}Z')


def h_bald_tufts(f, H, Wd):
    """Bare crown, white tufts over the ears."""
    T = f.T
    for k in (-1, 1):
        d = (f'M{k * (Wd / 2 - 9):.0f} {-H * .3:.0f}C{k * (Wd / 2 + 9):.0f} {-H * .3:.0f} {k * (Wd / 2 + 15):.0f} {-H * .08:.0f} '
             f'{k * (Wd / 2 + 9):.0f} {H * .08:.0f}C{k * (Wd / 2 + 2):.0f} {H * .06:.0f} {k * (Wd / 2 - 3):.0f} {-H * .04:.0f} {k * (Wd / 2 - 5):.0f} {-H * .14:.0f}Z')
        path(d, T['white'], stroke=T['line'], stroke_width=4, stroke_linejoin='round')
        f.ln(f'M{k * (Wd / 2 + 2):.0f} {-H * .2:.0f}q{k * 6} 8 {k * 3} 18', 2.5, 'mid')
    f.ln(f'M-10 {-H * .43:.0f}q8 -5 18 -2', 3, 'white', .9)                           # shine on the crown


def h_side_part(f, H, Wd):
    T = f.T
    d = (f'M{-Wd / 2 - 4:.0f} {-H * .02:.0f}C{-Wd / 2 - 8:.0f} {-H * .5:.0f} {-Wd * .2:.0f} {-H * .62:.0f} {Wd * .1:.0f} {-H * .58:.0f}'
         f'C{Wd * .5:.0f} {-H * .56:.0f} {Wd / 2 + 8:.0f} {-H * .3:.0f} {Wd / 2 + 4:.0f} {-H * .02:.0f}'
         f'L{Wd / 2 - 5:.0f} {-H * .2:.0f}Q{Wd * .1:.0f} {-H * .22:.0f} {-Wd * .2:.0f} {-H * .34:.0f}Q{-Wd / 2 + 6:.0f} {-H * .26:.0f} {-Wd / 2 + 5:.0f} {-H * .12:.0f}Z')
    f.body(d, f.spec.get('hair_tone', 'dark'), 4.5, hi=.35, lo=.2)
    f.ln(f'M{-Wd * .2:.0f} {-H * .34:.0f}Q{-Wd * .1:.0f} {-H * .5:.0f} {Wd * .12:.0f} {-H * .56:.0f}', 3)


def h_bun(f, H, Wd):
    """Hair parted in the middle and drawn back, a bun on top."""
    T = f.T
    tone = f.spec.get('hair_tone', 'deep')
    f.body(ell(4, -H * .6, 20, 17), tone, 4.5, hi=.4, lo=.2)
    d = (f'M{-Wd / 2 - 5:.0f} {H * .1:.0f}C{-Wd / 2 - 12:.0f} {-H * .46:.0f} {-Wd * .25:.0f} {-H * .6:.0f} 0 {-H * .58:.0f}'
         f'C{Wd * .25:.0f} {-H * .6:.0f} {Wd / 2 + 12:.0f} {-H * .46:.0f} {Wd / 2 + 5:.0f} {H * .1:.0f}'
         f'C{Wd / 2 - 2:.0f} {-H * .12:.0f} {Wd * .3:.0f} {-H * .3:.0f} 0 {-H * .36:.0f}'
         f'C{-Wd * .3:.0f} {-H * .3:.0f} {-Wd / 2 + 2:.0f} {-H * .12:.0f} {-Wd / 2 - 5:.0f} {H * .1:.0f}Z')
    f.body(d, tone, 4.5, hi=.35, lo=.2)
    f.ln(f'M0 {-H * .57:.0f}L0 {-H * .37:.0f}', 3)
    for k in (-1, 1):
        f.ln(f'M{k * Wd * .14:.0f} {-H * .52:.0f}Q{k * Wd * .42:.0f} {-H * .4:.0f} {k * (Wd / 2 + 1):.0f} {-H * .12:.0f}', 2.5, 'dark', .8)


def h_short_back(f, H, Wd):
    """Short hair that shows only at the sides, for under a cap."""
    T = f.T
    for k in (-1, 1):
        d = (f'M{k * (Wd / 2 - 8):.0f} {-H * .26:.0f}L{k * (Wd / 2 + 6):.0f} {-H * .26:.0f}L{k * (Wd / 2 + 6):.0f} {H * .02:.0f}'
             f'L{k * (Wd / 2 - 4):.0f} {-H * .06:.0f}Z')
        path(d, T[f.spec.get('hair_tone', 'dark')], stroke=T['line'], stroke_width=4, stroke_linejoin='round')


def hat_peaked_cap(f, H, Wd):
    """Uniform cap: soft crown, band, short peak, badge."""
    T = f.T
    top = -H / 2
    d = (f'M{-Wd / 2 - 8:.0f} {top + 16:.0f}C{-Wd / 2 - 18:.0f} {top - 26:.0f} {Wd / 2 + 18:.0f} {top - 26:.0f} {Wd / 2 + 8:.0f} {top + 16:.0f}Z')
    f.body(d, 'deep', 4.5, hi=.4, lo=.2)
    d = box(-Wd / 2 - 7, top + 10, Wd + 14, 17, 5, 0, 0)
    f.body(d, 'dark', 4.5, hi=.3, lo=0)
    d = (f'M{-Wd / 2 - 12:.0f} {top + 27:.0f}Q0 {top + 20:.0f} {Wd / 2 + 12:.0f} {top + 27:.0f}Q{Wd / 2 + 16:.0f} {top + 38:.0f} {Wd / 2 + 4:.0f} {top + 40:.0f}'
         f'Q0 {top + 32:.0f} {-Wd / 2 - 4:.0f} {top + 40:.0f}Q{-Wd / 2 - 16:.0f} {top + 38:.0f} {-Wd / 2 - 12:.0f} {top + 27:.0f}Z')
    f.body(d, 'ink', 4, hi=.25, lo=0)
    el('ellipse', cx=0, cy=top + 4, rx=8, ry=9, fill=T['white'], stroke=T['line'], stroke_width=3.5)


def hat_baker_cap(f, H, Wd):
    """Low soft cap with a pleated band."""
    T = f.T
    top = -H / 2
    d = (f'M{-Wd / 2 - 4:.0f} {top + 8:.0f}C{-Wd / 2 - 34:.0f} {top - 20:.0f} {-Wd * .3:.0f} {top - 52:.0f} 0 {top - 40:.0f}'
         f'C{Wd * .3:.0f} {top - 52:.0f} {Wd / 2 + 34:.0f} {top - 20:.0f} {Wd / 2 + 4:.0f} {top + 8:.0f}Z')
    f.body(d, 'white', 4.5, hi=0, lo=.25, tex=lambda: [f.ln(f'M{q} {top + 6:.0f}Q{q * 1.5:.0f} {top - 16:.0f} {q * 1.2:.0f} {top - 36:.0f}', 3, 'mint') for q in (-22, 0, 22)])
    d = box(-Wd / 2 - 5, top + 4, Wd + 10, 19, 6, 0, 0)
    f.body(d, 'lite', 4.5, hi=0, lo=.2, tex=lambda: [f.ln(f'M{q} {top + 5:.0f}l0 17', 2.5, 'mid') for q in range(int(-Wd / 2) + 6, int(Wd / 2), 11)])


def hat_eyeshade(f, H, Wd):
    """Clerk's eyeshade: a band and a see-through peak."""
    T = f.T
    y = -H * .2
    f.ln(f'M{-Wd / 2 - 3:.0f} {y:.0f}Q0 {y - 9:.0f} {Wd / 2 + 3:.0f} {y:.0f}', 9)
    d = f'M{-Wd / 2 - 12:.0f} {y + 2:.0f}Q0 {y - 12:.0f} {Wd / 2 + 12:.0f} {y + 2:.0f}Q0 {y + 14:.0f} {-Wd / 2 - 12:.0f} {y + 2:.0f}Z'
    path(d, T['deep'], stroke=T['line'], stroke_width=4, opacity=.92)


HAIR = {'bald_tufts': h_bald_tufts, 'side_part': h_side_part, 'bun': h_bun, 'short_back': h_short_back}
HATS = {'peaked_cap': hat_peaked_cap, 'baker_cap': hat_baker_cap, 'eyeshade': hat_eyeshade}

# brows: (inner end lift, outer end lift), eyes: (open 0..1), mouth: name
FACES = {
    'lost':  {'brow': (-5, 2), 'open': .85, 'mouth': 'flat', 'gaze': (-2.5, 2)},
    'upset': {'brow': (-8, 4), 'open': .55, 'mouth': 'down', 'gaze': (0, 3)},
    'peace': {'brow': (0, 0), 'open': .8, 'mouth': 'smile', 'gaze': (0, 0)},
    'speak': {'brow': (-3, 1), 'open': 1, 'mouth': 'open', 'gaze': (0, 0)},
}


def _face(f, H, Wd):
    T, sp = f.T, f.spec.get('face', {})
    m = dict(FACES[f.p.get('face', 'lost')])
    gx, gy = f.p.get('gaze', m['gaze'])
    ex, ey = Wd * .23, H * .04
    ink = T['ink']
    for k in (-1, 1):
        # eye: small, a little taller than wide. The upper lid comes down when it is half closed.
        ry = 6.2 * m['open']
        el('ellipse', cx=k * ex + gx, cy=ey + gy + (6.2 - ry) * .6, rx=4.6, ry=max(ry, 1.6), fill=ink)
        if m['open'] > .7:
            el('circle', cx=k * ex + gx - 1.6, cy=ey + gy - 2.2, r=1.5, fill=T['white'])
        else:
            line(f'M{k * ex - 7:.1f} {ey + gy - 1:.1f}q7 -4 14 0', 3, ink)
        bi, bo = m['brow']
        by = ey - 14 - sp.get('brow_up', 0)
        line(f'M{k * (ex - 9):.1f} {by + bi:.1f}Q{k * ex:.1f} {by + (bi + bo) / 2 - 3:.1f} {k * (ex + 10):.1f} {by + bo:.1f}',
             sp.get('brow_w', 4), T['white'] if sp.get('white_brows') else ink)
        if sp.get('white_brows'):
            line(f'M{k * (ex - 9):.1f} {by + bi:.1f}Q{k * ex:.1f} {by + (bi + bo) / 2 - 3:.1f} {k * (ex + 10):.1f} {by + bo:.1f}', 1.6, T['line'], .9,
                 transform='translate(0 3)')
        if sp.get('age'):
            f.ln(f'M{k * (ex - 7):.1f} {ey + 12:.1f}q{k * 7} 4 {k * 13} 1', 2.2, 'mid')
    f.ln(f'M1 {ey + 2:.1f}q-6 {H * .15:.1f} 4 {H * .17:.1f}', 3.2)                       # nose
    my = H * .3
    if sp.get('moustache'):
        d = f'M0 {my - 9:.1f}C-8 {my - 14:.1f} -18 {my - 8:.1f} -20 {my - 3:.1f}C-12 {my - 4:.1f} -6 {my - 3:.1f} 0 {my - 5:.1f}C6 {my - 3:.1f} 12 {my - 4:.1f} 20 {my - 3:.1f}C18 {my - 8:.1f} 8 {my - 14:.1f} 0 {my - 9:.1f}Z'
        path(d, T['white'], stroke=T['line'], stroke_width=3, stroke_linejoin='round')
        my += 3
    mo = m['mouth']
    if mo == 'flat':
        line(f'M-7 {my:.1f}q7 -1.5 13 .5', 3.2, ink)
    elif mo == 'down':
        line(f'M-8 {my + 2:.1f}q8 -6 16 0', 3.2, ink)
    elif mo == 'smile':
        line(f'M-9 {my - 2:.1f}q9 7 18 0', 3.2, ink)
    elif mo == 'open':
        el('ellipse', cx=0, cy=my + 1, rx=5.5, ry=4.5, fill=ink)
    if sp.get('glasses'):                     # small oval office spectacles, low on the nose
        gy2 = ey + 5
        for k in (-1, 1):
            el('ellipse', cx=k * ex, cy=gy2, rx=11.5, ry=9, fill=T['white'], fill_opacity=.28, stroke=T['line'], stroke_width=3)
        f.ln(f'M{-ex + 11.5:.1f} {gy2 - 2:.1f}q{ex - 11.5:.1f} -5 {2 * ex - 23:.1f} 0', 3)
        for k in (-1, 1):
            f.ln(f'M{k * (ex + 11.5):.1f} {gy2 - 2:.1f}L{k * (Wd / 2 - 1):.1f} {gy2 - 6:.1f}', 2.5)


def _head(f):
    b, T = f.b, f.T
    H, Wd = b['head_h'], b['head_w']
    cx, cy, tilt = f.head_centre()
    nw = b['neck_w'] / 2
    # neck
    d = poly([(-nw, cy + H * .3), (nw, cy + H * .3), (nw + 2, 8), (-nw - 2, 8)], 4, 0, 0)
    f.body(d, 'lite', 4.5, hi=0, lo=.3)
    return H, Wd, cx, cy, tilt


def _head_draw(f, H, Wd, cx, cy, tilt):
    T = f.T
    with g(transform=f'translate({cx:.1f} {cy:.1f}) rotate({tilt:.1f} 0 {H * .4:.1f})'):
        for k in (-1, 1):                                                          # ears
            path(ell(k * (Wd / 2 + 1), H * .06, 6.5, 10), T['lite'], stroke=T['line'], stroke_width=4)
        f.body(_head_shape(H, Wd, f.b['jaw']), 'lite', 5, hi=.6, lo=.22)
        hair = f.spec.get('hair')
        if hair:
            HAIR[hair](f, H, Wd)
        if f.detail:
            _face(f, H, Wd)
        hat = f.spec.get('hat')
        if hat:
            HATS[hat](f, H, Wd)


# ------------------------------------------------------------------ objects (drawn round 0,0; about 80-110 px)

def ob_ledger(f):
    """The day book of an office: thick, cloth spine, corner pieces, a ribbon."""
    T = f.T
    path(box(-34, -46, 74, 96, 5, 0, 0), T['white'], stroke=T['line'], stroke_width=4)       # pages
    for q in (-36, -24, -12):
        f.ln(f'M38 {q + 80}l-3 0', 2, 'mid')
    d = box(-40, -50, 74, 96, 6, 0, 0)
    f.body(d, 'deep', 5, hi=.45, lo=.25)
    path(box(-40, -50, 17, 96, 5, 0, 0), T['dark'], stroke=T['line'], stroke_width=4)       # spine
    path(box(-12, -30, 34, 22, 3, 0, 0), T['white'], stroke=T['line'], stroke_width=3.5)    # label
    f.ln('M-6 -19l22 0', 2.5, 'mid')
    for a, b2 in ((34, -50), (34, 46)):
        path(f'M{a} {b2}l-16 0l16 {16 if b2 < 0 else -16}Z', T['pale'], stroke=T['line'], stroke_width=3, stroke_linejoin='round')
    path('M10 46l0 22l6 -6l6 6l0 -22Z', T['white'], stroke=T['line'], stroke_width=3, stroke_linejoin='round')


def ob_lantern(f):
    """Hand lantern with a ring handle. Its small flame is the brightest point of the figure."""
    T = f.T
    path('M-16 -40C-16 -64 16 -64 16 -40', stroke=T['line'], stroke_width=10, fill='none')
    path('M-16 -40C-16 -64 16 -64 16 -40', stroke=T['pale'], stroke_width=3.5, fill='none')
    f.body(poly([(-18, -42), (18, -42), (24, -28), (-24, -28)], 4, 0, 0), 'deep', 4.5, hi=.3, lo=0)
    d = poly([(-24, -28), (24, -28), (28, 34), (-28, 34)], 6, 0, 0)
    path(d, rad(((0, T['white']), (.45, T['lite']), (1, T['mint'])), .5, .55, .7), stroke=T['line'], stroke_width=4.5)
    path('M0 18C-9 8 -3 0 0 -12C4 0 9 8 0 18Z', T['white'], stroke=T['line'], stroke_width=2.5)
    f.ln('M-9 -28L-11 34M9 -28L11 34', 3)
    f.body(poly([(-30, 34), (30, 34), (26, 48), (-26, 48)], 4, 0, 0), 'deep', 4.5, hi=.3, lo=0)
    el('ellipse', cx=0, cy=4, rx=62, ry=62, fill=rad(((0, T['white'], .5), (1, T['white'], 0))))


def ob_rolling_pin(f):
    T = f.T
    for k in (-1, 1):
        d = box(k * 62 - 14, -7, 28, 14, 6, 0, 0)
        f.body(d, 'mid', 4, hi=.3, lo=0)
    f.body(box(-50, -15, 100, 30, 12, 0, 0), 'pale', 4.5, hi=.6, lo=.3)
    f.ln('M-34 -5l56 0', 3, 'white')


def ob_teapot(f):
    T = f.T
    path('M30 -8C56 -14 52 -30 62 -34', stroke=T['line'], stroke_width=15, fill='none', stroke_linecap='round')
    path('M30 -8C56 -14 52 -30 62 -34', stroke=T['pale'], stroke_width=7, fill='none', stroke_linecap='round')
    path('M-32 -14C-60 -18 -60 22 -32 16', stroke=T['line'], stroke_width=13, fill='none')
    path('M-32 -14C-60 -18 -60 22 -32 16', stroke=T['pale'], stroke_width=5, fill='none')
    f.body('M-36 2C-36 -26 -22 -34 0 -34C22 -34 36 -26 36 2C36 26 22 36 0 36C-22 36 -36 26 -36 2Z', 'pale', 4.5, hi=.6, lo=.3)
    f.body(poly([(-18, -38), (18, -38), (14, -30), (-14, -30)], 3, 0, 0), 'mid', 4, hi=0, lo=0)
    el('circle', cx=0, cy=-44, r=6, fill=T['white'], stroke=T['line'], stroke_width=3.5)
    f.ln('M-22 4Q0 14 22 4', 3, 'mid')


OBJECTS = {'ledger': ob_ledger, 'lantern': ob_lantern, 'rolling_pin': ob_rolling_pin, 'teapot': ob_teapot}

# ------------------------------------------------------------------ poses
# arm = (upper arm angle, forearm angle), degrees from "hanging straight down"; + is away from the body.
# hold: where the object is. 'chest' = hugged with both arms, 'low' = held in both hands in front,
#       'L' / 'R' = in that hand, 'under_L' / 'under_R' = tucked under that arm.
POSES = {
    'lost':  {'lean': 0, 'head': (-5, -3, 3), 'hunch': 7, 'armL': (8, -8), 'armR': (10, -30), 'hold': 'low', 'face': 'lost'},
    'upset': {'lean': -3, 'head': (-11, -6, 8), 'hunch': 12, 'armL': (14, -150), 'armR': (6, -20), 'hold': 'R', 'face': 'upset'},
    'peace': {'lean': 0, 'head': (3, 0, 0), 'hunch': 0, 'armL': (7, 2), 'armR': (8, -4), 'hold': 'R', 'face': 'peace', 'warm': True},
}


def ghost(x, y, s=1.0, spec=None, pose='lost', detail=True, halo=True):
    """Draws one ghost. spec: see AMBROSE. pose: a name from POSES (the spec may change each pose under 'poses')."""
    spec = spec or AMBROSE
    p = dict(POSES[pose])
    p.update(spec.get('poses', {}).get(pose, {}))
    T = WARM if p.get('warm') else COOL
    f = Fig(spec, p, T, detail)
    b = f.b
    fade0 = spec.get('fade', (205, 340))
    half = max(b['hips'], b['shoulders']) * .9
    strands = [(R.uniform(-half * .8, half * .8), R.uniform(5, 12), R.uniform(-30, 50)) for _ in range(8)]
    obj = spec.get('object')
    hold = p.get('hold', 'low')
    with at(x, y, s):
        if halo:
            el('ellipse', cx=0, cy=70, rx=b['shoulders'] * 1.6, ry=380, fill=rad(((0, T['halo'], .5), (.55, T['halo'], .2), (1, T['halo'], 0))))
        # stage 2 "Outline": not in focus yet, like a photograph that is still developing. Soft, so no blank face stares.
        soft_focus = {} if detail else {'filter': blur(2.2), 'opacity': .85}
        with g(transform=f'rotate({p.get("lean", 0)} 0 200)', mask=_mask(fade0[0], fade0[1], half, strands)), g(**soft_focus):
            # the light the figure gives off: a soft bright copy of its mass behind it
            hc = f.head_centre()
            with g(filter=blur(15), opacity=.8):
                path(_torso(f), T['lite'], stroke=T['lite'], stroke_width=30)
                path(ell(hc[0], hc[1], b['head_w'] / 2 + 6, b['head_h'] / 2 + 6), T['lite'], stroke=T['lite'], stroke_width=22)
            # a thin darker rim inside that light, so the pale figure also stands out in front of a bright window
            with g(filter=blur(5), opacity=.5, style=MULT):
                path(_torso(f), T['dark'], stroke=T['dark'], stroke_width=16)
                path(ell(hc[0], hc[1], b['head_w'] / 2 + 3, b['head_h'] / 2 + 2), T['dark'], stroke=T['dark'], stroke_width=14)
            _lower(f)
            for k in (-1, 1):
                _upper_arm(f, k)
            f.body(_torso(f), spec.get('torso_tone', 'pale'), 5, hi=.5, lo=.28)
            for name in spec.get('over', ()):
                OVER[name](f)
            H, Wd, cx, cy, tilt = _head(f)
            if spec.get('neck'):
                NECK[spec['neck']](f)
            _head_draw(f, H, Wd, cx, cy, tilt)

            def put(ox, oy, rot, sc=1.0):
                if obj:
                    with at(ox, oy, sc, rot):
                        OBJECTS[obj](f)
            hands = {}
            if hold.startswith('under_'):
                k = -1 if hold.endswith('L') else 1
                put(k * (b['chest'] / 2 + 8), 112, k * 8)
                _upper_arm(f, k)                 # the arm is in front of the thing it presses to the body
            if hold == 'chest':
                put(p.get('obj_dx', 0), p.get('obj_y', 92), p.get('obj_rot', -6))
            for k in (-1, 1):
                if hold in ('L', 'R') and (k < 0) == (hold == 'L'):
                    (_, _, Hd) = f.arm_points(k)
                    put(Hd[0] + p.get('obj_dx', 0), Hd[1] + p.get('obj_dy', 40), p.get('obj_rot', 0))
                hands[k] = _fore_arm(f, k)
            if hold == 'low':
                mx = (hands[-1][0][0] + hands[1][0][0]) / 2
                my = (hands[-1][0][1] + hands[1][0][1]) / 2
                put(mx + p.get('obj_dx', 0), my + p.get('obj_dy', 6), p.get('obj_rot', 0))
            for k in (-1, 1):
                _hand(f, *hands[k])
        # slow specks where the figure thins out
        for _ in range(16):
            a, c = R.uniform(-half * 1.1, half * 1.1), R.uniform(fade0[0] + 50, fade0[1] + 70)
            el('circle', cx=a, cy=c, r=R.uniform(1.6, 4), fill=T['white'], opacity=R.uniform(.3, .8))


# ------------------------------------------------------------------ the ghosts

# Ambrose Tilley (1897-1968), clerk of Tarn & Pell (05, case T): thin, 71, extremely shy.
# Shape sign from 05: high collar and sleeve bands. His object: the day book of the office.
AMBROSE = {
    'name': 'Ambrose Tilley',
    'build': {'head_h': 94, 'head_w': 66, 'jaw': .8, 'shoulders': 138, 'chest': 112, 'waist': 96, 'hips': 106, 'arm_w': 30, 'neck': 20, 'neck_w': 24},
    'torso_tone': 'lite', 'lower': 'trousers', 'lower_tone': 'deep',
    'over': ['waistcoat'], 'over_tone': 'mid', 'neck': 'high_collar', 'sleeves': 'bands',
    'hair': 'bald_tufts', 'face': {'glasses': True, 'age': True, 'white_brows': False, 'brow_w': 3.5},
    'object': 'ledger',
    'poses': {
        # shy: both arms hug the day book to his chest, shoulders up, he looks down and away
        'lost': {'hold': 'chest', 'armL': (30, -116), 'armR': (27, -112), 'hunch': 13, 'head': (-9, -7, 9), 'obj_y': 98, 'obj_rot': -5, 'lean': -2},
        # upset: turns away, one hand at his collar, the book pressed under the other arm
        'upset': {'hold': 'under_R', 'armL': (20, -158), 'armR': (16, -34), 'hunch': 15, 'head': (-13, -10, 11), 'lean': -5},
        # at peace: stands straight for once, the closed book held low in both hands, a small bow of the head
        'peace': {'hold': 'low', 'armL': (10, -34), 'armR': (10, -34), 'hunch': 0, 'head': (4, 0, 3), 'obj_dy': 20, 'obj_rot': 3},
    },
}

# The two below are INVENTED TEST PEOPLE. They are not in the story. They only prove that one function
# makes different ghosts.
TEST_BAKER = {
    'name': 'TEST ghost (invented): a baker',
    'build': {'head_h': 90, 'head_w': 80, 'jaw': .15, 'shoulders': 198, 'chest': 156, 'waist': 152, 'hips': 176, 'arm_w': 42, 'upper': 90, 'fore': 80, 'neck': 10, 'neck_w': 34},
    'torso_tone': 'mid', 'lower': 'skirt', 'lower_tone': 'mid',
    'over': ['apron'], 'neck': 'round_collar', 'sleeves': 'rolled',
    'hair': 'bun', 'hair_tone': 'deep', 'hat': None, 'face': {'brow_w': 4.5},
    'object': 'rolling_pin',
    'poses': {
        'lost': {'hold': 'low', 'armL': (12, -52), 'armR': (12, -52), 'hunch': 4, 'head': (6, 4, 2), 'obj_dy': 0},
        'upset': {'hold': 'R', 'armL': (30, -150), 'armR': (10, -10), 'obj_rot': 80, 'obj_dy': 30},
        'peace': {'hold': 'low', 'armL': (12, -52), 'armR': (12, -52), 'obj_dy': 0},
    },
}

TEST_WATCHMAN = {
    'name': 'TEST ghost (invented): a night watchman',
    'build': {'head_h': 92, 'head_w': 74, 'jaw': .35, 'shoulders': 194, 'chest': 150, 'waist': 136, 'hips': 148, 'arm_w': 40, 'upper': 104, 'fore': 94, 'neck': 12, 'neck_w': 32},
    'torso_tone': 'deep', 'lower': 'long_coat', 'lower_tone': 'deep',
    'over': ['coat_front'], 'neck': 'muffler', 'sleeves': 'cuffs',
    'hair': 'short_back', 'hair_tone': 'lite', 'hat': 'peaked_cap', 'face': {'moustache': True, 'age': True, 'brow_w': 5},
    'object': 'lantern',
    'poses': {
        'lost': {'hold': 'R', 'armL': (6, 0), 'armR': (34, -128), 'head': (4, 4, 0), 'hunch': 2, 'obj_dy': 52},
        'upset': {'hold': 'R', 'armL': (10, -140), 'armR': (8, 0), 'obj_dy': 56},
        'peace': {'hold': 'R', 'armL': (6, 0), 'armR': (8, 0), 'obj_dy': 56},
    },
}

GHOSTS = {'ambrose': AMBROSE, 'test_baker': TEST_BAKER, 'test_watchman': TEST_WATCHMAN}
