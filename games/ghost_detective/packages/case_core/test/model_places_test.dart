import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

import 'model_check.dart';

const area = {'x': 900, 'y': 380, 'w': 420, 'h': 360};
const tapArea = {'x': 860, 'y': 340, 'w': 500, 'h': 440};
const hasCard = {'hasCard': 'C4'};
const lightOff = {
  'switchIs': ['wall_light', false],
};

const patch = {
  'id': 'drawer_open',
  'group': 'desk',
  'file': 'r_kl2_parlour_a__drawer_open.webp',
  'x': 1210,
  'y': 640,
};

const slot = {
  'id': 'table',
  'area': area,
  'size': 'medium',
  'tapArea': tapArea,
};

const softLight = {
  'x': 1500,
  'y': 300,
  'radius': 420,
  'colour': 'ffd9a0',
  'strength': 0.6,
};

const moodLight = {
  'matrix': [
    0.9, 0.05, 0.05, 0.5, 4.5, //
    0.05, 0.8, 0.05, 0.5, 2.5,
    0.05, 0.05, 0.7, 0.5, 8.5,
    0.5, 0.25, 0.75, 1.5, 0.5,
  ],
  'lights': [softLight],
  'glow': 0.35,
};

const roomPicture = {
  'id': 'r_kl2_parlour_a',
  'shell': 'parlour',
  'age': 1930,
  'mirrored': true,
  'base': 'r_kl2_parlour_a.webp',
  'swaps': [patch],
  'states': [patch],
  'slots': [slot],
  'moods': {'evening': moodLight, 'night': moodLight},
};

const gain = {'kind': 'card', 'id': 'C4'};

const hotspot = {
  'id': 'desk_drawer',
  'area': area,
  'kind': 'container',
  'target': 'closeup_drawer',
  'activeWhen': hasCard,
  'needs': lightOff,
  'needsItem': 'small_key',
  'gives': [gain],
};

const stateRule = {'patch': 'drawer_open', 'when': hasCard};

const placedObject = {
  'object': 'obj_glove',
  'slot': 'table',
  'state': 'open',
  'when': hasCard,
};

const room = {
  'id': 'waiting',
  'picture': 'r_kl2_parlour_a',
  'mapX': 2,
  'mapY': 1,
  'left': 'hall',
  'right': 'office',
  'opensWhen': hasCard,
  'swapsOn': ['desk', 'stove'],
  'statesOn': [stateRule],
  'objects': [placedObject],
  'hotspots': [hotspot],
};

const closeUp = {
  'id': 'closeup_drawer',
  'picture': 'cu_drawer',
  'parentRoom': 'waiting',
  'states': [
    {
      'id': 'drawer_open',
      'group': 'drawer',
      'file': 'cu_drawer_open',
      'x': 400,
      'y': 300,
    },
    {
      'id': 'key_gone',
      'group': 'key',
      'file': 'cu_drawer_no_key',
      'x': 700,
      'y': 500,
    },
  ],
  'statesOn': [
    {
      'patch': 'drawer_open',
      'when': {'puzzleDone': 'Z1'},
    },
    {
      'patch': 'key_gone',
      'when': {'hasItem': 'small_key'},
    },
  ],
  'hotspots': [hotspot],
};

const item = {
  'id': 'small_key',
  'picture': 'obj_small_key',
  'usedAt': ['desk_drawer'],
  'combinesWith': 'ring',
  'makes': 'key_on_ring',
  'examineGives': [gain],
  'isEvidence': true,
};

void main() {
  checkModel(
    'RoomPicture',
    full: roomPicture,
    required: {'id', 'shell', 'age', 'base'},
    read: RoomPicture.read,
  );
  checkModel(
    'Patch',
    full: patch,
    required: {'id', 'group', 'file', 'x', 'y'},
    read: Patch.read,
  );
  checkModel(
    'Slot',
    full: slot,
    required: {'id', 'area', 'size', 'tapArea'},
    read: Slot.read,
  );
  checkModel(
    'MoodLight',
    full: moodLight,
    required: {'matrix', 'glow'},
    read: MoodLight.read,
  );
  checkModel(
    'SoftLight',
    full: softLight,
    required: {'x', 'y', 'radius', 'colour', 'strength'},
    read: SoftLight.read,
  );
  checkModel(
    'Room',
    full: room,
    required: {'id', 'picture', 'mapX', 'mapY', 'opensWhen'},
    read: Room.read,
  );
  checkModel(
    'StateRule',
    full: stateRule,
    required: {'patch', 'when'},
    read: StateRule.read,
  );
  checkModel(
    'PlacedObject',
    full: placedObject,
    required: {'object', 'slot', 'when'},
    read: PlacedObject.read,
  );
  checkModel(
    'CloseUp',
    full: closeUp,
    required: {'id', 'picture', 'parentRoom'},
    read: CloseUp.read,
  );
  checkModel(
    'Hotspot',
    full: hotspot,
    required: {'id', 'area', 'kind', 'activeWhen', 'needs'},
    read: Hotspot.read,
  );
  checkModel('Gain', full: gain, required: {'kind', 'id'}, read: Gain.read);
  checkModel('Item', full: item, required: {'id', 'picture'}, read: Item.read);

  test('a close-up has states of its own, like a room', () {
    final c = CloseUp.read(node(closeUp));
    expect(c.states.map((p) => p.id), ['drawer_open', 'key_gone']);
    expect(c.statesOn.first.patch, 'drawer_open');
    expect(c.statesOn.first.when, const PuzzleDone('Z1'));
    expect(c.statesOn.last.when, const HasItem('small_key'));
    expect(() => c.states.clear(), throwsUnsupportedError);
    expect(() => c.statesOn.clear(), throwsUnsupportedError);
  });

  test('the fields hold what the file says', () {
    final r = Room.read(node(room));
    expect(r.id, 'waiting');
    expect(r.left, 'hall');
    expect(r.right, 'office');
    expect(r.opensWhen, const HasCard('C4'));
    expect(r.swapsOn, ['desk', 'stove']);
    expect(r.statesOn.single.patch, 'drawer_open');
    expect(r.objects.single.state, 'open');
    final h = r.hotspots.single;
    expect(h.kind, HotspotKind.container);
    expect(h.area, const Area(900, 380, 420, 360));
    expect(h.needs, const SwitchIs('wall_light', false));
    expect(h.gives.single, const Gain(GainKind.card, 'C4'));

    final p = RoomPicture.read(node(roomPicture));
    expect(p.mirrored, isTrue);
    expect(p.moods.keys, [Mood.evening, Mood.night]);
    expect(p.moods[Mood.night]!.lights.single.colour, 'ffd9a0');
    expect(p.slots.single.size, SlotSize.medium);

    final i = Item.read(node(item));
    expect(i.usedAt, ['desk_drawer']);
    expect(i.isEvidence, isTrue);
  });

  test('a small room: what may be missing is empty, null or false', () {
    final r = Room.read(
      node({
        'id': 'hall',
        'picture': 'r_kl2_hall_a',
        'mapX': 0,
        'mapY': 0,
        'opensWhen': <String, Object?>{},
      }),
    );
    expect(r.left, isNull);
    expect(r.opensWhen, const Always());
    expect(r.hotspots, isEmpty);
    expect(
      r,
      const Room(id: 'hall', picture: 'r_kl2_hall_a', mapX: 0, mapY: 0),
    );
    final i = Item.read(node({'id': 'ring', 'picture': 'obj_ring'}));
    expect(i.isEvidence, isFalse);
    expect(i.toJson(), {'id': 'ring', 'picture': 'obj_ring'});
  });

  test('a list that was read cannot be changed', () {
    final r = Room.read(node(room));
    expect(() => r.hotspots.clear(), throwsUnsupportedError);
    expect(() => r.swapsOn.add('x'), throwsUnsupportedError);
    final p = RoomPicture.read(node(roomPicture));
    expect(() => p.moods.clear(), throwsUnsupportedError);
    expect(() => p.moods[Mood.night]!.matrix[0] = 1, throwsUnsupportedError);
  });

  test('two classes with the same JSON are not equal', () {
    const same = {'id': 'a', 'picture': 'p'};
    expect(Item.read(node(same)).toJson(), same);
    expect(
      Item.read(node(same)),
      isNot(const CloseUp(id: 'a', picture: 'p', parentRoom: 'r')),
    );
  });

  test('errors inside lists name the whole place', () {
    final badGain = {
      ...room,
      'hotspots': [
        hotspot,
        {
          ...hotspot,
          'gives': [
            gain,
            {'kind': 'coin', 'id': 'C4'},
          ],
        },
      ],
    };
    expect(
      errorOf(() => Room.read(node(badGain))),
      'f.json: hotspots[1].gives[1].kind is "coin", but must be one of: '
      'item, card, equipment',
    );
    final badCond = {
      ...closeUp,
      'hotspots': [
        {
          ...hotspot,
          'needs': {'hasKey': 'k'},
        },
      ],
    };
    expect(
      errorOf(() => CloseUp.read(node(badCond))),
      'f.json: hotspots[0].needs.hasKey is an unknown key',
    );
    final badId = {
      ...item,
      'usedAt': ['desk_drawer', 'desk drawer'],
    };
    expect(
      errorOf(() => Item.read(node(badId))),
      'f.json: usedAt[1] is not a valid id: "desk drawer"',
    );
  });

  test('a mood that does not exist names its key', () {
    final bad = {
      ...roomPicture,
      'moods': {'evening': moodLight, 'noon': moodLight},
    };
    expect(
      errorOf(() => RoomPicture.read(node(bad))),
      'f.json: moods.noon is not a mood. The key must be one of: '
      'evening, night, morning',
    );
  });

  test('the colour of a light is 6 hex digits', () {
    for (final good in ['ffd9a0', 'FFD9A0', '000000']) {
      expect(SoftLight.read(node({...softLight, 'colour': good})).colour, good);
    }
    for (final bad in ['ffd9a', 'ffd9a0f', '#ffd9a0', 'yellow', '']) {
      expect(
        errorOf(() => SoftLight.read(node({...softLight, 'colour': bad}))),
        'f.json: colour must be 6 hex digits such as ffd9a0, but is "$bad"',
        reason: bad,
      );
    }
  });

  test('a model is equal to itself without being written', () {
    final r = Room.read(node(room));
    expect(r == r, isTrue);
    expect(identical(r, Room.read(node(room))), isFalse);
    expect(r, Room.read(node(room)));
  });

  test('a colour matrix must have 20 numbers', () {
    final bad = {
      ...moodLight,
      'matrix': [1, 0, 0],
    };
    expect(
      errorOf(() => MoodLight.read(node(bad))),
      'f.json: matrix must have 20 numbers, but has 3',
    );
  });
}
