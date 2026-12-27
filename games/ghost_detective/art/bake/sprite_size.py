#!/usr/bin/env python3
"""Sprite size trial for ghosts (task F-36c). Not part of the bake.

    python art/bake/bake.py office first, then:   python art/bake/sprite_size.py

Renders Ambrose (pose 'lost', as placed in the office doorway) twice, with the soft light baked in and without,
saves him in several ways and lays every result on the baked office, so size can be judged against what is seen.
Writes art/out/sheets/sprite_size.png (full size above, phone size below) and sprite_size.txt.
"""
import io
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ART = HERE.parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(ART))
import bake as BK                       # noqa: E402
from kit import ghosts as GH            # noqa: E402
from kit.draw import begin, finish, reseed   # noqa: E402

AT = (1846, 470, 1.04)
OUT = ART / 'out' / 'sheets'
# name, baked glow, stored at 1/scale, WebP quality (None = lossless)
TRIALS = [('A  glow baked in, full size, q88 (the F-36b way)', True, 1, 88),
          ('B  no glow, full size, q88', False, 1, 88),
          ('C  no glow, full size, q80', False, 1, 80),
          ('D  no glow, 2/3 size, q80  << chosen', False, 1.5, 80),
          ('E  no glow, 1/2 size, q80', False, 2, 80),
          ('F  no glow, 2/3 size, q60', False, 1.5, 60),
          ('G  no glow, 1/3 size, q80', False, 3, 80)]


def main():
    work = OUT / 'work'
    work.mkdir(parents=True, exist_ok=True)
    r = BK.Renderer()
    raw = {}
    try:
        for halo in (True, False):
            begin(7)
            reseed(7, 'ghost')
            GH.ghost(*AT, GH.AMBROSE, 'lost', halo=halo)
            p = work / f'size_trial_{"glow" if halo else "plain"}.svg'
            p.write_text(finish(), encoding='utf-8')
            raw[halo] = r.shot(p, p.with_suffix('.png'), True).convert('RGBA').copy()
        begin(7)
        GH.glow(*AT)
        p = work / 'size_trial_glow_only.svg'
        p.write_text(finish(), encoding='utf-8')
        glow = r.shot(p, p.with_suffix('.png'), True).convert('RGBA').copy()
    finally:
        r.close()
    room = Image.open(ART / 'out' / 'office' / 'preview' / 'base.png').convert('RGBA')
    view = (1620, 300, 2080, 900)                       # the doorway
    tiles, lines = [], []
    for name, halo, scale, q in TRIALS:
        im = raw[halo]
        bb = BK.bbox_of(np.asarray(im)[..., 3] > 2)
        crop = im.crop(bb)
        small = crop.resize((round(crop.width / scale), round(crop.height / scale)), Image.LANCZOS) if scale != 1 else crop
        buf = io.BytesIO()
        small.save(buf, 'WEBP', quality=q or 100, method=4, lossless=q is None)
        kb = len(buf.getvalue()) / 1024
        back = Image.open(io.BytesIO(buf.getvalue())).convert('RGBA').resize(crop.size, Image.BICUBIC)
        look = room.copy()
        if not halo:                                    # the app's shared glow sprite under the figure
            look.alpha_composite(glow)
        back.putalpha(back.getchannel('A').point(lambda v: int(v * .9)))
        look.alpha_composite(back, bb[:2])
        tiles.append((name, kb, look.crop(view).convert('RGB')))
        lines.append(f'{name:52s} {small.width:4d} x {small.height:4d} px  {kb:6.1f} KB')
    tw, th = view[2] - view[0], view[3] - view[1]
    k = 870 / 2400
    sheet = Image.new('RGB', (len(tiles) * (tw + 10) + 10, th + round(th * k) + 80), '#2B2140')
    dr = ImageDraw.Draw(sheet)
    for i, (name, kb, t) in enumerate(tiles):
        x = 10 + i * (tw + 10)
        dr.text((x, 8), f'{name}', fill='#FFF3DC')
        dr.text((x, 24), f'{kb:.1f} KB', fill='#FFDD8A')
        sheet.paste(t, (x, 44))
        sheet.paste(t.resize((round(tw * k), round(th * k)), Image.LANCZOS), (x, th + 60))
    OUT.mkdir(parents=True, exist_ok=True)
    sheet.save(OUT / 'sprite_size.png')
    text = '\n'.join(lines) + '\n'
    (OUT / 'sprite_size.txt').write_text(text, encoding='utf-8')
    print(text)
    print('wrote', OUT / 'sprite_size.png', sheet.size)


if __name__ == '__main__':
    main()
