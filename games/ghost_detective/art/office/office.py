#!/usr/bin/env python3
"""The detective's office, early evening: the room as data plus calls into the kit.

This is the proof room of task F-36 (art bake). It is the accepted art-test room, tidied:
fewer things, one focus (lamp + red box), the door inside the free middle, no baked glow or vignette.

Bake it with:   python art/bake/bake.py office

What a room module must give the bake:
  ROOM      id and facts of the room picture (03, 5.5 RoomPicture)
  PATCHES   the state patches. The bake paints the room once with each one switched on and cuts the difference.
  TAPS      the tappable things (their shapes come from the `tap(...)` groups in the drawing)
  SPRITES   layers that the app draws by itself: front object, ghost, lamp glow
  MOODS     light moods as numbers
  paint(layer, on)  -> SVG text

EVERYTHING BELOW THAT IS MARKED "invented" EXISTS ONLY TO TEST THE PIPELINE.
The real office (task V-08, 09 section 8.2) decides its own things, states and hotspots.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from kit import ghosts as GH          # noqa: E402
from kit import light as LT            # noqa: E402
from kit import objects as O           # noqa: E402
from kit import shell as S             # noqa: E402
from kit.draw import begin, finish, reseed   # noqa: E402

ROOM = {
    'id': 'r_office_a',
    'shell': 'office',
    'age': 1930,
    'mirrored': False,
    'seed': 7,
    'testOnly': True,                 # invented for F-36
}

# Where things stand (stage pixels). Used by the drawing and by the data below.
DESK = (1330, 906)
LAMP = (1150, 642, .9)
BOX = (1378, 646, .8)
CHAIR = (1004, 1052, .96)      # left of the knee hole: no drawer is covered, top rail clear below the desk top
GHOST = (1846, 470, 1.04)       # Ambrose Tilley: x = middle, y = base of his neck

# State patches (all invented for the test). `group`: patches of one group replace each other,
# so they may overlap. Patches of different groups can be on together and must not overlap.
PATCHES = [
    {'id': 'drawer_open', 'group': 'desk_drawer', 'note': 'big desk drawer pulled open'},
    {'id': 'lamp_off', 'group': 'lamp', 'note': 'desk lamp switched off (the app also hides glow_lamp)'},
    {'id': 'key_taken', 'group': 'key', 'note': 'the key is gone from its board'},
    {'id': 'letter_taken', 'group': 'letter', 'note': 'the letter is gone from the floor'},
    {'id': 'box_open', 'group': 'red_box', 'note': 'the red strongbox stands open'},
]

# Tappable things (invented for the test; at most 8, 03 section 5.5).
# goneWhen: the patch that removes the thing. shapeWhen: the patch that changes its shape (second mask).
TAPS = [
    {'id': 'painting', 'kind': 'story'},
    {'id': 'key', 'kind': 'item', 'goneWhen': 'key_taken'},
    {'id': 'lamp', 'kind': 'switchKind', 'shapeWhen': 'lamp_off', 'light': True},
    {'id': 'red_box', 'kind': 'lock', 'shapeWhen': 'box_open'},
    {'id': 'framed_photo', 'kind': 'story'},
    {'id': 'desk_drawer', 'kind': 'container', 'shapeWhen': 'drawer_open'},
    {'id': 'radio', 'kind': 'machine'},
    {'id': 'letter', 'kind': 'item', 'goneWhen': 'letter_taken'},
]

# Layers the app draws by itself (03, 3.3: layers 6, 7 and 8).
SPRITES = [
    {'id': 'front_chair', 'kind': 'front', 'alpha': True},
    {'id': 'ghost_shy', 'kind': 'ghost', 'alpha': True, 'important': True},
    {'id': 'glow_lamp', 'kind': 'glow', 'alpha': False, 'half': True, 'offWhen': 'lamp_off'},
]

# Light moods (invented numbers; the app owns the real ones). matrix = 4 x 5 colour matrix, row by row.
MOODS = {
    'evening': {
        'matrix': [1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0],
        'lights': [{'x': LAMP[0], 'y': LAMP[1] - 190, 'radius': 600, 'colour': '#FFC76B', 'strength': 0.5}],
        'glow': 1.0,
    },
}

FOCUS = ['lamp', 'red_box']           # the one focal point (R7 rule 17)


def _put(name, fn, *a, **k):
    """Draws one object with its own random numbers, so no object depends on another."""
    reseed(ROOM['seed'], name)
    fn(*a, **k)


def paint(layer='base', on=frozenset()):
    """Returns the SVG text of one layer. `on` = ids of the patches that are switched on."""
    begin(ROOM['seed'])
    if layer == 'front_chair':
        _put('chair', O.chair, *CHAIR)
        return finish()
    if layer == 'ghost_shy':
        _put('ghost', GH.ghost, *GHOST, GH.AMBROSE, 'lost')
        return finish()
    if layer == 'glow_lamp':
        _put('glow', LT.lamp_glow, LAMP[0], LAMP[1] - 190 * LAMP[2], LAMP[2])
        return finish(background='black')
    assert layer == 'base', layer

    _put('wall', S.wall)
    _put('wainscot', S.wainscot)
    _put('wall_light', LT.window_light, 'matrix(1 .14 -.3 1 1392 150)', .34)
    _put('floor', S.floor)
    _put('box', S.side_walls_and_ceiling)
    _put('window', O.window, 800, 142)
    _put('painting', O.painting, 1200, 236)
    _put('key_plaque', O.key_plaque, 1530, 284, .9, key='key_taken' not in on)
    _put('door', O.door, 1834, 838)
    _put('bookshelf', O.bookshelf, 300, 858)
    _put('cabinet', O.cabinet, 800, 878, .82)
    _put('coat_stand', O.coat_stand, 518, 886)
    _put('radio', O.radio, 800, 688, .95)
    _put('rug', S.rug, 1390, 990, .84)
    _put('umbrella_stand', O.umbrella_stand, 2290, 880)
    _put('floor_light', LT.window_light, 'matrix(1.2 0 .95 .52 548 896)', .4)
    _put('desk', O.desk, *DESK, drawer_open='drawer_open' in on)
    _put('desk_lamp', O.desk_lamp, *LAMP, on='lamp_off' not in on)
    _put('framed_photo', O.framed_photo, 1586, 642, .8)
    _put('red_box', O.red_box, *BOX, opened='box_open' in on)
    _put('leaf_plant', O.leaf_plant, 84, 930)
    if 'letter_taken' not in on:
        _put('letter', O.letter, 1878, 978, .9)
    _put('lift', LT.lift, .3)
    return finish()


if __name__ == '__main__':
    print('Use:  python art/bake/bake.py office')
