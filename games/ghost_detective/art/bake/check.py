#!/usr/bin/env python3
"""Checks of a baked room. Run by bake.py; every check returns (name, passed, text with numbers).

Sources of the limits:
  R7 section 9   brightness, dark share, visible size, tap area, contrast of tappable things
  R7 rule 20     100 px visible, 150 x 150 tap area
  03 section 3.2 hotspots lie in the middle 1600 px;  3.3 patches must not overlap;  5.5 at most 8 hotspots
  03 section 8.3 size budget: room picture 0.4 MB, 6 patches of 25 KB
  09 section 5.1 where the UI columns are;  5.3 touch areas 150 (190 with "Easy hands")
"""
import numpy as np
from PIL import Image, ImageFilter

W, H = 2400, 1080
INK = (0x2B, 0x21, 0x40)

MEAN_L_MIN = 50.0            # R7 s.9: 55-70, "for this evening room, at least 50"
MEAN_L_MAX = 70.0
DARK_L = 15.0
DARK_SHARE_MAX = 5.0         # percent
CONTRAST_MIN = 20.0          # L* between a tappable thing and what is behind it
LIGHT_ABOVE_ROOM = 20.0      # a switched-on light source: L* above the average of the room (rule added in F-36b, see check_taps)
VISIBLE_MIN = 100            # px, long side
TAP_MIN = 150
TAP_EASY = 190
MIDDLE = (400, 2000)         # the free middle 1600 px
MAX_HOTSPOTS = 8
BASE_KB_MAX = 400            # 03 8.3: 0.4 MB for each room picture
PATCH_KB_EACH = 25           # 03 8.3: 6 patches of 25 KB for each room
PATCH_COUNT_BUDGET = 6
# Ghosts (F-36c). The reasons for these numbers are in docs/evidence/F-36c_art.md and in check_ghost below.
GHOST_MASS_MIN = 12.0        # L*: the figure against the room behind it, over head or body
GHOST_PART_MIN = 1500        # px: at least this much of head or body must show, or the part counts as hidden
GHOST_WEBP_QUALITY = 80
GHOST_KB_MAX = 25            # proposed budget for one ghost pose (sprite stored at 2/3 size, q80, no baked glow)
GHOST_GLOW_KB_MAX = 8        # shared glow sprites, one for the whole game

# UI columns in stage pixels (x0, y0, x1, y1), from 09 section 5.1.
# view = the part of the 2400 px picture that the phone shows. Buttons are 150 wide; the tray is 182 (162 on 16:9).
# The left column is taken at its worst place: with and without the camera hole (90 px).
COLUMNS = {
    '20:9': {'view': (0, 2400), 'left': (48, 60, 48 + 90 + 150, 890), 'right': (2400 - 60 - 182, 32, 2400 - 60, 1048)},
    '18:9': {'view': (120, 2280), 'left': (168, 60, 168 + 150, 890), 'right': (2280 - 48 - 182, 32, 2280 - 48, 1048)},
    '16:9': {'view': (240, 2160), 'left': (260, 60, 260 + 150, 890), 'right': (2160 - 14 - 162, 32, 2160 - 14, 1048)},
}

_LIN = np.array([(c / 255 / 12.92) if c / 255 <= 0.04045 else ((c / 255 + 0.055) / 1.055) ** 2.4 for c in range(256)])


def lstar(rgb):
    """CIE L* (0 black, 100 white) of an sRGB uint8 array (..., 3)."""
    lin = _LIN[rgb[..., :3]]
    y = lin[..., 0] * 0.2126 + lin[..., 1] * 0.7152 + lin[..., 2] * 0.0722
    f = np.where(y > 0.008856, np.cbrt(y), 7.787 * y + 16 / 116)
    return 116 * f - 16


def rects_overlap(a, b):
    return a['x'] < b['x'] + b['w'] and b['x'] < a['x'] + a['w'] and a['y'] < b['y'] + b['h'] and b['y'] < a['y'] + a['h']


def check_patches(patches):
    out = []
    bad = []
    for i, a in enumerate(patches):
        for b in patches[i + 1:]:
            if rects_overlap(a, b) and not (a.get('group') and a.get('group') == b.get('group')):
                bad.append(f"{a['id']} x {b['id']}")
    pairs = len(patches) * (len(patches) - 1) // 2
    out.append(('patches do not overlap', not bad, f'{pairs} pairs tested, overlapping: {", ".join(bad) or "none"}'))
    outside = [p['id'] for p in patches if p['x'] < 0 or p['y'] < 0 or p['x'] + p['w'] > W or p['y'] + p['h'] > H or p['w'] <= 0 or p['h'] <= 0]
    rects = '; '.join(f"{p['id']} {p['x']},{p['y']} {p['w']}x{p['h']}" for p in patches)
    out.append(('patches inside the room', not outside, f'outside: {", ".join(outside) or "none"}. {rects}'))
    return out


def check_brightness(rgb, label='base'):
    L = lstar(rgb)
    mean = float(L.mean())
    dark = L < DARK_L
    ink_like = (np.abs(rgb[..., :3].astype(int) - np.array(INK)).max(axis=-1) <= 28)
    share_all = 100 * float(dark.mean())
    share = 100 * float((dark & ~ink_like).mean())
    return [
        (f'brightness of {label}', MEAN_L_MIN <= mean <= MEAN_L_MAX,
         f'average L* {mean:.1f} (allowed {MEAN_L_MIN:.0f}-{MEAN_L_MAX:.0f}; normal rooms 55-70, evening at least 50)'),
        (f'dark share of {label}', share < DARK_SHARE_MAX,
         f'{share:.2f}% of pixels below L* {DARK_L:.0f} without outline-coloured pixels (limit {DARK_SHARE_MAX:.0f}%); with outlines {share_all:.2f}%'),
    ]


def _grow(mask, px):
    """Square growth of a shape by px (box blur: fast)."""
    return np.asarray(Image.fromarray((mask * 255).astype(np.uint8)).filter(ImageFilter.BoxBlur(px))) > 0


def edge_contrast(mask, L, band=20, gap=3, ink_l=24.0):
    """How well does the outline of a thing stand out?

    R7 only says "differs from what is behind it by at least 20 L*". We measure it at the edge, where the eye
    separates a thing from its background: the middle L* of the thing's outer 20 px against the middle L* of
    the 20 px outside of it. The plum outline itself (L* below 24) is left out on both sides.
    Returns (thing, background, plain average of the whole thing, plain average round it).
    """
    core = ~_grow(~mask, band)                       # more than `band` px inside the thing
    inner = mask & ~core
    outer = _grow(mask, band + gap) & ~_grow(mask, gap)
    not_ink = L >= ink_l
    a = L[inner & not_ink] if (inner & not_ink).any() else L[inner]
    b = L[outer & not_ink] if (outer & not_ink).any() else L[outer]
    return float(np.median(a)), float(np.median(b)), float(L[mask].mean()), float(L[outer].mean())


def check_taps(taps, masks, pictures):
    """taps: manifest entries. masks: {mask key: bool array}. pictures: {mask key: rgb array of the state it is seen in}.

    Light sources (tap has 'light': True), rule added in F-36b. Reason: a lamp that is on lights the wall beside it,
    so its rim and the wall have almost the same brightness by nature (and the app's glow layer makes them more
    equal still). The edge rule would force a dark shade on a lit lamp, which is wrong painting. So:
      - switched OFF, the lamp must pass the normal edge rule like every other thing (no light helps it then);
      - switched ON, its body (middle L*, outline left out) must be at least 20 L* brighter than the average of
        the whole room picture: it has to be a clear bright spot. The edge number is still printed.
    A light source without a measured off state fails.
    """
    out = []
    out.append(('hotspot count', len({t['id'] for t in taps}) <= MAX_HOTSPOTS, f"{len({t['id'] for t in taps})} (limit {MAX_HOTSPOTS})"))
    has_off_state = {t['id'] for t in taps if t.get('when')}
    for t in taps:
        key = t['key']
        L = lstar(pictures[key])
        obj, back, obj_mean, back_mean = edge_contrast(masks[key], L)
        d = abs(obj - back)
        v = t['visible']
        long_side = max(v['w'], v['h'])
        a = t['tapArea']
        ok_size = long_side >= VISIBLE_MIN and a['w'] >= TAP_MIN and a['h'] >= TAP_MIN and t['tapAreaEasy']['w'] >= TAP_EASY and t['tapAreaEasy']['h'] >= TAP_EASY
        out.append((f'size of {key}', ok_size, f"visible {v['w']}x{v['h']} (long side at least {VISIBLE_MIN}), tap area {a['w']}x{a['h']} (at least {TAP_MIN}), easy {t['tapAreaEasy']['w']}x{t['tapAreaEasy']['h']}"))
        if t.get('light') and not t.get('when'):
            m = masks[key]
            body = L[m & (L >= 24.0)]
            body_l, room_l = float(np.median(body)), float(L.mean())
            ok = body_l - room_l >= LIGHT_ABOVE_ROOM and t['id'] in has_off_state
            out.append((f'contrast of {key} (light source, switched on)', ok,
                        f'its body L* {body_l:.1f}, room average L* {room_l:.1f}, difference {body_l - room_l:.1f} (at least {LIGHT_ABOVE_ROOM:.0f}); '
                        f'off state measured with the edge rule: {"yes" if t["id"] in has_off_state else "NO"}. '
                        f'For information, at its edge: thing L* {obj:.1f}, behind it L* {back:.1f}, difference {d:.1f}'))
        else:
            out.append((f'contrast of {key}', d >= CONTRAST_MIN,
                        f'at its edge: thing L* {obj:.1f}, behind it L* {back:.1f}, difference {d:.1f} (at least {CONTRAST_MIN:.0f}). '
                        f'Plain averages: {obj_mean:.1f} and {back_mean:.1f}'))
        in_mid = a['x'] >= MIDDLE[0] and a['x'] + a['w'] <= MIDDLE[1]
        out.append((f'{key} in the middle 1600', in_mid, f"tap area x {a['x']}..{a['x'] + a['w']} (allowed {MIDDLE[0]}..{MIDDLE[1]})"))
    return out


def check_front_cut(key, base_rgb, over_rgb):
    """A front layer cut from the room is laid over the base picture. Nothing may change that an eye can see."""
    d = np.abs(base_rgb.astype(int) - over_rgb.astype(int)).max(axis=-1)
    share = 100 * float((d > 24).mean())
    return [(f'front layer {key} lies exactly on the room', share < 0.05 and float(d.mean()) < 1.0,
             f'laid over the base: average change {float(d.mean()):.2f} of 255, largest {int(d.max())}, '
             f'{share:.3f}% of pixels change by more than 24 (limit 0.05%; the rest is WebP noise at the edges)')]


def check_ghost(key, look_rgb, behind_rgb, figure, parts, hidden='nothing'):
    """Can a ghost be seen where it stands? Rule added in F-36c.

    look_rgb   the room as the app shows it WITH this ghost (see-through 90 %, its glow, lamp glow, vignette)
    behind_rgb the same room WITHOUT the ghost
    figure     where the solid figure shows (not its fade, not the part behind a front layer)
    parts      {'head': (x0, y0, x1, y1), 'body': ...} from the ghost kit

    Everything is measured in L*, which is the grey picture: so a pass is also a pass without colour.
    Two numbers for head and for body:
      mass  = | middle L* of the figure  -  middle L* of the room at the same pixels without the ghost |
              Does the ghost change the place where it stands? A pale face on pale glass gives almost 0.
      edge  = | middle L* of the outer 7 px of the figure (its line)  -  middle L* of the 12 px outside it |
              Does its outline stand out? Printed for information only.
    A part passes when mass >= 12.
      Why the mass and not the edge: looked at in F-36c, full size and phone size, colour and grey.
        - body on the dark door: mass 16, edge 18 -> clear. The pale shape does the work, the line is near the ground.
        - head on the bright door glass: mass 16, edge 42 -> clear.
        - body in front of radio, window sill and cabinet: mass 10, edge 8 -> can be found, but weak; lost in grey.
        - the F-36b head (almost white face on cream glass): edge high, mass about 7 -> an empty outline, weak.
      So a strong line alone does not hold a figure at phone size (the line is 2.5 px there), and a figure with
      enough mass reads even where its line does not. 12 lies between the weak cases (7, 10) and the clear ones (16+).
      R7's 20 is for things that must be found and tapped; a ghost is larger, glows and moves, so less is enough.
    A part of which less than 1500 px show (a ghost that hides) is listed, not tested; at least one part must be tested.
    """
    L, B = lstar(look_rgb), lstar(behind_rgb)
    out, tested = [], 0
    ring_all = _grow(figure, 14) & ~_grow(figure, 2)
    line_all = figure & _grow(~figure, 7)
    for name, (x0, y0, x1, y1) in parts.items():
        box = np.zeros(figure.shape, bool)
        box[max(y0, 0):y1, max(x0, 0):x1] = True
        m = figure & box
        px = int(m.sum())
        if px < GHOST_PART_MIN:
            out.append((f'ghost {key}: {name} can be seen', True, f'not tested: only {px} px show (hidden: {hidden})'))
            continue
        tested += 1
        big = np.zeros(figure.shape, bool)
        big[max(y0 - 16, 0):y1 + 16, max(x0 - 16, 0):x1 + 16] = True
        mass = abs(float(np.median(L[m])) - float(np.median(B[m])))
        ln_, rg = line_all & box, ring_all & big
        edge = abs(float(np.median(L[ln_])) - float(np.median(L[rg]))) if ln_.any() and rg.any() else 0.0
        ok = mass >= GHOST_MASS_MIN
        out.append((f'ghost {key}: {name} can be seen', ok,
                    f'figure L* {float(np.median(L[m])):.1f}, room behind it L* {float(np.median(B[m])):.1f}, mass {mass:.1f} (at least {GHOST_MASS_MIN:.0f}); '
                    f'its line L* {float(np.median(L[ln_])):.1f}, just outside L* {float(np.median(L[rg])):.1f}, edge {edge:.1f} (for information); '
                    f'{px} px show; hidden: {hidden}'))
    out.append((f'ghost {key}: something of it shows', tested > 0, f'{tested} of {len(parts)} parts large enough to test'))
    return out


def check_ghost_sizes(ghost_bytes, glow_bytes):
    out = []
    for k, v in ghost_bytes.items():
        out.append((f'size of ghost sprite {k}', v / 1024 <= GHOST_KB_MAX, f'{v / 1024:.1f} KB (proposed budget {GHOST_KB_MAX} KB for one pose)'))
    for k, v in glow_bytes.items():
        out.append((f'size of shared sprite {k}', v / 1024 <= GHOST_GLOW_KB_MAX, f'{v / 1024:.1f} KB (proposed budget {GHOST_GLOW_KB_MAX} KB, once for the whole game)'))
    return out


def check_columns(things):
    """things: [{'key', 'x','y','w','h'}] = visible boxes of the important things (tappable things, ghost)."""
    out = []
    for shape, c in COLUMNS.items():
        hits = []
        for t in things:
            for side in ('left', 'right'):
                x0, y0, x1, y1 = c[side]
                if t['x'] < x1 and x0 < t['x'] + t['w'] and t['y'] < y1 and y0 < t['y'] + t['h']:
                    hits.append(f"{t['key']} under the {side} column")
            if t['x'] < c['view'][0] or t['x'] + t['w'] > c['view'][1]:
                hits.append(f"{t['key']} cut off by the screen edge")
        out.append((f'important things free of UI on {shape}', not hits,
                    f"columns x {c['left'][0]}..{c['left'][2]} and {c['right'][0]}..{c['right'][2]}; hits: {', '.join(hits) or 'none'}"))
    return out


def check_sizes(base_bytes, patch_bytes):
    out = []
    kb = base_bytes / 1024
    out.append(('size of the base picture', kb <= BASE_KB_MAX, f'{kb:.0f} KB (budget {BASE_KB_MAX} KB)'))
    total = sum(patch_bytes.values()) / 1024
    budget = PATCH_KB_EACH * PATCH_COUNT_BUDGET
    big = [f'{k} {v / 1024:.1f} KB' for k, v in patch_bytes.items() if v / 1024 > PATCH_KB_EACH]
    out.append(('size of all patches of the room', total <= budget and len(patch_bytes) <= PATCH_COUNT_BUDGET,
                f'{len(patch_bytes)} patches, {total:.1f} KB together (budget {PATCH_COUNT_BUDGET} x {PATCH_KB_EACH} = {budget} KB); '
                f'largest {max(patch_bytes.values()) / 1024:.1f} KB; above {PATCH_KB_EACH} KB each: {", ".join(big) or "none"}'))
    return out


def check_fit(exact_wrong, exact_max, shipped_mean, shipped_max, seam_mean, far_mean):
    """Do the patches line up? exact = patches cut without loss, laid on the base, against a full painting of the same state."""
    return [
        ('patches line up to the pixel', exact_wrong == 0, f'{exact_wrong} pixels differ from the full painting (largest difference {exact_max} of 255)'),
        ('no visible patch edge after WebP', seam_mean <= far_mean + 1.0,
         f'average error at the patch edges {seam_mean:.2f}, elsewhere {far_mean:.2f} (of 255); whole picture: average {shipped_mean:.2f}, largest {shipped_max}'),
    ]


def report(results):
    lines = []
    fails = 0
    for name, ok, text in results:
        fails += not ok
        lines.append(f"{'PASS' if ok else 'FAIL'}  {name}: {text}")
    lines.append(f'{len(results) - fails} of {len(results)} checks passed' + ('' if not fails else f', {fails} FAILED'))
    return '\n'.join(lines), fails
