import 'dart:convert';
import 'dart:io';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

import 'model_check.dart';
import 'small_case.dart' show setAt, valueAt;

const worldFile = 'world.json';
const always = <String, Object?>{};
const area = {'x': 100, 'y': 100, 'w': 200, 'h': 200};

String worldText() => File('test/fixtures/$worldFile').readAsStringSync();

Map<String, Object?> worldJson() =>
    jsonDecode(worldText()) as Map<String, Object?>;

World readWorld(Object? json) => World.parse(jsonEncode(json), file: worldFile);

/// The problems of the small world after [change], as text.
List<String> worldProblems(void Function(Map<String, Object?> json) change) {
  final json = worldJson();
  change(json);
  return [
    for (final p in findWorldProblems(readWorld(json), file: worldFile))
      p.toString(),
  ];
}

List<String> texts(List<JsonDataException> problems) => [
  for (final p in problems) p.toString(),
];

Map<String, Object?> strip(String id, {bool known = false, String? room}) => {
  'id': id,
  'kind': 'strip',
  'proof': 'meter',
  'room': ?room,
  'group': known ? 0 : 1,
  if (known) 'startsKnown': true,
};

/// A case in the form of a parcel: one workbench, one pane.
Map<String, Object?> parcel(
  String id, [
  Map<String, Object?> parts = const {},
]) => {
  'format': 1,
  'id': id,
  'rev': 1,
  'kind': 'parcel',
  'chapter': 1,
  'year': 1930,
  'mood': 'evening',
  'minutes': 6,
  'opensWhen': always,
  'mainTools': ['emf'],
  'askingOpens': always,
  'startRoom': 'bench',
  'rooms': [
    {
      'id': 'bench',
      'picture': 'r_office_bench_a',
      'mapX': 0,
      'mapY': 0,
      'opensWhen': always,
    },
  ],
  'cards': [strip('M1', room: 'bench'), strip('M2', room: 'bench')],
  'panes': [
    {
      'id': 'P1',
      'opensWhen': always,
      'answers': [
        {'id': 'hers'},
        {'id': 'his'},
        {'id': 'nobody'},
      ],
      'right': 'hers',
    },
  ],
  'ending': {'kindTruthWhen': always},
  'closingBonus': 0,
  ...parts,
};

/// The step of the big board after a story case. The thing with seven
/// beats is measured once more, in the same room picture, and is silent
/// now. This silence is the new card of the step. No NOT is needed.
Map<String, Object?> boardStep() => {
  'id': 'b01',
  'storyCase': 's01',
  'puzzle': parcel('b01', {
    'opensWhen': {'fileFinished': 's01'},
    'startRoom': 'kitchen',
    'rooms': [
      {
        'id': 'kitchen',
        'picture': 'r_kl4_kitchen_a',
        'mapX': 0,
        'mapY': 0,
        'opensWhen': always,
      },
    ],
    'cards': [
      // What the player brings from the story case.
      strip('seven_beats', known: true),
      strip('ghost_beats', known: true),
      // What the step itself gives.
      strip('silent_now', room: 'kitchen'),
    ],
    'emf': [
      {
        'id': 'bench',
        'place': 'kitchen',
        'x': 700,
        'y': 600,
        'reach': 500,
        'height': 0,
        'card': 'silent_now',
        'activeWhen': always,
      },
    ],
    'findings': [
      {
        'id': 'held_until',
        'stamp': 'match',
        'pairs': [
          ['seven_beats', 'silent_now'],
        ],
      },
    ],
    'panes': [
      {
        'id': 'P1',
        'opensWhen': {'hasFinding': 'held_until'},
        'answers': [
          {'id': 'same_ghost'},
          {'id': 'old_wires'},
          {'id': 'somebody_else'},
        ],
        'right': 'somebody_else',
        'onlyKind': 'meter',
        'crossOuts': [
          {
            'answer': 'same_ghost',
            'needs': ['ghost_beats'],
          },
          {
            'answer': 'old_wires',
            'needs': ['silent_now'],
          },
        ],
        'validPairs': [
          ['ghost_beats', 'silent_now'],
        ],
      },
    ],
  }),
};

Map<String, Object?> letter() => {
  'id': 'l001',
  'strip': {
    'id': 'ink',
    'place': 'letter',
    'x': 500,
    'y': 400,
    'reach': 300,
    'height': 3,
    'feeling': 'guilt',
    'beats': 4,
    'activeWhen': always,
  },
  'answers': ['sorry', 'afraid', 'proud'],
  'right': 'sorry',
};

/// A trace and a wave as a letter holds them.
Map<String, Object?> trace() => {
  'id': 'U1',
  'place': 'letter',
  'frame': area,
  'card': 'l001',
  'activeWhen': always,
};

Map<String, Object?> wave() => {
  'id': 'R1',
  'isStation': true,
  'pieces': [
    {'id': 1, 'dial': 40, 'leftEnd': 0, 'rightEnd': 0},
    {'id': 2, 'dial': 44, 'leftEnd': 0, 'rightEnd': 0},
  ],
  'order': [1, 2],
  'activeWhen': always,
};

Map<String, Object?> cabinet() => {
  'id': 'z001',
  'chapter': 1,
  'puzzle': {
    'id': 'board',
    'type': 'numberLock',
    'twist': 'one_way',
    'level': 'hard',
    'layout': {'wheels': 3},
    'solutions': [
      [4, 9, 2],
    ],
    'opensWhen': always,
  },
};

void main() {
  group('the small world', () {
    test('JSON there and back', () {
      final world = World.parse(worldText(), file: worldFile);
      expect(world.toJson(), worldJson());
      final again = readWorld(world.toJson());
      expect(again, world);
      expect(again.hashCode, world.hashCode);
    });

    test('it has no problem', () {
      expect(worldProblems((_) {}), isEmpty);
    });

    test('the fields hold what the file says', () {
      final world = World.parse(worldText(), file: worldFile);
      expect(world.format, World.currentFormat);
      expect(world.chapters.map((c) => c.number), [1, 2]);
      final first = world.chapters.first;
      expect(first.storyCase, 's01');
      // The order on the desk.
      expect(first.houseFiles, ['h001', 'h002', 'h003']);
      expect(first.coldFiles, isEmpty);
      expect(first.oddFiles, ['o01']);
      expect(first.parcels, ['p001', 'p002']);
      expect(first.cabinet, ['z001', 'z002']);
      expect(first.addresses, ['kl1', 'kl2']);
      expect(first.gives, isEmpty);
      expect(world.chapters.last.gives, [Equipment.uv, Equipment.memoryGlass]);
      expect(world.chapters.last.coldFiles, ['c001']);
      final house = world.addresses[1];
      expect(house.id, 'kl2');
      expect(house.street, 'lane');
      expect(house.number, 2);
      expect(house.built, 1902);
      expect(house.electricSince, 1931);
      expect(house.rooms, ['r_kl2_parlour_a', 'r_kl2_kitchen_a']);
      expect(house.otherAges, {
        1900: ['r_kl2_parlour_b', 'r_kl2_kitchen_b'],
      });
      expect(house.houseFiles, ['h003']);
      expect(house.coldFile, isNull);
      expect(world.addresses.first.coldFile, 'c001');
    });

    test('nothing that was read can be changed', () {
      final world = World.parse(worldText(), file: worldFile);
      expect(() => world.chapters.clear(), throwsUnsupportedError);
      expect(() => world.addresses.clear(), throwsUnsupportedError);
      expect(
        () => world.chapters.first.houseFiles.add('x'),
        throwsUnsupportedError,
      );
      expect(
        () => world.chapters.last.gives.add(Equipment.emf),
        throwsUnsupportedError,
      );
      expect(
        () => world.addresses[1].otherAges.remove(1900),
        throwsUnsupportedError,
      );
      expect(
        () => world.addresses[1].otherAges[1900]!.add('x'),
        throwsUnsupportedError,
      );
      expect(() => world.addresses[1].rooms.add('x'), throwsUnsupportedError);
    });

    test('another format is refused', () {
      expect(
        errorOf(() => readWorld(worldJson()..['format'] = 2)),
        '$worldFile: format is 2, but this version reads only format 1',
      );
    });

    test('an empty world is only its format', () {
      final world = readWorld({'format': 1});
      expect(world.chapters, isEmpty);
      expect(world.toJson(), {'format': 1});
      expect(findWorldProblems(world, file: worldFile), isEmpty);
    });

    test(
      'equipment of a chapter: each tool once, in the order of the enum',
      () {
        final json = worldJson();
        setAt(json, 'chapters[1].gives', ['memoryGlass', 'uv']);
        expect(valueAt(readWorld(json).toJson(), 'chapters[1].gives'), [
          'uv',
          'memoryGlass',
        ]);
        setAt(json, 'chapters[1].gives', ['uv', 'uv']);
        expect(
          errorOf(() => readWorld(json)),
          '$worldFile: chapters[1].gives[1] is listed twice: "uv"',
        );
        setAt(json, 'chapters[1].gives', ['torch']);
        expect(
          errorOf(() => readWorld(json)),
          startsWith('$worldFile: chapters[1].gives[0] is "torch", but must '),
        );
      },
    );

    test('the key of another age is a year', () {
      final json = worldJson();
      setAt(json, 'addresses[1].otherAges', {
        'old': ['r_kl2_parlour_b'],
      });
      expect(
        errorOf(() => readWorld(json)),
        '$worldFile: addresses[1].otherAges.old is not an age. The key '
        'must be one of: 1900, 1930, 1960, 2005',
      );
      // A year that no room picture is drawn in.
      setAt(json, 'addresses[1].otherAges', {
        '1950': ['r_kl2_parlour_b'],
      });
      expect(
        errorOf(() => readWorld(json)),
        '$worldFile: addresses[1].otherAges.1950 is not an age. The key '
        'must be one of: 1900, 1930, 1960, 2005',
      );
      for (final age in roomAges) {
        setAt(json, 'addresses[1].otherAges', {
          '$age': ['r_kl2_parlour_b'],
        });
        expect(readWorld(json).addresses[1].otherAges.keys, [age]);
      }
    });

    test('an old address comes back in a later chapter, in another age', () {
      final world = World.parse(worldText(), file: worldFile);
      final back = world.chapters.last.otherAges.single;
      expect(back.address, 'kl2');
      expect(back.age, 1900);
      expect(world.chapters.first.otherAges, isEmpty);
      expect(
        () => world.chapters.last.otherAges.clear(),
        throwsUnsupportedError,
      );
    });

    test('rooms without an address, and the planned files of a house', () {
      final world = World.parse(worldText(), file: worldFile);
      expect(world.sharedRooms, ['r_town_records_a', 'r_story_light_room_a']);
      expect(() => world.sharedRooms.clear(), throwsUnsupportedError);
      // Two files are built, five are planned: the house is not complete.
      expect(world.addresses.first.houseFiles, hasLength(2));
      expect(world.addresses.first.plannedFiles, 5);
    });
  });

  group('problems of the world are reported with their place:', () {
    void check(
      String name,
      void Function(Map<String, Object?> json) change,
      List<String> expected,
    ) {
      test(name, () {
        expect(worldProblems(change), [
          for (final text in expected) '$worldFile: $text',
        ]);
      });
    }

    check('a chapter number twice', (j) => setAt(j, 'chapters[1].number', 1), [
      'chapters[1].number is 1, but this is already used at chapters[0].number',
    ]);
    check('a chapter below 1', (j) => setAt(j, 'chapters[0].number', 0), [
      'chapters[0].number is 0, but chapters start at 1',
    ]);
    check(
      'a story case with the id of a house file',
      (j) => setAt(j, 'chapters[0].storyCase', 'h009'),
      [
        'chapters[0].storyCase is "h009", but the id of a story looks like '
            's01',
      ],
    );
    check(
      'the same story case in two chapters',
      (j) => setAt(j, 'chapters[1].storyCase', 's01'),
      [
        'chapters[1].storyCase is "s01", but this is already used at '
            'chapters[0].storyCase',
      ],
    );
    check(
      'a parcel in the list of odd files',
      (j) => setAt(j, 'chapters[0].oddFiles[0]', 'p009'),
      [
        'chapters[0].oddFiles[0] is "p009", but the id of an odd file looks '
            'like o01',
      ],
    );
    check(
      'a test id is not released content',
      (j) => setAt(j, 'chapters[0].parcels[1]', 'small_case'),
      [
        'chapters[0].parcels[1] is "small_case", but the id of a parcel '
            'looks like p001',
      ],
    );
    check(
      'a cabinet puzzle in two chapters',
      (j) => setAt(j, 'chapters[1].cabinet[0]', 'z002'),
      [
        'chapters[1].cabinet[0] is "z002", but this is already used at '
            'chapters[0].cabinet[1]',
      ],
    );
    check(
      'a chapter names an address that does not exist',
      (j) => setAt(j, 'chapters[1].addresses[0]', 'sm9'),
      [
        'addresses[2].id is "sm1", but no chapter lists it',
        'chapters[1].addresses[0] names "sm9", but there is no such address',
      ],
    );
    check(
      'an address is new in one chapter only',
      (j) => setAt(j, 'chapters[1].addresses', ['sm1', 'kl2']),
      [
        'chapters[1].addresses[1] is "kl2", but this is already used at '
            'chapters[0].addresses[1]',
        'chapters[1].otherAges[0].address is "kl2", but this address is not '
            'from an earlier chapter',
      ],
    );
    check(
      'another age that the address does not have',
      (j) => setAt(j, 'chapters[1].otherAges[0].age', 1960),
      [
        'chapters[1].otherAges[0].age is 1960, but address "kl2" has no '
            'rooms of this age',
      ],
    );
    check(
      'another age of an address that does not exist, and one twice',
      (j) => setAt(j, 'chapters[1].otherAges', [
        {'address': 'zz9', 'age': 1900},
        {'address': 'kl2', 'age': 1900},
        {'address': 'kl2', 'age': 1900},
      ]),
      [
        'chapters[1].otherAges[0].address names "zz9", but there is no such '
            'address',
        'chapters[1].otherAges[2] is "kl2 in 1900", but this is already '
            'used at chapters[1].otherAges[1]',
      ],
    );
    check(
      'another age in the chapter in which the address is new',
      (j) {
        setAt(j, 'chapters[0].otherAges', [
          {'address': 'kl2', 'age': 1900},
        ]);
        setAt(j, 'chapters[1].otherAges', null);
      },
      [
        'chapters[0].otherAges[0].address is "kl2", but this address is not '
            'from an earlier chapter',
      ],
    );
    check(
      'a shared room in a wrong form, and one twice',
      (j) => setAt(j, 'sharedRooms', [
        'r_town_records_a',
        'r_kl2_parlour_a',
        'records',
        'r_town_records_a',
      ]),
      [
        for (final (i, id) in [(1, 'r_kl2_parlour_a'), (2, 'records')])
          'sharedRooms[$i] is "$id", but a room picture without an address '
              'looks like r_town_records_a',
        'sharedRooms[3] is "r_town_records_a", but this is already used at '
            'sharedRooms[0]',
      ],
    );
    check(
      'more house files than the house plans',
      (j) => setAt(j, 'addresses[0].plannedFiles', 1),
      ['addresses[0].plannedFiles is 1, but the address has 2 house files'],
    );
    check(
      'an address id twice, and in a wrong form',
      (j) {
        setAt(j, 'addresses[1].id', 'kl1');
        setAt(j, 'addresses[2].id', 'Market_1');
      },
      [
        'addresses[1].id is "kl1", but this is already used at addresses[0].id',
        // Its rooms are now those of another house.
        'addresses[1].rooms[0] is "r_kl2_parlour_a", but a room picture of '
            'this address looks like r_kl1_parlour_a',
        'addresses[1].rooms[1] is "r_kl2_kitchen_a", but a room picture of '
            'this address looks like r_kl1_parlour_a',
        'addresses[1].otherAges.1900[0] is "r_kl2_parlour_b", but a room '
            'picture of this address looks like r_kl1_parlour_a',
        'addresses[1].otherAges.1900[1] is "r_kl2_kitchen_b", but a room '
            'picture of this address looks like r_kl1_parlour_a',
        'addresses[2].id is "Market_1", but the id of an address looks like '
            'kl2',
        'addresses[2].rooms[0] is "r_sm1_shop_a", but a room picture of '
            'this address looks like r_Market_1_parlour_a',
        'chapters[0].addresses[1] names "kl2", but there is no such address',
        'chapters[1].addresses[0] names "sm1", but there is no such address',
        'chapters[1].otherAges[0].address names "kl2", but there is no such '
            'address',
      ],
    );
    check(
      'a room picture in a wrong form',
      (j) => setAt(j, 'addresses[0].rooms[1]', 'back_room'),
      [
        'addresses[0].rooms[1] is "back_room", but a room picture of this '
            'address looks like r_kl1_parlour_a',
      ],
    );
    check(
      'a house file that no chapter lists',
      (j) => setAt(j, 'addresses[2].houseFiles[0]', 'h099'),
      [
        'addresses[2].houseFiles[0] names "h099", but no chapter lists such '
            'a house file',
        'chapters[1].houseFiles[0] is "h004", but no address has this file',
      ],
    );
    check(
      'a house file at two addresses',
      (j) => setAt(j, 'addresses[2].houseFiles', ['h004', 'h001']),
      [
        'addresses[2].houseFiles[1] is "h001", but this is already used at '
            'addresses[0].houseFiles[0]',
      ],
    );
    check(
      'a cold file without its house',
      (j) => setAt(j, 'addresses[0].coldFile', null),
      ['chapters[1].coldFiles[0] is "c001", but no address has this file'],
    );
    check(
      'a cold file that is not one',
      (j) => setAt(j, 'addresses[1].coldFile', 'h001'),
      [
        'addresses[1].coldFile is "h001", but the id of a cold file looks '
            'like c001',
        'addresses[1].coldFile is "h001", but this is already used at '
            'addresses[0].houseFiles[0]',
      ],
    );
  });

  final chapter = (worldJson()['chapters'] as List<Object?>).last;
  final address = (worldJson()['addresses'] as List<Object?>)[1];
  checkModel(
    'Chapter',
    full: chapter as Map<String, Object?>,
    required: {'number', 'storyCase'},
    read: Chapter.read,
  );
  checkModel(
    'Address',
    full: {...address as Map<String, Object?>, 'coldFile': 'c002'},
    required: {
      'id',
      'street',
      'number',
      'built',
      'electricSince',
      'plannedFiles',
    },
    read: Address.read,
  );
  checkModel(
    'World',
    full: worldJson(),
    required: {'format'},
    read: World.read,
  );
  checkModel(
    'AgedAddress',
    full: {'address': 'kl2', 'age': 1900},
    required: {'address', 'age'},
    read: AgedAddress.read,
  );
  checkModel(
    'Letter',
    full: {...letter(), 'trace': trace(), 'wave': wave()},
    required: {'id', 'right'},
    read: Letter.read,
  );
  checkModel(
    'SecondHand',
    full: {'id': 'g01', 'chapter': 1, 'price': 600, 'mystery': parcel('g01')},
    required: {'id', 'chapter', 'price', 'mystery'},
    read: SecondHand.read,
  );
  checkModel(
    'BoardStep',
    full: boardStep(),
    required: {'id', 'storyCase', 'puzzle'},
    read: BoardStep.read,
  );
  checkModel(
    'CabinetPuzzle',
    full: cabinet(),
    required: {'id', 'chapter', 'puzzle'},
    read: CabinetPuzzle.read,
  );
  checkModel(
    'Decoration',
    full: {
      'id': 'paper_lampshade',
      'chapter': 1,
      'kind': 'small',
      'place': 'desk_corner',
      'colourSets': ['cream', 'mint', 'rose'],
      'price': 250,
      'isGift': true,
    },
    required: {'id', 'chapter', 'kind', 'place', 'price'},
    read: Decoration.read,
  );

  group('a parcel is one workbench and one pane:', () {
    List<String> problems(Map<String, Object?> parts) => texts(
      findLinkProblems(
        CaseFile.parse(jsonEncode(parcel('p001', parts)), file: 'p001.json'),
        file: 'p001.json',
      ),
    );
    final bench = (parcel('p001')['rooms'] as List<Object?>).single;
    final pane = (parcel('p001')['panes'] as List<Object?>).single;

    test('the parcel of these tests is good', () {
      expect(problems({}), isEmpty);
    });

    test('two rooms', () {
      expect(
        problems({
          'rooms': [
            bench,
            {...bench as Map<String, Object?>, 'id': 'shelf'},
          ],
        }),
        [
          'p001.json: rooms has 2 rooms, but a parcel has exactly one room: '
              'its workbench',
        ],
      );
    });

    test('no room', () {
      expect(problems({'rooms': <Object?>[], 'cards': <Object?>[]}), [
        'p001.json: rooms has 0 rooms, but a parcel has exactly one room: '
            'its workbench',
        'p001.json: startRoom names "bench", but there is no such room',
      ]);
    });

    test('no pane, two panes', () {
      expect(problems({'panes': <Object?>[]}), [
        'p001.json: panes has 0 panes, but a parcel has exactly one pane',
      ]);
      expect(
        problems({
          'panes': [
            pane,
            {...pane as Map<String, Object?>, 'id': 'P2'},
          ],
        }),
        ['p001.json: panes has 2 panes, but a parcel has exactly one pane'],
      );
    });

    test('an address, a Farewell', () {
      expect(
        problems({
          'address': 'kl2',
          'people': [
            {'id': 'ada', 'portrait': 'letter'},
          ],
          'farewell': {
            'room': 'bench',
            'livingPerson': 'ada',
            'gesture': 'close_box',
          },
        }),
        [
          'p001.json: address is given, but a parcel has no address',
          'p001.json: farewell is given, but a parcel has no Farewell',
        ],
      );
    });

    test('a file of another kind may have many rooms and panes', () {
      final c = CaseFile.parse(
        File('test/fixtures/small_case.json').readAsStringSync(),
        file: 'small_case.json',
      );
      expect(c.kind, CaseKind.story);
      expect(c.rooms.length, greaterThan(1));
      expect(findLinkProblems(c, file: 'small_case.json'), isEmpty);
    });

    test('one kind of proof is only for a step of the big board', () {
      final onlyMeter = {
        'panes': [
          {...pane as Map<String, Object?>, 'onlyKind': 'meter'},
        ],
      };
      expect(problems(onlyMeter), [
        'p001.json: panes[0].onlyKind is given, but only a step of the big '
            'board may use proofs of one kind',
      ]);
      expect(
        findLinkProblems(
          CaseFile.parse(
            jsonEncode(parcel('p001', onlyMeter)),
            file: 'p001.json',
          ),
          file: 'p001.json',
          boardStep: true,
        ),
        isEmpty,
      );
    });
  });

  group('a step of the big board', () {
    BoardStep read(Map<String, Object?> json) => BoardStep.read(node(json));
    List<String> problems(Map<String, Object?> json) =>
        texts(findBoardStepProblems(read(json), file: 'b01.json'));

    test('the example has no problem', () {
      expect(problems(boardStep()), isEmpty);
    });

    test('its pane takes two proofs of one kind', () {
      final step = read(boardStep());
      expect(step.storyCase, 's01');
      expect(step.puzzle.kind, CaseKind.parcel);
      expect(step.puzzle.opensWhen, const FileFinished('s01'));
      final pane = step.puzzle.panes.single;
      expect(pane.onlyKind, ProofKind.meter);
      final kinds = {for (final card in step.puzzle.cards) card.id: card.proof};
      for (final pair in pane.validPairs) {
        expect(kinds[pair.a], pane.onlyKind);
        expect(kinds[pair.b], pane.onlyKind);
      }
    });

    test('"silent after the goodbye" is a card of the step, without NOT', () {
      final puzzle = read(boardStep()).puzzle;
      // The same room, measured again. The source is silent from the start
      // of the step, so nothing ever turns from true to false.
      final source = puzzle.emf.single;
      expect(source.height, 0);
      expect(source.activeWhen, const Always());
      expect(source.card, 'silent_now');
      expect(stripTruth(puzzle, 'silent_now'), const StripTruth());
      // The cards from the story case are known when the step opens.
      expect(puzzle.cards.where((c) => c.startsKnown).map((c) => c.id), [
        'seven_beats',
        'ghost_beats',
      ]);
      // The card of the step is not a card of the story case file, so it
      // can never count there.
      expect(puzzle.id, 'b01');
    });

    test('the same file is refused as a plain parcel', () {
      final puzzle = read(boardStep()).puzzle;
      expect(texts(findLinkProblems(puzzle, file: 'b01.json')), [
        'b01.json: panes[0].onlyKind is given, but only a step of the big '
            'board may use proofs of one kind',
      ]);
    });

    test('ids of the right kind', () {
      expect(
        problems(
          boardStep()
            ..['id'] = 'p001'
            ..['storyCase'] = 'h001',
        ),
        [
          'b01.json: id is "p001", but the id of a board step looks like b01',
          'b01.json: storyCase is "h001", but the id of a story case looks '
              'like s01',
        ],
      );
    });

    test('its puzzle has the form of a parcel', () {
      final json = boardStep();
      (json['puzzle'] as Map<String, Object?>)
        ..['kind'] = 'house'
        ..['address'] = 'kl4';
      expect(problems(json), [
        'b01.json: puzzle.kind is "house", but a step of the big board has '
            'the form of a parcel',
      ]);
    });

    test('a problem inside the puzzle names the whole place', () {
      final json = boardStep();
      final puzzle = json['puzzle'] as Map<String, Object?>;
      puzzle['startRoom'] = 'cellar';
      setAt(puzzle, 'panes[0].crossOuts[1].needs', ['nothing']);
      expect(problems(json), [
        'b01.json: puzzle.startRoom names "cellar", but there is no such room',
        'b01.json: puzzle.panes[0].crossOuts[1].needs[0] names "nothing", '
            'but there is no such card or finding',
      ]);
    });

    test('an error of reading names the whole place', () {
      final json = boardStep();
      (json['puzzle'] as Map<String, Object?>).remove('rev');
      expect(errorOf(() => read(json)), 'f.json: puzzle.rev is missing');
    });
  });

  group('a second-hand object', () {
    SecondHand read(Map<String, Object?> json) => SecondHand.read(node(json));
    List<String> problems(Map<String, Object?> mystery, {String id = 'g01'}) =>
        texts(
          findSecondHandProblems(
            read({'id': id, 'chapter': 1, 'price': 600, 'mystery': mystery}),
            file: 'g01.json',
          ),
        );

    test('a parcel with one pane is good', () {
      expect(problems(parcel('g01')), isEmpty);
      expect(
        read({
          'id': 'g01',
          'chapter': 1,
          'price': 600,
          'mystery': parcel('g01'),
        }).price,
        600,
      );
    });

    test('its id is that of a second-hand object', () {
      expect(problems(parcel('g01'), id: 'b01'), [
        'g01.json: id is "b01", but the id of a second-hand object looks '
            'like g01',
      ]);
    });

    test('its mystery has the form of a parcel', () {
      expect(problems(parcel('g01', {'kind': 'odd'})), [
        'g01.json: mystery.kind is "odd", but a second-hand object has the '
            'form of a parcel',
      ]);
      expect(problems(parcel('g01', {'panes': <Object?>[]})), [
        'g01.json: mystery.panes has 0 panes, but a parcel has exactly one '
            'pane',
      ]);
    });

    test('two kinds of proof, as in every case but a board step', () {
      final pane = (parcel('g01')['panes'] as List<Object?>).single;
      expect(
        problems(
          parcel('g01', {
            'panes': [
              {...pane as Map<String, Object?>, 'onlyKind': 'meter'},
            ],
          }),
        ),
        [
          'g01.json: mystery.panes[0].onlyKind is given, but only a step of '
              'the big board may use proofs of one kind',
        ],
      );
    });
  });

  group('a letter', () {
    List<String> problems(Map<String, Object?> json) => texts(
      findLetterProblems(Letter.read(node(json)), file: 'letters.json'),
    );

    test('one reading, some answers, one of them right', () {
      expect(problems(letter()), isEmpty);
      final read = Letter.read(node(letter()));
      expect(read.strip!.feeling, Feeling.guilt);
      expect(read.trace, isNull);
      expect(read.wave, isNull);
      expect(read.answers, ['sorry', 'afraid', 'proud']);
      expect(read.right, 'sorry');
      expect(() => read.answers.add('x'), throwsUnsupportedError);
    });

    test('no reading, two readings', () {
      expect(problems(letter()..remove('strip')), [
        'letters.json: the top level has 0 readings, but a letter has '
            'exactly one: a strip, a trace or a wave',
      ]);
      expect(problems({...letter(), 'trace': trace()}), [
        'letters.json: the top level has 2 readings, but a letter has '
            'exactly one: a strip, a trace or a wave',
      ]);
    });

    Map<String, Object?> with_(String reading, Map<String, Object?> parts) {
      final base = switch (reading) {
        'strip' => letter()['strip'] as Map<String, Object?>,
        'trace' => trace(),
        _ => wave(),
      };
      return {
        ...letter()..remove('strip'),
        reading: {...base, ...parts},
      };
    }

    test('a trace or a wave alone is good', () {
      expect(problems(with_('trace', {})), isEmpty);
      expect(problems(with_('wave', {})), isEmpty);
      expect(problems(with_('wave', {'card': 'l001'})), isEmpty);
      expect(problems(with_('strip', {'card': 'l001'})), isEmpty);
    });

    test('the place of a reading is the sheet, its card is the letter', () {
      expect(problems(with_('strip', {'place': 'kitchen', 'card': 'M1'})), [
        'letters.json: strip.place is "kitchen", but the place of a reading '
            'in a letter is "letter"',
        'letters.json: strip.card is "M1", but in a letter it is the id of '
            'the letter, "l001"',
      ]);
      expect(problems(with_('trace', {'place': 'K1', 'card': 'V1'})), [
        'letters.json: trace.place is "K1", but the place of a reading in a '
            'letter is "letter"',
        'letters.json: trace.card is "V1", but in a letter it is the id of '
            'the letter, "l001"',
      ]);
      expect(problems(with_('wave', {'card': 'W1'})), [
        'letters.json: wave.card is "W1", but in a letter it is the id of '
            'the letter, "l001"',
      ]);
    });

    test('nothing in a letter waits for a condition', () {
      for (final reading in ['strip', 'trace', 'wave']) {
        expect(
          problems(
            with_(reading, {
              'activeWhen': {'hasCard': 'C1'},
            }),
          ),
          [
            'letters.json: $reading.activeWhen must be {}: nothing in a '
                'letter waits for a condition',
          ],
          reason: reading,
        );
      }
    });

    test('a letter has no ghost, circuit, person or room', () {
      expect(
        problems(
          with_('strip', {
            'ghost': 'clerk',
            'humCircuit': 'c1',
            'humHeight': 2,
            'humCard': 'M2',
          }),
        ),
        [
          'letters.json: strip.ghost is given, but a letter has no ghost',
          'letters.json: strip.humCircuit is given, but a letter has no '
              'circuit',
          'letters.json: strip.humCard is given, but a letter has no cards',
        ],
      );
      expect(
        problems(
          with_('trace', {
            'layers': [
              {
                'form': 'print',
                'person': 'rufus',
                'file': 'u1',
                'stuff': 'hand',
              },
            ],
          }),
        ),
        [
          'letters.json: trace.layers[0].person is given, but a letter has '
              'no people',
        ],
      );
      expect(
        problems(
          with_('wave', {
            'ghost': 'clerk',
            'isStation': false,
            'rooms': ['hall'],
            'weakRooms': ['attic'],
          }),
        ),
        [
          'letters.json: wave.ghost is given, but a letter has no ghost',
          'letters.json: wave.rooms is given, but a letter has no rooms',
          'letters.json: wave.weakRooms is given, but a letter has no rooms',
        ],
      );
    });

    test('the reading itself is checked as in a case', () {
      // A feeling needs beats. A letter has no ghost to give them.
      expect(problems(with_('strip', {'beats': null})), [
        'letters.json: strip.feeling is given, but both ghost and beats are '
            'missing',
      ]);
      expect(problems(with_('strip', {'height': 0})), [
        'letters.json: strip.feeling is given, but the height is 0: a '
            'silent thing has no feeling',
      ]);
      expect(problems(with_('strip', {'humHeight': 2})), [
        'letters.json: strip.humHeight is given, but humCircuit is missing',
      ]);
      expect(
        problems(
          with_('wave', {
            'order': [2, 2, 3],
          }),
        ),
        [
          'letters.json: wave.order[1] is 2, but this piece is already at '
              'wave.order[0]',
          'letters.json: wave.order[2] names 3, but there is no such piece',
          'letters.json: wave.order does not hold piece 1',
        ],
      );
    });

    test('the right answer is one of the answers, each listed once', () {
      expect(problems(letter()..['right'] = 'angry'), [
        'letters.json: right names "angry", but there is no such answer in '
            'this letter',
      ]);
      expect(problems(letter()..['answers'] = ['sorry', 'proud', 'sorry']), [
        'letters.json: answers[2] is "sorry", but this answer is already in '
            'the list',
      ]);
    });

    test('its id is that of a letter', () {
      expect(problems(letter()..['id'] = 'letter_1'), [
        'letters.json: id is "letter_1", but the id of a letter looks like '
            'l001',
      ]);
    });
  });

  group('a cabinet puzzle', () {
    List<String> problems(Map<String, Object?> json) => texts(
      findCabinetProblems(CabinetPuzzle.read(node(json)), file: 'ch01.json'),
    );

    test('a board that stands alone is good', () {
      expect(problems(cabinet()), isEmpty);
      final board = CabinetPuzzle.read(node(cabinet()));
      expect(board.chapter, 1);
      expect(board.puzzle.level, PuzzleLevel.hard);
      expect(board.puzzle.twist, 'one_way');
    });

    test('it names nothing of a case', () {
      final json = cabinet();
      (json['puzzle'] as Map<String, Object?>)
        ..['clueCards'] = ['C2']
        ..['clueHotspots'] = ['coat']
        ..['gives'] = [
          {'kind': 'card', 'id': 'C3'},
        ];
      expect(problems(json), [
        for (final key in ['clueCards', 'clueHotspots', 'gives'])
          'ch01.json: puzzle.$key is given, but a cabinet puzzle stands '
              'alone: it has no case',
      ]);
    });

    test('it is always open', () {
      final json = cabinet();
      (json['puzzle'] as Map<String, Object?>)['opensWhen'] = {
        'chapterOpen': 2,
      };
      expect(problems(json), [
        'ch01.json: puzzle.opensWhen must be {}: a cabinet puzzle of an '
            'open chapter is always free',
      ]);
    });

    test('its id is that of a cabinet puzzle', () {
      expect(problems(cabinet()..['id'] = 'p001'), [
        'ch01.json: id is "p001", but the id of a cabinet puzzle looks like '
            'z001',
      ]);
    });
  });

  group('things with a price', () {
    Map<String, Object?> lamp([Map<String, Object?> parts = const {}]) => {
      'id': 'green_lamp',
      'chapter': 2,
      'kind': 'lamp',
      'place': 'desk_left',
      'price': 800,
      ...parts,
    };

    test('a decoration has one of the classes of the catalogue', () {
      for (final kind in DecorationKind.values) {
        expect(Decoration.read(node(lamp({'kind': kind.name}))).kind, kind);
      }
      expect(
        errorOf(() => Decoration.read(node(lamp({'kind': 'statue'})))),
        'f.json: kind is "statue", but must be one of: small, lamp, rug, '
        'wallpaper',
      );
    });

    test('a price is not negative', () {
      expect(Decoration.read(node(lamp({'price': 0}))).price, 0);
      expect(
        errorOf(() => Decoration.read(node(lamp({'price': -1})))),
        'f.json: price is -1, but a price must not be negative',
      );
      expect(
        errorOf(
          () => SecondHand.read(
            node({
              'id': 'g01',
              'chapter': 1,
              'price': -600,
              'mystery': parcel('g01'),
            }),
          ),
        ),
        'f.json: price is -600, but a price must not be negative',
      );
    });

    test('the ids of the catalogue are used once', () {
      List<String> problems(List<Map<String, Object?>> list) => texts(
        findDecorationProblems([
          for (final json in list) Decoration.read(node(json)),
        ], file: 'catalogue.json'),
      );
      expect(
        problems([
          lamp(),
          lamp({'id': 'red_rug', 'kind': 'rug'}),
        ]),
        isEmpty,
      );
      expect(
        problems([
          lamp(),
          lamp({'id': 'red_rug'}),
          lamp(),
        ]),
        [
          'catalogue.json: [2].id is "green_lamp", but this id is already '
              'used at [0].id',
        ],
      );
    });
  });
}
