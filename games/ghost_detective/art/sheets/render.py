"""Small helper for proof sheets: renders SVG pages with the bake's Chrome runner (one Chrome at a time)."""
import sys
from pathlib import Path

ART = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ART))
sys.path.insert(0, str(ART / 'bake'))

import bake as BK   # noqa: E402


def render(pages, work):
    """pages: {name: svg text}. Writes work/<name>.svg and .png, returns {name: PIL image (2400 x 1080)}."""
    work.mkdir(parents=True, exist_ok=True)
    r = BK.Renderer()
    out = {}
    try:
        for name, svg in pages.items():
            (work / f'{name}.svg').write_text(svg, encoding='utf-8')
            out[name] = r.shot(work / f'{name}.svg', work / f'{name}.png').convert('RGB').copy()
    finally:
        r.close()
    return out
