#!/usr/bin/env python3
"""Proof sheet of the characters (tasks F-36b, F-36c): Nora's 6 expressions, Ambrose's poses, 2 invented test ghosts,
and Ambrose hiding behind the coat stand (taken from the baked office).

Run from the game folder:   python art/bake/bake.py office      (first: the sheet shows its previews)
                            python art/sheets/characters.py
Writes art/out/sheets/characters.png (for the owner) and the single pictures beside it, and
expression_test.png: the six portraits at phone size, shuffled, without labels (the key is expression_test_key.txt).
The dialogue box here is only a stand-in drawn after 09 section 4.8, so the portrait is judged in its place.
"""
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from PIL import Image                          # noqa: E402

import render as RD                            # noqa: E402
from kit import ghosts as GH                   # noqa: E402
from kit import people as PP                   # noqa: E402
from kit.draw import *                         # noqa: E402
from kit.draw import body                      # noqa: E402

OUT = RD.ART / 'out' / 'sheets'
PAPER = ('#FFF3DC', '#F6E7C8', '#E4CFB2')
UI_TEAL = ('#4B8794', '#2E6673', '#1D4350')
DISPLAY = "Laila, Constantia, Georgia, serif"
BODY = "Mukta, 'Trebuchet MS', 'Segoe UI', sans-serif"
PHONE = 870 / 2400
EXPRESSIONS = PP.EXPRESSIONS
LINES = {'neutral': ('She wore this apron every day.', 'So why is it silent?'),
         'thinking': ('Two beats on the lamp. Two on', 'the day book. None on the cap.'),
         'surprised': ('The ink was there all the time!', ''),
         'kind': ('Nobody forgot you, Mr Tilley.', 'They went to fetch your cake.'),
         'worried': ('The lamp went out by itself.', 'Mr Tilley? Are you still here?'),
         'pleased': ('Two beats. It was the lamp', 'all along. Well done, us.')}


def text(x, y, s, size=40, fill=INK, font=BODY, weight=600, anchor='start'):
    body.append(f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-family="{font}" font-weight="{weight}" '
                f'text-anchor="{anchor}">{s}</text>')


def dialogue(x, y, expr, s=1.0):
    """Stand-in for the dialogue box of 09 4.8: paper 1146 x 240, portrait oval 236 x 256 over its left end."""
    with at(x, y, s):
        w, h = 1146, 240
        d = box(0, 0, w, h, 18)
        path(d, SHADOW, opacity=.5, filter=blur(11), style=MULT, transform='translate(8 16)')
        path(box(5, 9, w - 4, h, 18), PAPER[2], stroke=INK, stroke_width=5)
        solid(d, lin(((0, PAPER[0]), (.7, PAPER[1]), (1, '#EFD9B8')), 0, 0, .3, 1), lo=.14, hi=.9)
        line(f'M236 118H{w - 190}M236 186H{w - 190}', 3, '#7FA9C0', .5)
        PP.portrait(104, 98, expr)
        d = box(226, -44, 330, 82, 14)
        path(box(226, -36, 330, 82, 14), UI_TEAL[2], stroke=INK, stroke_width=6)
        solid(d, soft(UI_TEAL), 6)
        text(391, 14, 'Nora Quill', 46, '#FFF3DC', DISPLAY, 700, 'middle')
        a, b = LINES[expr]
        text(240, 106, a, 48)
        text(240, 174, b, 48)
        el('circle', cx=w - 92, cy=140, r=68, fill=tone(BRASS), stroke=INK, stroke_width=6)
        path(f'M{w - 110} 108L{w - 62} 140L{w - 110} 172Z', stroke=INK, stroke_width=7, stroke_linejoin='round')


def page_nora():
    begin(7)
    el('rect', x=0, y=0, width=W, height=H, fill=lin(((0, '#8DB5AE'), (1, '#4F7488'))))
    text(40, 62, 'Nora Quill, 30: dialogue portrait, six expressions (one function, art/kit/people.py)', 40, '#FFF3DC', DISPLAY, 700)
    for i, ex in enumerate(EXPRESSIONS):
        reseed(7, 'nora')
        PP.portrait(210 + i * 396, 330, ex, 1.5)
        text(210 + i * 396, 580, ex, 38, '#FFF3DC', BODY, 700, 'middle')
    text(40, 680, 'real size (236 x 256)', 30, '#FFF3DC')
    for i, ex in enumerate(EXPRESSIONS):
        reseed(7, 'nora')
        PP.portrait(160 + i * 256, 850, ex, 1.0)
    text(1700, 680, 'phone size (screen 870 px wide), colour and grey', 30, '#FFF3DC')
    for i, ex in enumerate(EXPRESSIONS):
        reseed(7, 'nora')
        PP.portrait(1750 + i * 112, 770, ex, PHONE)
    return finish(check=False)


def page_nora_phone():
    """The six dialogue boxes at real size: cut and scaled by the sheet."""
    begin(7)
    el('rect', x=0, y=0, width=W, height=H, fill=lin(((0, '#8DB5AE'), (1, '#4F7488'))))
    for i, ex in enumerate(EXPRESSIONS):
        reseed(7, 'nora')
        dialogue(30 + (i % 2) * 1200, 80 + (i // 2) * 338, ex)
    return finish(check=False)


def page_test(order):
    """The six portraits in a mixed order, no labels: can they be told apart at phone size?"""
    begin(7)
    el('rect', x=0, y=0, width=W, height=H, fill='#F6E7C8')
    for i, ex in enumerate(order):
        reseed(7, 'nora')
        PP.portrait(200 + i * 330, 200, ex, 1.0)
    return finish(check=False)


GHOST_ROW = (('ambrose', 'lost', True, 'Ambrose Tilley: lost (shy)'), ('ambrose', 'upset', True, 'Ambrose: upset'),
             ('ambrose', 'peace', True, 'Ambrose: at peace'), ('ambrose', 'hide', True, 'Ambrose: hiding (peeps out)'),
             ('test_baker', 'lost', True, 'TEST, invented: baker'), ('test_watchman', 'lost', True, 'TEST, invented: watchman'))


def page_ghosts():
    begin(7)
    el('rect', x=0, y=0, width=W, height=H, fill=WALL[1])
    el('rect', x=0, y=0, width=W, height=H, fill=lin(((0, WALL[0]), (1, WALL[2]))), opacity=.5)
    el('rect', x=0, y=700, width=W, height=230, fill=WAINS[1])
    el('rect', x=0, y=690, width=W, height=22, fill=CREAM[1], stroke=INK, stroke_width=5)
    el('rect', x=0, y=920, width=W, height=160, fill=FLOOR[1], stroke=INK, stroke_width=5)
    plank(470, 90, 330, 834, WOOD, 6)                       # a door, to see a ghost on dark warm wood
    el('rect', x=1265, y=120, width=310, height=420, fill=CREAM[0], stroke=INK, stroke_width=6)   # bright glass: the hardest ground
    plank(2060, 90, 330, 834, DARKWOOD, 6)
    text(40, 60, 'Ghosts: one kit function, art/kit/ghosts.py. Mint light, a person as in life, fading towards the floor. Below: hiding in the baked office.', 36, INK, DISPLAY, 700)
    for i, (who, pose, detail, label) in enumerate(GHOST_ROW):
        reseed(7, 'ghost', who, pose, detail)
        GH.ghost(230 + i * 396, 360, 1.12, GH.GHOSTS[who], pose, detail)
        text(230 + i * 396, 1040, label, 30, INK, BODY, 700, 'middle')
    return finish(check=False)


def main():
    import random
    order = list(EXPRESSIONS)
    random.Random(os.urandom(8)).shuffle(order)
    pages = {'nora': page_nora(), 'nora_boxes': page_nora_phone(), 'ghosts': page_ghosts(), 'nora_test': page_test(order)}
    im = RD.render(pages, OUT / 'work')
    OUT.mkdir(parents=True, exist_ok=True)
    k = 870 / 2400

    def phone(p):
        return p.resize((870, round(p.height * 870 / p.width)), Image.LANCZOS)
    # the unlabelled test: phone size, colour above grey
    t = im['nora_test'].crop((40, 50, 2020, 360))
    t = t.resize((round(t.width * k), round(t.height * k)), Image.LANCZOS)
    test = Image.new('RGB', (t.width, t.height * 2 + 6), 'white')
    test.paste(t, (0, 0))
    test.paste(t.convert('L').convert('RGB'), (0, t.height + 6))
    test.save(OUT / 'expression_test.png')
    (OUT / 'expression_test_key.txt').write_text('left to right: ' + ', '.join(order) + '\n', encoding='utf-8')
    nora = im['nora'].copy()
    strip = nora.crop((1680, 720, 2400, 830)).convert('L').convert('RGB')      # the phone-size row once more in grey
    nora.paste(strip, (1680, 840))
    boxes = phone(im['nora_boxes'])                                   # 870 x 392: the six boxes at phone size
    nora.save(OUT / 'nora_portraits.png')
    boxes.save(OUT / 'nora_dialogue_870.png')
    im['nora_boxes'].save(OUT / 'nora_dialogue_real_size.png')
    phone(im['nora']).save(OUT / 'nora_portraits_870.png')
    im['ghosts'].save(OUT / 'ghosts.png')
    phone(im['ghosts']).save(OUT / 'ghosts_870.png')
    phone(im['ghosts'].convert('L')).save(OUT / 'ghosts_grey_870.png')
    phone(im['nora_boxes'].convert('L')).save(OUT / 'nora_dialogue_grey_870.png')
    # Ambrose hiding behind the coat stand, from the baked office
    prev = RD.ART / 'out' / 'office' / 'preview'
    hide = []
    for name, wide in (('app_look_ghost_hide.png', 1195), ('ghost_ghost_hide_close.png', 1195)):
        if (prev / name).exists():
            p = Image.open(prev / name).convert('RGB')
            hide.append(p.resize((wide, round(p.height * wide / p.width)), Image.LANCZOS))
    hh = max([p.height for p in hide], default=0)
    y_box, y_gh = 1080, 1080 + 1080
    sheet = Image.new('RGB', (2400, 1080 * 3 + 392 * 2 + 30 + hh + 10), '#2B2140')
    sheet.paste(nora, (0, 0))
    sheet.paste(im['nora_boxes'], (0, y_box))
    sheet.paste(im['ghosts'], (0, y_gh))
    y = y_gh + 1090
    sheet.paste(phone(im['ghosts']), (10, y))
    sheet.paste(phone(im['ghosts'].convert('L')).convert('RGB'), (890, y))
    sheet.paste(boxes, (10, y + 402))
    sheet.paste(phone(im['nora_boxes'].convert('L')).convert('RGB'), (890, y + 402))
    for i, p in enumerate(hide):
        sheet.paste(p, (5 + i * 1200, y + 804))
    sheet.save(OUT / 'characters.png')
    print('wrote', OUT / 'characters.png', sheet.size)
    print('wrote', OUT / 'expression_test.png', '(key in expression_test_key.txt)')


if __name__ == '__main__':
    main()
