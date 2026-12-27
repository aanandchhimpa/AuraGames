#!/usr/bin/env python3
"""Art bake: one command turns a room recipe into the pictures the app ships.

    python art/bake/bake.py office            # all steps, about half a minute
    python art/bake/bake.py office --quality 80

Steps
  1. write the SVGs: base, one full painting for each patch, "all patches on", two id maps, the sprites
  2. render each SVG with the installed Chrome, without a window. ONE Chrome at a time (this PC has 8 GB).
  3. compare each state with the base, cut the changed rectangle (+8 px) = patch       (R7 4.6; 03 3.3)
  4. cut masks and tap areas of the tappable things out of the id maps
  5. save WebP + manifest.json (names, rectangles, sizes, hashes; RoomPicture as in 03 5.5)
  6. proof pictures in preview/ and the checks of check.py

Output: art/out/<room>/            (until task F-24 has made app/; then app/assets/art/)
          *.webp, manifest.json      what the app would ship
          work/                      SVG and PNG of every render, check_report.txt, bake_report.json
          preview/                   pictures for people: phone size, all patches on, with UI zones

Needs Python 3.12 with Pillow (WebP) and numpy, and Chrome. The SVG part (art/kit, art/<room>) is standard library only.
"""
import argparse
import hashlib
import importlib.util
import json
import os
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw

sys.dont_write_bytecode = True          # no __pycache__ folders in art/ (the repo does not ignore them)
HERE = Path(__file__).resolve().parent
ART = HERE.parent
sys.path.insert(0, str(HERE))
import check as CK   # noqa: E402

W, H = 2400, 1080
PAD = 8                      # px added round a changed rectangle (R7 4.6)
DIFF_MIN = 1                 # a pixel has changed when any channel differs by at least this
CHROME = os.environ.get('CHROME', r'C:\Program Files\Google\Chrome\Application\chrome.exe')
PHONE_W = 870                # a 14 cm wide phone picture on this screen (R7 rule 27)


# ---------------------------------------------------------------- Chrome, one at a time
# The bake waits only for the Chrome IT started (F-36c). Each headless Chrome is started inside its own Windows
# "job object": every helper process that this Chrome starts belongs to the same job, and the job can be asked
# how many of its processes are still alive. The owner's own browser is never counted, never waited for and
# never stopped. (Before, the bake counted every chrome.exe on the PC and waited 10 s per render whenever the
# owner's browser opened a tab.) On other systems the bake simply waits for the process it started.

class _Job:
    """A Windows job object round one process tree. Standard library only (ctypes)."""

    def __init__(self):
        import ctypes
        from ctypes import wintypes
        self.c = ctypes
        self.k = ctypes.WinDLL('kernel32', use_last_error=True)
        self.k.CreateJobObjectW.restype = wintypes.HANDLE
        self.k.CreateJobObjectW.argtypes = [ctypes.c_void_p, wintypes.LPCWSTR]
        self.k.AssignProcessToJobObject.argtypes = [wintypes.HANDLE, wintypes.HANDLE]
        self.k.QueryInformationJobObject.argtypes = [wintypes.HANDLE, ctypes.c_int, ctypes.c_void_p, wintypes.DWORD, ctypes.c_void_p]
        self.k.TerminateJobObject.argtypes = [wintypes.HANDLE, wintypes.UINT]
        self.k.CloseHandle.argtypes = [wintypes.HANDLE]
        self.h = self.k.CreateJobObjectW(None, None)
        if not self.h:
            raise OSError('CreateJobObjectW failed')

    def add(self, proc):
        if not self.k.AssignProcessToJobObject(self.h, int(proc._handle)):
            raise OSError('AssignProcessToJobObject failed')

    def alive(self):
        """Number of processes of this job that still run."""
        c = self.c

        class Info(c.Structure):                 # JOBOBJECT_BASIC_ACCOUNTING_INFORMATION
            _fields_ = [('a', c.c_longlong), ('b', c.c_longlong), ('c1', c.c_longlong), ('d', c.c_longlong),
                        ('faults', c.c_ulong), ('total', c.c_ulong), ('active', c.c_ulong), ('terminated', c.c_ulong)]
        info = Info()
        if not self.k.QueryInformationJobObject(self.h, 1, c.byref(info), c.sizeof(info), None):
            return 0
        return int(info.active)

    def kill(self):
        self.k.TerminateJobObject(self.h, 1)     # only the processes of this job: the Chrome we started

    def close(self):
        self.k.CloseHandle(self.h)


class Renderer:
    def __init__(self):
        self.profile = Path(tempfile.mkdtemp(prefix='ghost_bake_chrome_'))
        self.peak = 0
        self.seconds = []
        self.waits = []                           # seconds spent waiting for our helpers after each render
        self.left_over = 0
        self.pids = []

    def shot(self, svg: Path, png: Path, see_through=False, size=(W, H)):
        cmd = [CHROME, '--headless=new', '--disable-gpu', '--hide-scrollbars', f'--window-size={size[0]},{size[1]}',
               '--force-device-scale-factor=1', '--no-first-run', '--no-default-browser-check', '--disable-extensions',
               '--disable-background-networking', '--disable-component-update', '--disable-sync', '--disable-default-apps',
               '--mute-audio', '--in-process-gpu',
               f'--user-data-dir={self.profile}', f'--screenshot={png}']
        if see_through:
            cmd.append('--default-background-color=00000000')
        cmd.append(svg.resolve().as_uri())
        if png.exists():
            png.unlink()
        t0 = time.perf_counter()
        job = None
        if os.name == 'nt':
            import ctypes
            job = _Job()
            # started asleep, put into the job, then woken: so no helper can be born outside the job
            proc = subprocess.Popen(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, creationflags=0x00000004)
            try:
                job.add(proc)
            finally:
                ctypes.WinDLL('ntdll').NtResumeProcess(ctypes.c_void_p(int(proc._handle)))
        else:
            proc = subprocess.Popen(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        self.pids.append(proc.pid)
        try:
            while True:
                try:
                    proc.wait(timeout=0.3)
                    break
                except subprocess.TimeoutExpired:
                    if job:
                        self.peak = max(self.peak, job.alive())
                    if time.perf_counter() - t0 > 180:
                        job.kill() if job else proc.kill()                     # only the one we started
                        raise SystemExit(f'Chrome did not finish {svg.name} in 180 s')
            self.seconds.append(time.perf_counter() - t0)
            t1 = time.perf_counter()
            if job:                                # wait until every helper process of THIS Chrome is gone
                while job.alive() and time.perf_counter() - t1 < 10:
                    time.sleep(0.05)
                if job.alive():
                    self.left_over += job.alive()
                    job.kill()
            self.waits.append(time.perf_counter() - t1)
        finally:
            if job:
                job.close()
        if not png.exists():
            raise SystemExit(f'Chrome wrote no picture for {svg.name}')
        im = Image.open(png)
        if im.size != tuple(size):
            raise SystemExit(f'{png.name} is {im.size}, expected {tuple(size)}')
        return im

    def close(self):
        shutil.rmtree(self.profile, ignore_errors=True)


# ---------------------------------------------------------------- small helpers

def load_room(name):
    path = ART / name / f'{name}.py'
    spec = importlib.util.spec_from_file_location(f'room_{name}', path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def id_colour(i):
    return (40 + i * 23, 250 - i * 19, 60 + (i * 67) % 180)


def idmap_css(tap_ids):
    """Turns the painting into a flat map: every tappable thing in its own colour, the rest dark, no soft edges."""
    css = ['svg{shape-rendering:crispEdges}',
           '*{filter:none!important;opacity:1!important;mix-blend-mode:normal!important}',
           '[style*="mix-blend-mode"]{display:none!important}',
           '[fill]:not([fill="none"]){fill:rgb(0,0,0)!important}',
           '[stroke]{stroke:rgb(0,0,0)!important}']
    for i, t in enumerate(tap_ids):
        c = 'rgb(%d,%d,%d)' % id_colour(i)
        css.append(f'#tap_{t} [fill]:not([fill="none"]){{fill:{c}!important}}#tap_{t} [stroke]{{stroke:{c}!important}}')
    return ''.join(css)


def with_css(svg, css):
    return svg.replace('<defs>', f'<style>{css}</style><defs>', 1)


def bbox_of(mask):
    ys, xs = np.where(mask)
    if not len(xs):
        return None
    return int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1


def grow_area(x0, y0, x1, y1, least, lo_x=0, hi_x=W):
    """Rectangle round the thing, at least `least` px each way, kept inside the picture."""
    w, h = max(x1 - x0, least), max(y1 - y0, least)
    x = round((x0 + x1) / 2 - w / 2)
    y = round((y0 + y1) / 2 - h / 2)
    x = min(max(x, lo_x), hi_x - w)
    y = min(max(y, 0), H - h)
    return {'x': x, 'y': y, 'w': w, 'h': h}


def save_webp(im, path, quality, lossless=False):
    # method 6 is the smallest; with a see-through channel it is very slow on this PC, so those get method 4
    im.save(path, 'WEBP', quality=quality, method=4 if im.mode == 'RGBA' else 6, lossless=lossless, exact=False)
    return path.stat().st_size


def arr(im):
    return np.asarray(im.convert('RGB')).astype(np.int16)


# ---------------------------------------------------------------- the bake

def bake(name, quality=88):
    t_start = time.perf_counter()
    room = load_room(name)
    rid = room.ROOM['id']
    out = ART / 'out' / name
    if out.exists():
        shutil.rmtree(out)
    work, prev = out / 'work', out / 'preview'
    work.mkdir(parents=True)
    prev.mkdir()
    patch_ids = [p['id'] for p in room.PATCHES]
    tap_ids = [t['id'] for t in room.TAPS]
    times = {}

    # 1. SVG ---------------------------------------------------------------
    t0 = time.perf_counter()
    jobs = [('base', room.paint('base'), False)]
    for pid in patch_ids:
        jobs.append((f'state_{pid}', room.paint('base', frozenset([pid])), False))
    all_on = frozenset(patch_ids)
    jobs.append(('all_on', room.paint('base', all_on), False))
    css = idmap_css(tap_ids)
    jobs.append(('idmap_base', with_css(room.paint('base'), css), False))
    jobs.append(('idmap_all_on', with_css(room.paint('base', all_on), css), False))
    for s in room.SPRITES:
        jobs.append((s['id'], room.paint(s['id']), s['alpha']))
    for jname, svg, _ in jobs:
        (work / f'{jname}.svg').write_text(svg, encoding='utf-8')
    times['write_svg'] = time.perf_counter() - t0

    # 2. Chrome ------------------------------------------------------------
    t0 = time.perf_counter()
    r = Renderer()
    png = {}
    try:
        for jname, _, see_through in jobs:
            png[jname] = r.shot(work / f'{jname}.svg', work / f'{jname}.png', see_through).copy()
    finally:
        r.close()
    times['chrome'] = time.perf_counter() - t0
    t0 = time.perf_counter()

    files = {}                                   # file name -> bytes

    def ship(im, fname, **kw):
        files[fname] = save_webp(im, out / fname, kw.pop('quality', quality), **kw)
        return fname

    # 3. base + patches ------------------------------------------------------
    lap = time.perf_counter()
    base = png['base'].convert('RGB')
    base_a = arr(base)
    base_file = ship(base, f'{rid}.webp')
    patches, crops = [], {}
    for p in room.PATCHES:
        st = png[f"state_{p['id']}"].convert('RGB')
        changed = (np.abs(arr(st) - base_a).max(axis=-1) >= DIFF_MIN)
        bb = bbox_of(changed)
        if bb is None:
            raise SystemExit(f"patch {p['id']}: this state looks the same as the base")
        x0, y0, x1, y1 = max(bb[0] - PAD, 0), max(bb[1] - PAD, 0), min(bb[2] + PAD, W), min(bb[3] + PAD, H)
        crop = st.crop((x0, y0, x1, y1))
        crops[p['id']] = (crop, x0, y0)
        f = ship(crop, f"{rid}__{p['id']}.webp")
        patches.append({'id': p['id'], 'group': p['group'], 'file': f, 'x': x0, 'y': y0, 'w': x1 - x0, 'h': y1 - y0,
                        'changedPixels': int(changed.sum()), 'note': p['note']})

    times['patches'] = time.perf_counter() - lap
    lap = time.perf_counter()
    # 4. masks and tap areas -----------------------------------------------
    taps, masks, pictures = [], {}, {}
    maps = {'base': np.asarray(png['idmap_base'].convert('RGB')), 'all_on': np.asarray(png['idmap_all_on'].convert('RGB'))}
    all_rgb = np.asarray(png['all_on'].convert('RGB'))
    for i, t in enumerate(room.TAPS):
        variants = [('base', t['id'], None)]
        if t.get('shapeWhen'):
            variants.append(('all_on', f"{t['id']}__{t['shapeWhen']}", t['shapeWhen']))
        for which, key, when in variants:
            m = (maps[which] == np.array(id_colour(i), dtype=np.uint8)).all(axis=-1)
            bb = bbox_of(m)
            if bb is None:
                raise SystemExit(f'tappable thing {key} is not visible in the picture')
            x0, y0, x1, y1 = bb
            f = ship(Image.fromarray((m[y0:y1, x0:x1] * 255).astype(np.uint8)), f'{rid}__mask_{key}.webp', lossless=True)
            masks[key] = m
            pictures[key] = np.asarray(base) if which == 'base' else all_rgb
            taps.append({'id': t['id'], 'key': key, 'kind': t['kind'], 'when': when, 'goneWhen': t.get('goneWhen'), 'light': bool(t.get('light')),
                         'mask': f, 'visible': {'x': x0, 'y': y0, 'w': x1 - x0, 'h': y1 - y0}, 'visiblePixels': int(m.sum()),
                         'tapArea': grow_area(x0, y0, x1, y1, CK.TAP_MIN, *CK.MIDDLE),
                         'tapAreaEasy': grow_area(x0, y0, x1, y1, CK.TAP_EASY, *CK.MIDDLE)})

    times['masks'] = time.perf_counter() - lap
    lap = time.perf_counter()
    # 5. sprites -------------------------------------------------------------
    # sprite_img holds what the APP would draw: for a sprite that is stored smaller (scale > 1) the shipped file,
    # opened again and scaled up. So previews and checks see the real quality.
    sprites, sprite_img = [], {}
    for s in room.SPRITES:
        im = png[s['id']]
        if s['alpha']:
            im = im.convert('RGBA')
            a = np.asarray(im)[..., 3]
            if a.min() == 255:
                raise SystemExit(f"sprite {s['id']}: Chrome gave no see-through background")
            bb = bbox_of(a > 2)                  # cut tight
            if s.get('cutFrom'):
                # A front layer cut from the room: the SHAPE comes from the thing painted alone, the COLOUR from the
                # base picture itself. So it carries the light and the shadows that fall on it in the room, and laid
                # over the base it changes nothing. (Limit: nothing else may stand in front of the thing in the base.)
                im = Image.merge('RGBA', (*png['base'].convert('RGB').split(), im.getchannel('A')))
            scale = s.get('scale', 1)
        else:                                    # glow on a dark page: kept at half size, the app adds it ("screen")
            im = im.convert('RGB')
            bb = bbox_of(np.asarray(im).max(axis=-1) > 3)
            scale = 2 if s.get('half') else 1
        x0, y0, x1, y1 = bb
        x0, y0 = x0 - x0 % 2, y0 - y0 % 2
        x1, y1 = min(x1 + (x1 - x0) % 2, W), min(y1 + (y1 - y0) % 2, H)
        crop = im.crop((x0, y0, x1, y1))
        small = crop.resize((round((x1 - x0) / scale), round((y1 - y0) / scale)), Image.LANCZOS) if scale != 1 else crop
        fname = f"shared__{s['id']}.webp" if s.get('shared') else f"{rid}__{s['id']}.webp"
        q = quality if s['alpha'] and s['kind'] != 'ghostGlow' else 80
        if s['kind'] == 'ghost':
            q = CK.GHOST_WEBP_QUALITY
        f = ship(small, fname, quality=q)
        if scale != 1 and s['alpha']:
            crop = Image.open(out / f).convert('RGBA').resize(crop.size, Image.BICUBIC)
        sprite_img[s['id']] = (crop, x0, y0)
        sprites.append({'id': s['id'], 'kind': s['kind'], 'file': f, 'x': x0, 'y': y0, 'w': x1 - x0, 'h': y1 - y0, 'scale': scale,
                        'offWhen': s.get('offWhen'), 'important': bool(s.get('important')), 'behind': s.get('behind'),
                        'cutFrom': s.get('cutFrom'), 'shared': bool(s.get('shared')), 'who': s.get('who'), 'pose': s.get('pose'),
                        'anchor': list(s['at']) if s.get('at') else None})

    times['sprites'] = time.perf_counter() - lap
    lap = time.perf_counter()
    # 6. proof: do the patches line up? -------------------------------------
    target = arr(png['all_on'])
    exact = base.copy()
    for crop, x, y in crops.values():
        exact.paste(crop, (x, y))
    d = np.abs(arr(exact) - target).max(axis=-1)
    exact_wrong, exact_max = int((d > 0).sum()), int(d.max())
    shipped = Image.open(out / base_file).convert('RGB')
    for p in patches:
        shipped.paste(Image.open(out / p['file']).convert('RGB'), (p['x'], p['y']))
    ds = np.abs(arr(shipped) - target).mean(axis=-1)
    seam = np.zeros((H, W), bool)
    for p in patches:
        x0, y0, x1, y1 = p['x'], p['y'], p['x'] + p['w'], p['y'] + p['h']
        ring = np.zeros((H, W), bool)
        ring[max(y0 - 3, 0):y1 + 3, max(x0 - 3, 0):x1 + 3] = True
        ring[y0 + 3:y1 - 3, x0 + 3:x1 - 3] = False
        seam |= ring
    fit = (exact_wrong, exact_max, float(ds.mean()), int(np.abs(arr(shipped) - target).max()), float(ds[seam].mean()), float(ds[~seam].mean()))

    times['proof'] = time.perf_counter() - lap
    lap = time.perf_counter()
    # 7. manifest ------------------------------------------------------------
    manifest = {
        'version': 1,
        'room': rid,
        'stage': {'w': W, 'h': H},
        'webpQuality': quality,
        'testOnly': bool(room.ROOM.get('testOnly')),
        'roomPicture': {                          # 03 section 5.5 (Patch has w and h in addition)
            'id': rid, 'shell': room.ROOM['shell'], 'age': room.ROOM['age'], 'mirrored': room.ROOM['mirrored'],
            'base': base_file,
            'swaps': [],
            'states': [{k: p[k] for k in ('id', 'group', 'file', 'x', 'y', 'w', 'h')} for p in patches],
            'slots': [],
            'moods': room.MOODS,
        },
        # behind: this ghost is drawn UNDER the front layer of that id. cutFrom: the front layer is also part of the base picture.
        # anchor: x, y, scale of a ghost placement (x = middle, y = base of the neck); the shared glow is painted round its own anchor.
        'layers': [{k: s[k] for k in ('id', 'kind', 'file', 'x', 'y', 'w', 'h', 'scale', 'offWhen', 'behind', 'cutFrom', 'shared', 'who', 'pose', 'anchor')}
                   for s in sprites],
        'hotspotShapes': [{k: t[k] for k in ('id', 'kind', 'when', 'goneWhen', 'mask', 'visible', 'tapArea', 'tapAreaEasy')} for t in taps],
        'files': [{'file': f, 'bytes': b, 'sha256': sha(out / f)} for f, b in sorted(files.items())],
    }
    (out / 'manifest.json').write_text(json.dumps(manifest, indent=1) + '\n', encoding='utf-8')
    times['manifest'] = time.perf_counter() - lap
    times['cut_and_save'] = time.perf_counter() - t0
    t_bake = time.perf_counter() - t_start

    # 8. previews (not shipped) ---------------------------------------------
    t0 = time.perf_counter()
    previews(prev, shipped_base=Image.open(out / base_file).convert('RGB'), patches=patches, out=out, sprite_img=sprite_img,
             sprites=sprites, taps=taps, shipped_all=shipped, exact_diff=d, name=name)
    times['previews'] = time.perf_counter() - t0

    # 9. checks ------------------------------------------------------------
    t0 = time.perf_counter()
    results = []
    results += CK.check_patches(patches)
    results += CK.check_fit(*fit)
    results += CK.check_brightness(np.asarray(Image.open(out / base_file).convert('RGB')), 'the base picture')
    results += CK.check_brightness(np.asarray(Image.open(prev / 'app_look.png').convert('RGB')), 'the room with glow, ghost and vignette (as the app shows it)')
    results += CK.check_taps(taps, masks, pictures)
    # front layers cut from the room: laid over the base they must change nothing that can be seen
    shipped_base = Image.open(out / base_file).convert('RGB')
    for s in sprites:
        if s['kind'] == 'front' and s['cutFrom']:
            crop, x, y = sprite_img[s['id']]
            over = shipped_base.convert('RGBA')
            over.alpha_composite(crop, (x, y))
            results += CK.check_front_cut(s['id'], np.asarray(shipped_base), np.asarray(over.convert('RGB')))
    # ghosts: can each one be seen where it stands?
    base_look = app_look(shipped_base, sprite_img, sprites, ghost=None)
    for s in sprites:
        if s['kind'] == 'ghost':
            crop, x, y = sprite_img[s['id']]
            fig = np.zeros((H, W), bool)
            a = np.asarray(crop)[..., 3]
            fig[y:y + a.shape[0], x:x + a.shape[1]] = a >= 200
            hidden = 'nothing'
            if s['behind']:
                fc, fx, fy = sprite_img[s['behind']]
                fa = np.asarray(fc)[..., 3]
                cover = np.zeros((H, W), bool)
                cover[fy:fy + fa.shape[0], fx:fx + fa.shape[1]] = fa > 128
                fig_all = int(fig.sum())
                fig &= ~cover
                hidden = f"{100 - 100 * int(fig.sum()) / max(fig_all, 1):.0f}% of the figure is behind {s['behind']}"
            look = app_look(shipped_base, sprite_img, sprites, ghost=s['id'])
            results += CK.check_ghost(s['id'], np.asarray(look), np.asarray(base_look), fig, room.ghost_parts(s['id']), hidden)
    results += CK.check_ghost_sizes({s['id']: files[s['file']] for s in sprites if s['kind'] == 'ghost'},
                                    {s['id']: files[s['file']] for s in sprites if s['kind'] == 'ghostGlow'})
    things = [dict(key=t['key'], **t['visible']) for t in taps]
    for s in sprites:                            # of the ghost only the solid body counts, not its faint fade
        if s['important']:
            crop, x, y = sprite_img[s['id']]
            bx0, by0, bx1, by1 = bbox_of(np.asarray(crop)[..., 3] > 128)
            things.append({'key': s['id'], 'x': x + bx0, 'y': y + by0, 'w': bx1 - bx0, 'h': by1 - by0})
    results += CK.check_columns(things)
    results += CK.check_sizes(files[base_file], {p['id']: files[p['file']] for p in patches})
    text, fails = CK.report(results)
    times['checks'] = time.perf_counter() - t0

    sizes = '\n'.join(f'  {f:44s} {b / 1024:7.1f} KB' for f, b in sorted(files.items()))
    total_kb = sum(files.values()) / 1024
    summary = (
        f'ROOM {rid}  (WebP quality {quality})\n\nCHECKS\n{text}\n\nFILES\n{sizes}\n  {"all shipped files":44s} {total_kb:7.1f} KB\n\n'
        f'TIME\n  bake (SVG + Chrome + cut + WebP + manifest): {t_bake:.1f} s\n'
        f'    write {len(jobs)} SVGs {times["write_svg"]:.1f} s, Chrome {times["chrome"]:.1f} s for {len(jobs)} renders '
        f'(each {min(r.seconds):.1f}-{max(r.seconds):.1f} s), cut and save {times["cut_and_save"]:.1f} s '
        f'(patches {times["patches"]:.1f}, masks {times["masks"]:.1f}, sprites {times["sprites"]:.1f}, proof {times["proof"]:.1f}, manifest {times["manifest"]:.1f})\n'
        f'  previews {times["previews"]:.1f} s, checks {times["checks"]:.1f} s (not part of the bake time)\n\n'
        f'CHROME\n  one Chrome program at a time ({len(jobs)} runs, one after the other)\n'
        f'  only the Chrome that the bake started is counted and waited for (its own job object); other Chrome windows are ignored\n'
        f'  most processes of ours at one moment: {r.peak} (one headless Chrome = main process + its helpers)\n'
        f'  waiting for our helpers to end after a render: {sum(r.waits):.1f} s in all, longest {max(r.waits):.2f} s\n'
        f'  processes of ours that had to be stopped after 10 s: {r.left_over}\n')
    (work / 'check_report.txt').write_text(summary, encoding='utf-8')
    (work / 'bake_report.json').write_text(json.dumps({
        'room': rid, 'quality': quality, 'bakeSeconds': round(t_bake, 2), 'steps': {k: round(v, 2) for k, v in times.items()},
        'chromeRuns': len(jobs), 'chromeSecondsEach': [round(x, 2) for x in r.seconds], 'chromePeakProcesses': r.peak,
        'chromeLeftOver': r.left_over, 'filesKb': {f: round(b / 1024, 1) for f, b in sorted(files.items())}, 'failedChecks': fails,
        'patches': patches}, indent=1) + '\n', encoding='utf-8')
    print(summary)
    return fails


# ---------------------------------------------------------------- pictures for people

def screen(a, b):
    return 255 - (255 - a.astype(np.float32)) * (255 - b.astype(np.float32)) / 255


def phone(im):
    return im.resize((PHONE_W, round(im.height * PHONE_W / im.width)), Image.LANCZOS)


def app_look(room_rgb, sprite_img, sprites, off=frozenset(), ghost='first', vignette=True):
    """Imitates the layers of 03 section 3.3 that the app draws: front objects, one ghost with its glow, lamp glow, soft corner shade.

    ghost: the id of the ghost placement to show, 'first' = the first one of the room, None = no ghost.
    A ghost with `behind` is drawn UNDER that front layer (and its glow under both); every other ghost is above all fronts.
    """
    im = room_rgb.convert('RGBA')
    by_id = {s['id']: s for s in sprites}
    ghosts = [s for s in sprites if s['kind'] == 'ghost']
    gs = None
    if ghost == 'first' or ghost is True:
        gs = ghosts[0] if ghosts else None
    elif ghost:
        gs = by_id[ghost]

    def put_ghost():
        glow = by_id.get('ghost_glow')
        if glow and gs.get('anchor'):             # the shared glow, moved to this ghost and scaled like it
            crop, x, y = sprite_img[glow['id']]
            ax, ay, sc = gs['anchor']
            gx, gy = glow['anchor'][0], glow['anchor'][1]
            g2 = crop.resize((round(crop.width * sc), round(crop.height * sc)), Image.BICUBIC)
            layer = Image.new('RGBA', im.size, (0, 0, 0, 0))
            layer.paste(g2, (round(ax + (x - gx) * sc), round(ay + (y - gy) * sc)))
            im.alpha_composite(layer)
        crop, x, y = sprite_img[gs['id']]
        layer = crop.copy()                       # the app makes the ghost a little see-through
        layer.putalpha(layer.getchannel('A').point(lambda v: int(v * .9)))
        im.alpha_composite(layer, (x, y))

    if gs and gs.get('behind'):
        put_ghost()
    for s in sprites:
        if s['kind'] == 'front':
            crop, x, y = sprite_img[s['id']]
            im.alpha_composite(crop, (x, y))
    if gs and not gs.get('behind'):
        put_ghost()
    a = np.asarray(im.convert('RGB')).astype(np.float32)
    for s in sprites:
        if s['kind'] == 'glow' and s['offWhen'] not in off:
            crop, x, y = sprite_img[s['id']]
            g = np.asarray(crop).astype(np.float32)
            a[y:y + g.shape[0], x:x + g.shape[1]] = screen(a[y:y + g.shape[0], x:x + g.shape[1]], g)
    if vignette:                                 # violet, never black; strongest in the corners
        yy, xx = np.mgrid[0:H, 0:W]
        rr = np.hypot((xx - W * .54) / (W * .68), (yy - H * .5) / (H * .68))
        k = np.clip((rr - .62) / .38, 0, 1)[..., None] * .26
        a = a * (1 - k) + a * (np.array([0x3E, 0x2F, 0x78]) / 255) * k
    return Image.fromarray(np.clip(a, 0, 255).astype(np.uint8))


def previews(prev, shipped_base, patches, out, sprite_img, sprites, taps, shipped_all, exact_diff, name):
    shipped_base.save(prev / 'base.png')
    phone(shipped_base).save(prev / f'base_{PHONE_W}.png')
    phone(shipped_base.convert('L')).save(prev / f'base_grey_{PHONE_W}.png')
    for p in patches:                             # each state = shipped base + that one shipped patch
        st = shipped_base.copy()
        st.paste(Image.open(out / p['file']).convert('RGB'), (p['x'], p['y']))
        st.save(prev / f"state_{p['id']}.png")
        look = app_look(st, sprite_img, sprites, off=frozenset([p['id']]), ghost=None)
        phone(look).save(prev / f"state_{p['id']}_{PHONE_W}.png")
        m = 60
        box = (max(p['x'] - m, 0), max(p['y'] - m, 0), min(p['x'] + p['w'] + m, W), min(p['y'] + p['h'] + m, H))
        pair = Image.new('RGB', ((box[2] - box[0]) * 2 + 12, box[3] - box[1]), '#F6E7C8')
        pair.paste(shipped_base.crop(box), (0, 0))
        pair.paste(st.crop(box), (box[2] - box[0] + 12, 0))
        pair.save(prev / f"patch_{p['id']}_before_after.png")
    shipped_all.save(prev / 'all_patches_on.png')
    phone(shipped_all).save(prev / f'all_patches_on_{PHONE_W}.png')
    # where the laid-on patches differ from a full painting of the same state: must stay empty (dark)
    Image.fromarray(np.clip(exact_diff * 40, 0, 255).astype(np.uint8)).save(prev / 'all_patches_on_difference.png')
    look = app_look(shipped_base, sprite_img, sprites)
    look.save(prev / 'app_look.png')
    phone(look).save(prev / f'app_look_{PHONE_W}.png')
    phone(look.convert('L')).save(prev / f'app_look_grey_{PHONE_W}.png')
    for s in sprites:                             # every other ghost placement: whole room, and a close look in colour and grey
        if s['kind'] != 'ghost':
            continue
        lk = look if s is [q for q in sprites if q['kind'] == 'ghost'][0] else app_look(shipped_base, sprite_img, sprites, ghost=s['id'])
        tag = s['id']
        if lk is not look:
            lk.save(prev / f'app_look_{tag}.png')
            phone(lk).save(prev / f'app_look_{tag}_{PHONE_W}.png')
            phone(lk.convert('L')).save(prev / f'app_look_{tag}_grey_{PHONE_W}.png')
        cx, cy = s['x'] + s['w'] // 2, s['y'] + s['h'] // 2
        box = (max(cx - 330, 0), max(cy - 330, 0), min(cx + 330, W), min(cy + 330, H))
        near = lk.crop(box)
        k = PHONE_W / W
        small = near.resize((round(near.width * k), round(near.height * k)), Image.LANCZOS)
        pair = Image.new('RGB', (near.width * 2 + 12 + small.width * 2 + 24, near.height), '#F6E7C8')
        pair.paste(near, (0, 0))
        pair.paste(near.convert('L').convert('RGB'), (near.width + 12, 0))
        pair.paste(small, (near.width * 2 + 24, 0))
        pair.paste(small.convert('L').convert('RGB'), (near.width * 2 + 36 + small.width, 0))
        pair.save(prev / f'ghost_{tag}_close.png')
    phone(app_look(shipped_all, sprite_img, sprites, off=frozenset(p['id'] for p in patches))).save(prev / f'app_look_all_patches_on_{PHONE_W}.png')
    # 16:9 phone: the middle 1920 px, with the places of the UI columns, the tap areas and the patch rectangles
    z = look.convert('RGBA')
    ov = Image.new('RGBA', z.size, (0, 0, 0, 0))
    dr = ImageDraw.Draw(ov)
    c = CK.COLUMNS['16:9']
    for side in ('left', 'right'):
        dr.rectangle(c[side], fill=(255, 243, 220, 150), outline=(43, 33, 64, 255), width=4)
    for t in taps:
        a = t['tapArea']
        dr.rectangle((a['x'], a['y'], a['x'] + a['w'], a['y'] + a['h']), outline=(227, 169, 59, 255), width=4)
    for p in patches:
        dr.rectangle((p['x'], p['y'], p['x'] + p['w'], p['y'] + p['h']), outline=(178, 58, 43, 255), width=3)
    z.alpha_composite(ov)
    z = z.convert('RGB').crop((c['view'][0], 0, c['view'][1], H))
    z.save(prev / 'zones_16x9.png')
    phone(z).save(prev / f'zones_16x9_{PHONE_W}.png')


def main():
    ap = argparse.ArgumentParser(description='Bake one room: SVG -> Chrome -> WebP, patches, masks, manifest, checks.')
    ap.add_argument('room', help='folder name under art/, for example: office')
    ap.add_argument('--quality', type=int, default=88, help='WebP quality (03 section 8.3: 88, or 80 if the app gets too large)')
    a = ap.parse_args()
    fails = bake(a.room, a.quality)
    sys.exit(1 if fails else 0)


if __name__ == '__main__':
    main()
