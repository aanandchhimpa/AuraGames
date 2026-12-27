"""Shared palette and stage numbers (R7 section 3, 09 section 2). Every room uses only these.

Each material is (light, base, shadow). Taken from the accepted art test (assets/art_test/make_room_svg.py).
"""

W, H = 2400, 1080          # stage pixels (03, 3.2)
WALL_BOTTOM = 822          # where the back wall meets the floor
VP = (1200, 330)           # vanishing point for floor boards and side walls

INK = '#2B2140'
INK_SOFT = '#5A3148'
SHADOW = '#3E2F78'         # every shadow is blue-violet, multiplied
WALL = ('#B4D3C9', '#93BBB2', '#6C93A0')
WAINS = ('#7FA9A8', '#6A979B', '#4F7488')
FLOOR = ('#E8BB88', '#CF9764', '#96645F')
WOOD = ('#BF7350', '#97523F', '#623650')      # red-brown furniture
OAK = ('#D79A62', '#B87647', '#7C4A4C')       # lighter second wood
DARKWOOD = ('#8A4C48', '#6B3947', '#46284A')
CREAM = ('#FFF6E2', '#F3E2C2', '#CDAFAA')
RED = ('#EC6B4A', '#CC4A33', '#8B2C40')
BRASS = ('#FFDD8A', '#E3A93B', '#A8692F')
ROSE = ('#C97F8C', '#A85F76', '#6E3E63')
COAT = ('#E0A95A', '#BE8240', '#7E5050')
PLUM = ('#7C6AA0', '#57497F', '#3A2E5C')
TEAL = ('#5C96A0', '#3F7280', '#2E4C68')
PAINTED = ('#9DBBD0', '#6F93B2', '#48638C')   # blue painted wood
LEAF = ('#8DBB6A', '#5B9159', '#356457')
VIOLET = ('#D29BFF', '#9A5BE0', '#5B3592')
GLOW, MOON, MINT, UV = '#FFC76B', '#9DB7FF', '#A8FFE6', '#B26BFF'
BOOKS = [CREAM, DARKWOOD, TEAL, LEAF, PLUM, ROSE, OAK]   # no red: red is the focus accent
