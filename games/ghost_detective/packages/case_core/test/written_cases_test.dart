/// The forms that the written cases (06) need, each as a small case. They
/// prove that the model can hold them, and how.
library;

import 'dart:convert';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

const file = 'f.json';
const always = <String, Object?>{};
const area = {'x': 100, 'y': 100, 'w': 200, 'h': 200};
const beside = {'x': 400, 'y': 100, 'w': 200, 'h': 200};

Map<String, Object?> hotspot(
  String id,
  String kind, {
  String? target,
  Object? needs,
  Object? activeWhen,
  String? needsItem,
  List<Object?>? gives,
  Map<String, int> at = area,
}) => {
  'id': id,
  'area': at,
  'kind': kind,
  'target': ?target,
  'activeWhen': activeWhen ?? always,
  'needs': needs ?? always,
  'needsItem': ?needsItem,
  'gives': ?gives,
};

Map<String, Object?> room(String id, [List<Object?> hotspots = const []]) => {
  'id': id,
  'picture': 'r_kl1_${id}_a',
  'mapX': 0,
  'mapY': 0,
  'opensWhen': always,
  if (hotspots.isNotEmpty) 'hotspots': hotspots,
};

Map<String, Object?> card(String id, String kind, String proof) => {
  'id': id,
  'kind': kind,
  'proof': proof,
  'group': 1,
};

Map<String, Object?> pane(String id) => {
  'id': id,
  'opensWhen': always,
  'answers': [
    {'id': 'a'},
    {'id': 'b'},
    {'id': 'c'},
  ],
  'right': 'a',
};

Map<String, Object?> ghost({String? falseBeliefCard, bool withKey = false}) => {
  'id': 'g1',
  'personId': 'clerk',
  'beats': 2,
  'look': 'ghost_clerk',
  if (withKey) 'falseBeliefCard': falseBeliefCard,
};

/// A house file with one ghost and the given parts.
Map<String, Object?> houseFile(Map<String, Object?> parts) => {
  'format': 1,
  'id': 'written',
  'rev': 1,
  'kind': 'house',
  'chapter': 1,
  'address': 'kl1',
  'year': 1960,
  'mood': 'evening',
  'minutes': 18,
  'opensWhen': always,
  'askingOpens': always,
  'startRoom': 'office',
  'people': [
    {'id': 'clerk', 'portrait': 'silhouette'},
  ],
  'ghosts': [ghost()],
  'rooms': [room('office')],
  'ending': {'kindTruthWhen': always},
  'closingBonus': 10,
  ...parts,
};

CaseFile read(Map<String, Object?> json) =>
    CaseFile.parse(jsonEncode(json), file: file);

List<String> problems(Map<String, Object?> json) => [
  for (final p in findLinkProblems(read(json), file: file)) p.toString(),
];

void main() {
  test('the base of these tests is a good case', () {
    expect(problems(houseFile({})), isEmpty);
  });

  group('a hotspot that changes (03, section 5.5):', () {
    test('locked until a pane is lit, then a machine', () {
      final json = houseFile({
        'rooms': [
          room('office', [
            hotspot(
              'cupboard',
              'machine',
              target: 'Z1',
              needs: {'paneLit': 'P1'},
            ),
          ]),
        ],
        'puzzles': [
          {
            'id': 'Z1',
            'type': 'numberLock',
            'level': 'easy',
            'layout': {'wheels': 3},
            'opensWhen': {'paneLit': 'P1'},
            'gives': [
              {'kind': 'equipment', 'id': 'radio'},
            ],
          },
        ],
        'panes': [pane('P1')],
      });
      expect(problems(json), isEmpty);
      final cupboard = read(json).rooms.single.hotspots.single;
      // One kind for its whole life. The text for "not yet" is the first
      // form of the thing.
      expect(cupboard.kind, HotspotKind.machine);
      expect(cupboard.needs, const PaneLit('P1'));
      expect(
        expectedTextKeys(read(json)).required,
        contains('hotspots.cupboard.notYet'),
      );
    });

    test('a door that opens later, and that the meter reads', () {
      final json = houseFile({
        'rooms': [
          room('office', [
            hotspot(
              'stairs_door',
              'door',
              target: 'stairs',
              needs: {'paneLit': 'P1'},
            ),
          ]),
          {
            ...room('stairs'),
            'opensWhen': {'paneLit': 'P1'},
          },
        ],
        'cards': [card('M3', 'strip', 'meter')],
        // The source is not a part of the hotspot. It only lies at the
        // same place of the picture.
        'emf': [
          {
            'id': 'sign',
            'place': 'office',
            'x': 200,
            'y': 200,
            'reach': 400,
            'height': 4,
            'feeling': 'longing',
            'ghost': 'g1',
            'card': 'M3',
            'activeWhen': always,
          },
        ],
        'panes': [pane('P1')],
      });
      expect(problems(json), isEmpty);
      expect(
        stripTruth(read(json), 'M3'),
        const StripTruth(feeling: Feeling.longing, beats: 2),
      );
    });

    test('a lock with a close-up behind it', () {
      final json = houseFile({
        'rooms': [
          room('office', [
            hotspot(
              'recipe_box',
              'container',
              target: 'closeup_box',
              needs: {'hasCard': 'C7'},
            ),
          ]),
        ],
        'closeUps': [
          {
            'id': 'closeup_box',
            'picture': 'cu_box',
            'parentRoom': 'office',
            'hotspots': [
              hotspot('box_wheels', 'lock', target: 'Z1'),
              hotspot(
                'spoon',
                'item',
                activeWhen: {'puzzleDone': 'Z1'},
                // First the photo, then the pocket.
                needs: {'hasCard': 'V5'},
                gives: [
                  {'kind': 'item', 'id': 'spoon'},
                ],
              ),
            ],
          },
        ],
        'items': [
          {'id': 'spoon', 'picture': 'obj_spoon'},
        ],
        'cards': [card('C7', 'paper', 'thing'), card('V5', 'uvPhoto', 'light')],
        'uv': [
          {
            'id': 'ribbon',
            'place': 'closeup_box',
            'frame': area,
            'card': 'V5',
            'activeWhen': {'puzzleDone': 'Z1'},
          },
        ],
        'puzzles': [
          {
            'id': 'Z1',
            'type': 'numberLock',
            'level': 'easy',
            'layout': {'wheels': 3},
            'opensWhen': always,
          },
        ],
        'farewell': {
          'room': 'office',
          'items': ['spoon'],
          'gesture': 'lift_lid',
        },
      });
      expect(problems(json), isEmpty);
    });
  });

  test('an item that opens a puzzle at a thing with another use', () {
    final json = houseFile({
      'rooms': [
        room('office', [
          hotspot('round_table', 'container', target: 'closeup_table'),
          hotspot(
            'waste_tin',
            'item',
            at: beside,
            gives: [
              {'kind': 'item', 'id': 'torn_paper'},
            ],
          ),
        ]),
      ],
      'closeUps': [
        {'id': 'closeup_table', 'picture': 'cu_table', 'parentRoom': 'office'},
      ],
      'items': [
        {
          'id': 'torn_paper',
          'picture': 'obj_torn_paper',
          'usedAt': ['round_table'],
          'opensPuzzle': 'Z1',
        },
      ],
      'cards': [card('C3', 'paper', 'thing')],
      'puzzles': [
        {
          'id': 'Z1',
          'type': 'tornThing',
          'level': 'easy',
          'layout': {'pieces': 6},
          'opensWhen': {'hasItem': 'torn_paper'},
          'gives': [
            {'kind': 'card', 'id': 'C3'},
          ],
        },
      ],
    });
    expect(problems(json), isEmpty);
    final c = read(json);
    // A tap on the table still opens its close-up.
    expect(c.rooms.single.hotspots.first.kind, HotspotKind.container);
    expect(c.rooms.single.hotspots.first.needsItem, isNull);
    expect(c.items.single.opensPuzzle, 'Z1');
    expect(c.toJson(), json);
    expect(
      problems(
        houseFile({...json, 'puzzles': <Object?>[], 'cards': <Object?>[]}),
      ),
      ['$file: items[0].opensPuzzle names "Z1", but there is no such puzzle'],
    );
  });

  test('items that only the Farewell uses stay for it', () {
    final json = houseFile({
      'rooms': [
        room('office', [
          hotspot(
            'corner',
            'item',
            gives: [
              {'kind': 'item', 'id': 'candle'},
            ],
          ),
        ]),
      ],
      'items': [
        // No hotspot uses it.
        {'id': 'candle', 'picture': 'obj_candle'},
      ],
      'farewell': {
        'room': 'office',
        'items': ['candle'],
        'gesture': 'light_candle',
      },
    });
    expect(problems(json), isEmpty);
    final c = read(json);
    expect(c.items.single.usedAt, isEmpty);
    expect(c.farewell!.items, ['candle']);
    expect(c.toJson(), json);
    // An empty list is left out, like every empty list.
    final none = read(
      houseFile({
        'farewell': {'room': 'office', 'gesture': 'bow'},
      }),
    );
    expect(none.farewell!.items, isEmpty);
    expect(none.farewell!.toJson().containsKey('items'), isFalse);
    expect(() => none.farewell!.items.add('x'), throwsUnsupportedError);
  });

  test('a voice that is clear in one room and weak in the next', () {
    final json = houseFile({
      'rooms': [room('office'), room('store'), room('dining')],
      'cards': [card('W1', 'radioLine', 'radio')],
      'voices': [
        {
          'id': 'R1',
          'ghost': 'g1',
          'rooms': ['store'],
          'weakRooms': ['office'],
          'pieces': [
            {'id': 1, 'dial': 22, 'leftEnd': 0, 'rightEnd': 1},
          ],
          'order': [1],
          'card': 'W1',
          'activeWhen': always,
        },
      ],
    });
    expect(problems(json), isEmpty);
    final voice = read(json).voices.single;
    expect(voice.rooms, ['store']);
    expect(voice.weakRooms, ['office']);
    expect(() => voice.weakRooms.add('x'), throwsUnsupportedError);
    expect(read(json).toJson(), json);
    ((json['voices'] as List<Object?>).single
        as Map<String, Object?>)['weakRooms'] = [
      'cellar',
    ];
    expect(problems(json), [
      '$file: voices[0].weakRooms[0] names "cellar", but there is no such '
          'room',
    ]);
  });

  group('a ghost and its false belief (02, section 6.5):', () {
    test('a file without the radio has no radio card for it', () {
      final json = houseFile({
        'mainTools': ['emf', 'uv'],
      });
      expect(problems(json), isEmpty);
      final ghost = read(json).ghosts.single;
      expect(ghost.falseBeliefCard, isNull);
      expect(ghost.toJson().containsKey('falseBeliefCard'), isFalse);
    });

    test('a null is read like a missing field', () {
      final json = houseFile({
        'ghosts': [ghost(falseBeliefCard: null, withKey: true)],
      });
      expect(read(json).ghosts.single.falseBeliefCard, isNull);
    });

    test('if it is given, it must still be a card that the ghost says', () {
      final json = houseFile({
        'ghosts': [ghost(falseBeliefCard: 'W1', withKey: true)],
        'cards': [card('W1', 'radioLine', 'radio')],
      });
      expect(problems(json), [
        '$file: ghosts[0].falseBeliefCard is "W1", but no voice and no '
            'answer of this ghost gives this card',
      ]);
    });
  });

  test('a source that goes silent in the middle of a case: a hidden '
      'circuit', () {
    final json = houseFile({
      'cards': [card('M1', 'strip', 'meter'), card('C1', 'paper', 'thing')],
      // No hotspot switches this circuit. Only the trigger does.
      'circuits': [
        {'id': 'bench_live', 'startsOn': true},
      ],
      'emf': [
        {
          'id': 'bench',
          'place': 'office',
          'x': 500,
          'y': 500,
          'reach': 300,
          'height': 3,
          'feeling': 'longing',
          'ghost': 'g1',
          'card': 'M1',
          'activeWhen': {
            'switchIs': ['bench_live', true],
          },
        },
      ],
      'triggers': [
        {
          'id': 'bench_stops',
          'when': {'hasCard': 'C1'},
          'effects': [
            {
              'setSwitch': ['bench_live', false],
            },
          ],
        },
      ],
    });
    expect(problems(json), isEmpty);
    final c = read(json);
    expect(c.emf.single.activeWhen, const SwitchIs('bench_live', true));
    expect(c.circuits.single.startsOn, isTrue);
    expect(c.toJson(), json);
  });

  test('a box that gives a thing without a close-up is of kind item', () {
    Map<String, Object?> box(String kind) => houseFile({
      'rooms': [
        room('office', [
          hotspot(
            'tin_box',
            kind,
            gives: [
              {'kind': 'item', 'id': 'fuse'},
            ],
          ),
        ]),
      ],
      'items': [
        {'id': 'fuse', 'picture': 'obj_fuse'},
      ],
    });
    expect(problems(box('item')), isEmpty);
    expect(problems(box('container')), [
      '$file: rooms[0].hotspots[0].target is missing: a hotspot of kind '
          'container must name a close-up',
    ]);
  });
}
