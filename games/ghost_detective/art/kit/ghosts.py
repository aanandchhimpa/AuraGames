"""Ghosts: one function builds every ghost of the game from a small description (task F-36b).

The look (05 section 3, R7 section 5, 02 section 9.1):
  - A PERSON, as they were in life: their build, the clothes of their time and work, one telling object.
    The object is the thing they still hold (ghost law 4), so it is the most finished part.
  - Painted only in mint light (the one colour that belongs to ghosts): six tones from almost white (skin,
    linen) to deep sea-green (dark cloth), with a sea-green line instead of the plum line of solid things.
  - Below the hips the figure fades like an old photograph that was never fully developed: the cloth thins
    out into a few hanging threads of light and some slow specks. No legs, no feet, no bedsheet hem.
  - Small quiet face: two small dark eyes, brows, a nose line, a small mouth. No blush, no big eyes.
  - "At peace": warm at the edges (05). The figure stays mint; a warm rim, a soft warm light from above, a small smile.
  - Line: the outer shapes carry a 7 px sea-green line and the whole figure one more line round its outside,
    so a ghost is as heavy on the page as the furniture. Sleeves bend at the elbow, hands have a thumb.

A ghost is a dictionary, see AMBROSE below. Pieces are looked up by name in HAIR, HATS, NECK, OVER, OBJECTS,
so a new ghost normally needs no new drawing code, and a new kind of hat or object is one small function.

    ghost(x, y, s, spec, pose)      x = middle, y = base of the neck (shoulder line), s = scale
    poses: 'lost' (stage 2-3 of 02 9.1), 'upset' (a wrong card, a conflict), 'peace' (the Farewell);
           a ghost may add its own, as Ambrose adds 'hide'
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
# "At peace" (05: "the mint light becomes warm at the edges"): the figure STAYS mint. Only the light on it changes:
# the small lit edges inside the shapes turn warm, a warm rim lies round the whole figure, strongest at the top,
# and a soft warm light falls from above. The line stays sea-green.
WARM = dict(COOL, rim='#FFE3A0', halo='#FFD98C')
AMBER = '#FFB84D'
ORDER = ('white', 'lite', 'pale', 'mint', 'mid', 'deep', 'dark')
LW = 1.42          # line weight of the outer shapes: 5 x 1.42 = 7 px, the weight of the furniture (6 px at their scale .8-1)
LD = 1.3           # the same for the small lines inside


def _silhouette(colour, grow, soften=0.0):
    """Filter: the flat shape of everything in the group, grown by `grow` px, in one colour."""
    def make(i):
        b = f'<feGaussianBlur stdDeviation="{soften}"/>' if soften else ''
        return (f'<filter id="{i}" filterUnits="userSpaceOnUse" x="-420" y="-420" width="840" height="1300">'
                f'<feMorphology in="SourceAlpha" operator="dilate" radius="{grow}" result="m"/>'
                f'<feFlood flood-color="{colour}" result="f"/><feComposite in="f" in2="m" operator="in"/>{b}</filter>')
    return _def(('ghostsil', colour, grow, soften), make)


def _top_mask(y0, y1, lo=0.0):
    """Mask: full at y0 and above, `lo` at y1 and below. For light that comes from above."""
    def make(i):
        return (f'<linearGradient id="{i}g" gradientUnits="userSpaceOnUse" x1="0" y1="{y0}" x2="0" y2="{y1}">'
                f'<stop offset="0" stop-color="#fff"/><stop offset="1" stop-color="#fff" stop-opacity="{lo}"/></linearGradient>'
                f'<mask id="{i}" maskUnits="userSpaceOnUse" x="-420" y="-420" width="840" height="1300">'
                f'<rect x="-420" y="-420" width="840" height="1300" fill="url(#{i}g)"/></mask>')
    return _def(('ghosttop', y0, y1, lo), make)


def _outside(d):
    """Clip: everywhere except inside the shape d."""
    return _def(('ghostout', d), lambda i: f'<clipPath id="{i}"><path clip-rule="evenodd" d="M-600 -600H600V1400H-600Z{d}"/></clipPath>')


def _limb(p0, p1, r0, r1):
    """A sleeve piece: round at both ends, r0 wide at p0 and r1 wide at p1."""
    ux, uy = p1[0] - p0[0], p1[1] - p0[1]
    ln_ = math.hypot(ux, uy) or 1
    nx, ny = -uy / ln_, ux / ln_
    return (f'M{p0[0] + nx * r0:.1f} {p0[1] + ny * r0:.1f}L{p1[0] + nx * r1:.1f} {p1[1] + ny * r1:.1f}'
            f'A{r1:.1f} {r1:.1f} 0 0 0 {p1[0] - nx * r1:.1f} {p1[1] - ny * r1:.1f}'
            f'L{p0[0] - nx * r0:.1f} {p0[1] - ny * r0:.1f}A{r0:.1f} {r0:.1f} 0 0 0 {p0[0] + nx * r0:.1f} {p0[1] + ny * r0:.1f}Z')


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
        if tone in ORDER:                   # form: the light comes from the top left, as on the furniture
            i = ORDER.index(tone)
            fill = lin(((0, T[ORDER[max(i - 1, 0)]]), (.5, T[tone]), (1, T[ORDER[min(i + 1, 6)]])), 0, 0, .45, 1)
        else:
            fill = T.get(tone, tone)
        path(d, fill)
        with clip(d):
            if tex:
                tex()
            if lo:
                path(d, stroke=T['dark'], stroke_width=24, opacity=lo * 1.25, transform='translate(-5 -6)', stroke_linejoin='round')
            if hi:
                path(d, stroke=T['rim'], stroke_width=7, opacity=hi, transform='translate(5 5)', stroke_linejoin='round')
        if sw:
            path(d, stroke=T['line'], stroke_width=sw * LW, stroke_linejoin='round')

    def ln(self, d, w=3.5, tone='line', op=1.0):
        line(d, w * LD, self.T[tone] if tone in self.T else tone, op)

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


def _sleeve_tone(f):
    return f.spec.get('sleeve_tone', f.spec.get('torso_tone', 'pale'))


def _upper_arm(f, side):
    """Shoulder to elbow: a sleeve that is wide at the shoulder and narrower at the elbow.
    Drawn BEFORE the torso, so the shoulder joint is hidden and the arm grows out of the body."""
    T, spec, w = f.T, f.spec, f.b['arm_w']
    S, E, Hd, u = _arm_geo(f, side)
    d = _limb(S, E, w / 2 + 3, w / 2)
    path(d, T[_sleeve_tone(f)], stroke=T['line'], stroke_width=5 * LW, stroke_linejoin='round')
    ax, ay = E[0] - S[0], E[1] - S[1]
    al = math.hypot(ax, ay) or 1
    ax, ay = ax / al, ay / al
    nx, ny = -ay, ax
    with clip(d):
        path(d, stroke=T['dark'], stroke_width=16, opacity=.3, transform='translate(-5 -5)')
        path(d, stroke=T['rim'], stroke_width=6, opacity=.5, transform='translate(5 4)')
    if spec.get('sleeves') == 'bands':
        # sleeve garter of a clerk: a broad dark band that pinches the sleeve, the cloth puffs out above it
        t = al * .56
        mx, my = S[0] + ax * t, S[1] + ay * t
        hw = w / 2 + 1
        puff = (f'M{mx - nx * hw - ax * 22:.1f} {my - ny * hw - ay * 22:.1f}Q{mx - nx * (hw + 9) - ax * 8:.1f} {my - ny * (hw + 9) - ay * 8:.1f} {mx - nx * (hw - 2):.1f} {my - ny * (hw - 2):.1f}'
                f'L{mx + nx * (hw - 2):.1f} {my + ny * (hw - 2):.1f}Q{mx + nx * (hw + 9) - ax * 8:.1f} {my + ny * (hw + 9) - ay * 8:.1f} {mx + nx * hw - ax * 22:.1f} {my + ny * hw - ay * 22:.1f}Z')
        path(puff, T[_sleeve_tone(f)], stroke=T['line'], stroke_width=5 * LW, stroke_linejoin='round')
        f.ln(f'M{mx - ax * 16:.1f} {my - ay * 16:.1f}l{ax * 10:.1f} {ay * 10:.1f}', 2.5, 'mid')
        band = f'M{mx - nx * (hw - 1):.1f} {my - ny * (hw - 1):.1f}L{mx + nx * (hw - 1):.1f} {my + ny * (hw - 1):.1f}'
        path(band, stroke=T['line'], stroke_width=20, stroke_linecap='round')
        path(band, stroke=T['dark'], stroke_width=10, stroke_linecap='round')


def _fore_arm(f, side):
    """Elbow to wrist, in front of the body: narrower towards the wrist, with a round elbow and cloth folds
    in the bend. Returns the hand point and the direction of the forearm."""
    T, spec, w = f.T, f.spec, f.b['arm_w']
    S, E, Hd, (ux, uy) = _arm_geo(f, side)
    tone = _sleeve_tone(f)
    style = spec.get('sleeves', 'plain')
    px, py = -uy, ux
    r0, r1 = w / 2, w / 2 - 3.5
    wrist = (Hd[0] - ux * 12, Hd[1] - uy * 12)
    d = _limb(E, wrist, r0, r1)
    path(d, T['line'], stroke=T['line'], stroke_width=10 * LW, stroke_linejoin='round')          # the line, as a darker shape behind
    # the upper sleeve runs on into the elbow without a line across it
    ax, ay = E[0] - S[0], E[1] - S[1]
    al = math.hypot(ax, ay) or 1
    back = (E[0] - ax / al * min(al * .3, 30), E[1] - ay / al * min(al * .3, 30))
    with g(clip_path=_outside(_torso(f))):
        path(_limb(back, E, r0, r0), T[tone])
    bare = style == 'rolled'
    path(d, T['lite' if bare else tone])
    with clip(d):
        path(d, stroke=T['dark'], stroke_width=14, opacity=.32, transform='translate(-4 -5)')
        path(d, stroke=T['rim'], stroke_width=6, opacity=.5, transform='translate(4 4)')
    # folds in the bend of the elbow: the sharper the bend, the more of them
    bend = abs(math.degrees(math.acos(max(-1, min(1, (ax / al) * ux + (ay / al) * uy)))))
    if not bare:
        for i in range(1 + (bend > 50) + (bend > 100)):
            q = 7 + i * 9
            f.ln(f'M{E[0] + ux * q - px * r0 * .75:.1f} {E[1] + uy * q - py * r0 * .75:.1f}'
                 f'q{px * r0 * .6 + ux * 5:.1f} {py * r0 * .6 + uy * 5:.1f} {px * r0 * 1.1:.1f} {py * r0 * 1.1:.1f}', 2.6, 'dark', .85)
    if bare:                                 # rolled sleeve: a thick roll just below the elbow
        c = (E[0] + ux * 16, E[1] + uy * 16)
        roll = f'M{c[0] - px * (r0 + 1):.1f} {c[1] - py * (r0 + 1):.1f}L{c[0] + px * (r0 + 1):.1f} {c[1] + py * (r0 + 1):.1f}'
        path(_limb(E, c, r0, r0), T[tone])
        path(roll, stroke=T['line'], stroke_width=21, stroke_linecap='round')
        path(roll, stroke=T['white'], stroke_width=11, stroke_linecap='round')
    else:
        if spec.get('ink_cuffs'):            # over-sleeves of a clerk, wrist to mid forearm, dark with ink
            fl = math.dist(E, wrist)
            c0 = (wrist[0] - ux * fl * .5, wrist[1] - uy * fl * .5)
            dc = _limb(c0, wrist, r1 + 2.5, r1 + 1.5)
            path(dc, T['deep'], stroke=T['line'], stroke_width=4.5 * LW, stroke_linejoin='round')
            with clip(dc):
                path(dc, stroke=T['rim'], stroke_width=5, opacity=.4, transform='translate(4 4)')
        cuff = f'M{wrist[0] - px * r1:.1f} {wrist[1] - py * r1:.1f}L{wrist[0] + px * r1:.1f} {wrist[1] + py * r1:.1f}'
        path(cuff, stroke=T['line'], stroke_width=17, stroke_linecap='round')
        path(cuff, stroke=T['white'] if style != 'plain' else T[tone], stroke_width=8, stroke_linecap='round')
    return Hd, (ux, uy)


def _hand(f, Hd, u, side=1):
    """A simple hand: a palm, a thumb on the side of the body, and the fingers as three short lines."""
    T = f.T
    ang = math.degrees(math.atan2(u[1], u[0])) - 90
    t = -side
    with at(Hd[0] + u[0] * 5, Hd[1] + u[1] * 5, 1, ang):
        thumb = f'M{t * 8} -9C{t * 20} -11 {t * 23} 2 {t * 19} 8C{t * 16} 12 {t * 11} 10 {t * 9} 4Z'
        path(thumb, T['lite'], stroke=T['line'], stroke_width=4.6 * LW, stroke_linejoin='round')
        d = 'M-11 -9C-12 -16 12 -16 11 -9L12.5 8C12.5 21 -12.5 21 -12.5 8Z'
        path(d, T['lite'], stroke=T['line'], stroke_width=4.6 * LW, stroke_linejoin='round')
        with clip(d):
            path(d, stroke=T['rim'], stroke_width=5, opacity=.6, transform='translate(4 4)')
        if f.detail:
            line('M-5 7L-5 16M1 8L1 17M7 7L7 16', 2.6, T['mid'])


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
            el('circle', cx=8, cy=yy, r=6, fill=T['white'], stroke=T['line'], stroke_width=3.6)
        f.ln(f'M9 130Q{ww * .45:.0f} 156 {ww * .72:.0f} 136', 5.5, 'line')
        f.ln(f'M9 130Q{ww * .45:.0f} 156 {ww * .72:.0f} 136', 2.6, 'white')           # watch chain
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
    'peace': {'brow': (-2, 0), 'open': .86, 'mouth': 'smile', 'gaze': (0, 0)},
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
        el('ellipse', cx=k * ex + gx, cy=ey + gy + (6.2 - ry) * .6, rx=5.2, ry=max(ry * 1.08, 1.8), fill=ink)
        if m['open'] > .7:
            el('circle', cx=k * ex + gx - 1.6, cy=ey + gy - 2.2, r=1.5, fill=T['white'])
        else:
            line(f'M{k * ex - 7:.1f} {ey + gy - 1:.1f}q7 -4 14 0', 3, ink)
        bi, bo = m['brow']
        by = ey - 14 - sp.get('brow_up', 0)
        line(f'M{k * (ex - 9):.1f} {by + bi:.1f}Q{k * ex:.1f} {by + (bi + bo) / 2 - 3:.1f} {k * (ex + 10):.1f} {by + bo:.1f}',
             sp.get('brow_w', 4) * LD, T['white'] if sp.get('white_brows') else ink)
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
        line(f'M-7 {my:.1f}q7 -1.5 13 .5', 4, ink)
    elif mo == 'down':
        line(f'M-8 {my + 2:.1f}q8 -6 16 0', 4, ink)
    elif mo == 'smile':                       # a small real smile: the corners go up and push the cheeks
        line(f'M-10.5 {my - 3:.1f}q10.5 9.5 21 0', 4, ink)
        for k in (-1, 1):
            line(f'M{k * 11.5:.1f} {my - 6:.1f}q{k * 3} 2.5 {k * .5} 5.5', 2.6, T['dark'])
            line(f'M{k * (ex - 6):.1f} {ey + 13:.1f}q{k * 6} -4.5 {k * 12} 0', 2.6, T['dark'])        # cheeks lift under the eyes
    elif mo == 'open':
        el('ellipse', cx=0, cy=my + 1, rx=5.5, ry=4.5, fill=ink)
    if sp.get('glasses'):                     # small oval office spectacles, low on the nose
        gy2 = ey + 5
        for k in (-1, 1):
            el('ellipse', cx=k * ex, cy=gy2, rx=12.5, ry=10, fill=T['white'], fill_opacity=.28, stroke=T['line'], stroke_width=4.2)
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
    """The day book of an office: thick, pale cloth cover, dark spine and corner pieces, a label, a ribbon."""
    T = f.T
    path(box(-34, -46, 74, 96, 5, 0, 0), T['white'], stroke=T['line'], stroke_width=4 * LW)    # pages
    for q in (-36, -24, -12):
        f.ln(f'M38 {q + 80}l-3 0', 2, 'mid')
    d = box(-40, -50, 74, 96, 6, 0, 0)
    f.body(d, 'pale', 5, hi=.45, lo=.25)
    with clip(d):
        path(box(-40, -50, 19, 96, 0, 0, 0), T['dark'])                                         # spine
        for a_, b2 in ((34, -50), (34, 46)):
            path(f'M{a_ + 4} {b2 + (-4 if b2 < 0 else 4)}l-24 0l24 {24 if b2 < 0 else -24}Z', T['dark'], stroke=T['line'], stroke_width=3.5, stroke_linejoin='round')
    f.ln('M-21 -50L-21 46', 3.2)
    path(d, stroke=T['line'], stroke_width=5 * LW, stroke_linejoin='round')
    path(box(-12, -28, 36, 24, 3, 0, 0), T['white'], stroke=T['line'], stroke_width=4)       # label
    f.ln('M-5 -19l22 0M-5 -12l14 0', 2.2, 'mid')
    path('M6 46l0 22l6 -6l6 6l0 -22Z', T['white'], stroke=T['line'], stroke_width=3.6, stroke_linejoin='round')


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


def _spec_pose(spec, pose):
    spec = spec or AMBROSE
    p = dict(POSES[pose if pose in POSES else 'lost'])
    p.update(spec.get('poses', {}).get(pose, {}))
    return spec, p


def glow(x, y, s=1.0, spec=None, warm=False):
    """The soft light round a ghost. It is NOT part of the ghost picture: the app owns it as one shared sprite
    (`ghost_glow`) that it scales and tints, so no ghost sprite carries a big soft edge (F-36c, sprite size).
    The proof sheets call it to show the ghost as the app would."""
    b = dict(shoulders=150)
    b.update((spec or AMBROSE).get('build', {}))
    c = '#FFD98C' if warm else MINT
    with at(x, y, s):
        el('ellipse', cx=0, cy=70, rx=b['shoulders'] * 1.6, ry=380, fill=rad(((0, c, .5), (.55, c, .2), (1, c, 0))))
        el('ellipse', cx=0, cy=40, rx=b['shoulders'] * .95, ry=250, fill=rad(((0, '#FFFFFF', .5), (.6, c, .22), (1, c, 0))))


def peace_light(x, y, s=1.0):
    """The soft warm light that falls on a ghost at peace, from above. Like glow(): a shared sprite of the app."""
    with at(x, y, s):
        path('M-70 -330L70 -330L190 330L-190 330Z', lin(((0, '#FFE2A0', .0), (.25, '#FFD98C', .5), (1, '#FFD98C', 0))), filter=blur(26))
        el('ellipse', cx=0, cy=-70, rx=150, ry=130, fill=rad(((0, '#FFE9B8', .6), (1, '#FFD98C', 0))))


def parts(x, y, s=1.0, spec=None, pose='lost'):
    """Where head and body of a placed ghost are, in stage pixels (x0, y0, x1, y1). Used by the contrast check."""
    spec, p = _spec_pose(spec, pose)
    f = Fig(spec, p, COOL, True)
    b = f.b
    cx, cy, _ = f.head_centre()
    hw, hh = b['head_w'] / 2, b['head_h'] / 2
    r = lambda q: [round(x + q[0] * s), round(y + q[1] * s), round(x + q[2] * s), round(y + q[3] * s)]   # noqa: E731
    return {'head': r((cx - hw, cy - hh, cx + hw, cy + hh)), 'body': r((-b['shoulders'] / 2, f.sh_y, b['shoulders'] / 2, 200))}


def ghost(x, y, s=1.0, spec=None, pose='lost', detail=True, halo=True):
    """Draws one ghost. spec: see AMBROSE. pose: a name from POSES (the spec may change each pose under 'poses').

    halo=False draws the figure alone, for a sprite: no soft light round it (the app adds `ghost_glow`).
    """
    spec, p = _spec_pose(spec, pose)
    warm = bool(p.get('warm'))
    T = WARM if warm else COOL
    f = Fig(spec, p, T, detail)
    b = f.b
    fade0 = spec.get('fade', (205, 340))
    half = max(b['hips'], b['shoulders']) * .9
    strands = [(R.uniform(-half * .8, half * .8), R.uniform(5, 12), R.uniform(-30, 50)) for _ in range(8)]
    obj = spec.get('object')
    hold = p.get('hold', 'low')
    if halo:
        glow(x, y, s, spec)
        if warm:
            peace_light(x, y, s)
    with at(x, y, s):
        # stage 2 "Outline": not in focus yet, like a photograph that is still developing. Soft, so no blank face stares.
        soft_focus = {} if detail else {'filter': blur(2.2), 'opacity': .85}
        with g(transform=f'rotate({p.get("lean", 0)} 0 200)', mask=_mask(fade0[0], fade0[1], half, strands)), g(**soft_focus):
            start = len(body)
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
                    with at(ox, oy, sc * spec.get('object_scale', 1.0), rot):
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
                _hand(f, *hands[k], k)
            # ---- the whole figure once more, as flat shapes BEHIND itself:
            fig = body[start:]
            del body[start:]
            if warm:                             # "warm at the edges": an amber rim, wide and bright at the top, thin below
                body.append(f'<g mask="{_top_mask(-140, 230, .0)}"><g filter="{_silhouette(AMBER, 9, 2.5)}">')
                body.extend(fig)
                body.append('</g></g>')
                body.append(f'<g filter="{_silhouette("#FFD98C", 5.5, 1)}" opacity=".9">')
                body.extend(fig)
                body.append('</g>')
            # one heavy line round the outside of the figure, like the outline of the furniture
            body.append(f'<g filter="{_silhouette(T["line"], 3 if not warm else 2.4)}">')
            body.extend(fig)
            body.append('</g>')
            body.extend(fig)
            if warm:                             # the warm light from above lies on head and shoulders
                body.append(f'<g mask="{_top_mask(-150, 110, .0)}" opacity=".34"><g filter="{_silhouette("#FFE9B8", 0)}">')
                body.extend(fig)
                body.append('</g></g>')
        # slow specks where the figure thins out
        for _ in range(16):
            a, c = R.uniform(-half * 1.1, half * 1.1), R.uniform(fade0[0] + 50, fade0[1] + 70)
            el('circle', cx=a, cy=c, r=R.uniform(1.6, 4), fill='#FFE9B8' if warm else T['white'], opacity=R.uniform(.3, .8))


# ------------------------------------------------------------------ the ghosts

# Ambrose Tilley (1897-1968), clerk of Tarn & Pell (05, case T): thin, 71, extremely shy.
# Shape sign from 05: high collar and sleeve bands. His object: the day book of the office.
AMBROSE = {
    'name': 'Ambrose Tilley',
    'build': {'head_h': 94, 'head_w': 66, 'jaw': .8, 'shoulders': 138, 'chest': 112, 'waist': 96, 'hips': 106, 'arm_w': 30, 'neck': 20, 'neck_w': 24},
    # What says "clerk" at phone size (F-36c): white shirt sleeves against a dark waistcoat, broad sleeve garters,
    # dark ink cuffs on the forearms, and a big pale day book with a dark spine.
    'torso_tone': 'lite', 'lower': 'trousers', 'lower_tone': 'mid',
    'over': ['waistcoat'], 'over_tone': 'deep', 'neck': 'high_collar', 'sleeves': 'bands', 'ink_cuffs': True,
    'object_scale': 1.22,
    'hair': 'bald_tufts', 'face': {'glasses': True, 'age': True, 'white_brows': False, 'brow_w': 3.5},
    'object': 'ledger',
    'poses': {
        # shy: both arms hug the day book to his chest, shoulders up, he looks down and away
        'lost': {'hold': 'chest', 'armL': (30, -116), 'armR': (27, -112), 'hunch': 13, 'head': (-9, -7, 9), 'obj_y': 98, 'obj_rot': -5, 'lean': -2},
        # upset: turns away, one hand at his collar, the book pressed under the other arm
        'upset': {'hold': 'under_R', 'armL': (20, -158), 'armR': (16, -34), 'hunch': 15, 'head': (-13, -10, 11), 'lean': -5},
        # at peace: stands straight for once, the closed book held low in both hands, a small bow of the head
        'peace': {'hold': 'low', 'armL': (10, -34), 'armR': (10, -34), 'hunch': 0, 'head': (4, 0, 3), 'obj_dy': 20, 'obj_rot': 3},
        # hiding (05: "he hides behind the coat stand"): as 'lost', but he leans out to the side and peeps at us
        'hide': {'hold': 'chest', 'armL': (30, -116), 'armR': (27, -112), 'hunch': 14, 'head': (9, 9, 6), 'obj_y': 98, 'obj_rot': -5,
                 'lean': 3, 'face': 'lost', 'gaze': (2.5, .5)},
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
