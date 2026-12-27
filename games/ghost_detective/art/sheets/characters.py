#!/usr/bin/env python3
"""Proof sheet of the characters (task F-36b): Nora's 4 expressions, Ambrose's 3 poses, 2 invented test ghosts.

Run from the game folder:   python art/sheets/characters.py
Writes art/out/sheets/characters.png (for the owner) and the single pictures beside it.
The dialogue box here is only a stand-in drawn after 09 section 4.8, so the portrait is judged in its place.
"""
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
EXPRESSIONS = ('neutral', 'thinking', 'surprised', 'kind')
LINES = {'neutral': ('She wore this apron every day.', 'So why is it silent?'),
         'thinking': ('Two beats on the lamp. Two on the', 'day book. And nothing on the cap.'),
         'surprised': ('The ink was there all the time!', ''),
         'kind': ('Nobody forgot you, Mr Tilley.', 'They went to fetch your cake.')}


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
    el('rect', x=0, y=0, width=W, height=H, fill='#5F8F94')
    el('rect', x=0, y=0, width=W, height=H, fill=lin(((0, '#8DB5AE'), (1, '#4F7488'))))
    text(40, 62, 'Nora Quill, 30: dialogue portrait, four expressions (one function, art/kit/people.py)', 40, '#FFF3DC', DISPLAY, 700)
    for i, ex in enumerate(EXPRESSIONS):
        reseed(7, 'nora')
        PP.portrait(250 + i * 440, 330, ex, 1.6)
        text(250 + i * 440, 590, ex, 38, '#FFF3DC', BODY, 700, 'middle')
    text(1880, 130, 'real size (236 x 256)', 30, '#FFF3DC')
    for i, ex in enumerate(EXPRESSIONS[:2]):
        reseed(7, 'nora')
        PP.portrait(1990 + i * 256, 290, ex, 1.0)
    text(1880, 478, 'phone size (screen 870 px wide)', 30, '#FFF3DC')
    for i, ex in enumerate(EXPRESSIONS):
        reseed(7, 'nora')
        PP.portrait(1930 + i * 120, 550, ex, PHONE)
    text(40, 668, 'In the dialogue box of 09 section 4.8, real size (the box is a stand-in)', 30, '#FFF3DC')
    reseed(7, 'nora')
    dialogue(40, 760, 'neutral')
    reseed(7, 'nora')
    dialogue(1230, 760, 'kind')
    return finish(check=False)


def page_nora_phone():
    """The four dialogue boxes at real size: cut and scaled by the sheet."""
    begin(7)
    el('rect', x=0, y=0, width=W, height=H, fill=lin(((0, '#8DB5AE'), (1, '#4F7488'))))
    for i, ex in enumerate(EXPRESSIONS):
        reseed(7, 'nora')
        dialogue(30 + (i % 2) * 1200, 110 + (i // 2) * 420, ex)
    return finish(check=False)


GHOST_ROW = (('ambrose', 'lost', True, 'Ambrose Tilley: lost (shy)'), ('ambrose', 'upset', True, 'Ambrose: upset'),
             ('ambrose', 'peace', True, 'Ambrose: at peace'), ('ambrose', 'lost', False, 'Ambrose: stage 2, outline'),
             ('test_baker', 'lost', True, 'TEST, invented: baker'), ('test_watchman', 'lost', True, 'TEST, invented: watchman'))


def page_ghosts():
    begin(7)
    el('rect', x=0, y=0, width=W, height=H, fill=WALL[1])
    el('rect', x=0, y=0, width=W, height=H, fill=lin(((0, WALL[0]), (1, WALL[2]))), opacity=.5)
    el('rect', x=0, y=700, width=W, height=230, fill=WAINS[1])
    el('rect', x=0, y=690, width=W, height=22, fill=CREAM[1], stroke=INK, stroke_width=5)
    el('rect', x=0, y=920, width=W, height=160, fill=FLOOR[1], stroke=INK, stroke_width=5)
    plank(470, 90, 330, 834, WOOD, 6)                       # a door, to see a ghost on dark warm wood
    plank(2060, 90, 330, 834, DARKWOOD, 6)
    text(40, 60, 'Ghosts: one kit function, art/kit/ghosts.py. Mint light, a person as in life, fading towards the floor.', 36, INK, DISPLAY, 700)
    for i, (who, pose, detail, label) in enumerate(GHOST_ROW):
        reseed(7, 'ghost', who, pose, detail)
        GH.ghost(230 + i * 396, 360, 1.12, GH.GHOSTS[who], pose, detail)
        text(230 + i * 396, 1040, label, 30, INK, BODY, 700, 'middle')
    return finish(check=False)


def main():
    pages = {'nora': page_nora(), 'nora_boxes': page_nora_phone(), 'ghosts': page_ghosts()}
    im = RD.render(pages, OUT / 'work')
    OUT.mkdir(parents=True, exist_ok=True)

    def phone(p):
        return p.resize((870, round(p.height * 870 / p.width)), Image.LANCZOS)
    nora = im['nora'].copy()
    boxes = phone(im['nora_boxes'])                                   # 870 x 392: the four boxes at phone size
    nora.save(OUT / 'nora_portraits.png')
    boxes.save(OUT / 'nora_dialogue_870.png')
    im['nora_boxes'].save(OUT / 'nora_dialogue_real_size.png')
    phone(im['nora']).save(OUT / 'nora_portraits_870.png')
    im['ghosts'].save(OUT / 'ghosts.png')
    phone(im['ghosts']).save(OUT / 'ghosts_870.png')
    phone(im['ghosts'].convert('L')).save(OUT / 'ghosts_grey_870.png')
    phone(im['nora_boxes'].convert('L')).save(OUT / 'nora_dialogue_grey_870.png')
    sheet = Image.new('RGB', (2400, 1080 * 2 + 392 * 2 + 30), '#2B2140')
    sheet.paste(nora, (0, 0))
    sheet.paste(im['ghosts'], (0, 1080))
    sheet.paste(phone(im['ghosts']), (10, 2170))
    sheet.paste(phone(im['ghosts'].convert('L')).convert('RGB'), (890, 2170))
    sheet.paste(boxes, (10, 2572))
    sheet.paste(phone(im['nora_boxes'].convert('L')).convert('RGB'), (890, 2572))
    sheet.save(OUT / 'characters.png')
    print('wrote', OUT / 'characters.png', sheet.size)


if __name__ == '__main__':
    main()
