import 'dart:convert';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

import 'small_case.dart';

/// The link problems of the small case after [change], as text.
List<String> problemsAfter(void Function(Map<String, Object?> json) change) {
  final json = smallCaseJson();
  change(json);
  final caseFile = CaseFile.parse(jsonEncode(json), file: smallCaseFile);
  return [
    for (final p in findLinkProblems(caseFile, file: smallCaseFile))
      p.toString(),
  ];
}

/// Appends a copy of the entry at [path], and lets [change] change the copy.
void addCopy(
  Map<String, Object?> json,
  String path, [
  void Function(Map<String, Object?> copy)? change,
]) {
  final copy =
      jsonDecode(jsonEncode(valueAt(json, path))) as Map<String, Object?>;
  change?.call(copy);
  final list = path.substring(0, path.lastIndexOf('['));
  (valueAt(json, list) as List<Object?>).add(copy);
}

/// Each place that names an id, and what the id must be.
const links = <String, String>{
  'startRoom': 'room',
  'ghosts[0].personId': 'person',
  'people[0].facts[0].shownByCard': 'card',
  'rooms[0].right': 'room',
  'rooms[1].left': 'room',
  'rooms[0].hotspots[0].target': 'close-up',
  'rooms[0].hotspots[1].target': 'circuit',
  'rooms[0].hotspots[4].target': 'room',
  'rooms[1].hotspots[0].target': 'puzzle',
  'closeUps[0].hotspots[0].target': 'puzzle',
  'rooms[1].hotspots[0].needsItem': 'item',
  'closeUps[0].hotspots[0].needsItem': 'item',
  'rooms[0].hotspots[2].gives[0].id': 'card',
  'rooms[0].hotspots[3].gives[0].id': 'item',
  'closeUps[0].parentRoom': 'room',
  'items[0].usedAt[0]': 'hotspot',
  'items[1].combinesWith': 'item',
  'items[1].makes': 'item',
  'items[1].examineGives[0].id': 'card',
  'cards[1].room': 'room',
  'cards[5].replaces': 'card',
  'cards[2].nameChange': 'finding',
  'emf[0].place': 'room or close-up',
  'emf[0].ghost': 'ghost',
  'emf[0].humCircuit': 'circuit',
  'emf[0].card': 'card',
  'emf[0].humCard': 'card',
  'uv[0].place': 'room or close-up',
  'uv[0].layers[1].person': 'person',
  'uv[0].card': 'card',
  'voices[0].ghost': 'ghost',
  'voices[0].rooms[0]': 'room',
  'voices[0].card': 'card',
  'answers[0].ghost': 'ghost',
  'answers[0].about': 'card or finding',
  'answers[1].about': 'card or finding',
  'answers[0].card': 'card',
  'glass[0].place': 'room or close-up',
  'glass[0].card': 'card',
  'puzzles[0].clueCards[0]': 'card',
  'puzzles[0].gives[0].id': 'card',
  'puzzles[0].gives[1].id': 'item',
  'findings[0].pairs[0][0]': 'card or finding',
  'findings[1].pairs[1][1]': 'card or finding',
  'pairNotes[1].pair[0]': 'card or finding',
  'panes[0].answers[1].personId': 'person',
  'panes[0].right': 'answer in this pane',
  'panes[0].crossOuts[1].answer': 'answer in this pane',
  'panes[0].crossOuts[2].needs[1]': 'card or finding',
  'panes[1].crossOuts[0].needs[0]': 'card or finding',
  'panes[0].validPairs[0][1]': 'card or finding',
  'panes[0].natural[0].pair[0]': 'card or finding',
  'panes[0].natural[0].forAnswer': 'answer in this pane',
  'goals[0].aboutId': 'room',
  'goals[1].aboutId': 'puzzle',
  'goals[2].aboutId': 'finding',
  'goals[3].aboutId': 'pane',
  'goals[4].aboutId': 'belief',
  'goals[1].placeRoom': 'room',
  'triggers[0].effects[1].setSwitch[0]': 'circuit',
  'triggers[0].effects[2].ghostSign[0]': 'room',
  'triggers[0].effects[3].giveCard': 'card',
  'triggers[0].effects[4].giveItem': 'item',
  'triggers[0].effects[9].limitTaps[1]': 'hotspot',
  'farewell.room': 'room',
  'farewell.setup[0].right': 'option in this step',
  'farewell.beliefs[0].rightCards[1]': 'card or finding',
  'farewell.beliefs[1].rightCards[0]': 'card or finding',
  'ending.sevenBeatSource': 'EMF source',
  'retired[0].becomes': 'card, item or finding',
  // Conditions, one of each kind that names an id of the case.
  'askingOpens.paneLit': 'pane',
  'rooms[1].opensWhen.hasCard': 'card',
  'rooms[0].statesOn[0].when.switchIs[0]': 'circuit',
  'rooms[0].hotspots[4].needs.hasCard': 'card',
  'rooms[1].hotspots[1].activeWhen.puzzleDone': 'puzzle',
  'closeUps[0].hotspots[0].needs.hasItem': 'item',
  'voices[0].activeWhen.roomVisited': 'room',
  'answers[1].activeWhen.hasFinding': 'finding',
  'puzzles[1].opensWhen.hasItem': 'item',
  'panes[0].opensWhen.any[1].hasCard': 'card',
  'panes[1].opensWhen.all[0].paneLit': 'pane',
  'goals[1].doneWhen.puzzleDone': 'puzzle',
  'goals[2].activeWhen.hasCard': 'card',
  'triggers[0].when.roomVisited': 'room',
  'triggers[1].when.all[0].triggerFired': 'trigger',
  'ending.kindTruthWhen.hasFinding': 'finding',
};

void main() {
  test('the small case has no problem', () {
    expect(problemsAfter((_) {}), isEmpty);
  });

  group('an id that points to nothing is reported with its place:', () {
    for (final MapEntry(key: place, value: what) in links.entries) {
      test(place, () {
        expect(
          valueAt(smallCaseJson(), place),
          isA<String>(),
          reason: 'the small case must have an id here',
        );
        expect(problemsAfter((j) => setAt(j, place, 'nothing')), [
          'small_case.json: $place names "nothing", but there is no such $what',
        ]);
      });
    }

    test('a condition in an object of a room, and in the case itself', () {
      expect(
        problemsAfter((j) {
          setAt(j, 'rooms[0].objects[0].when', {'hasCard': 'C77'});
          setAt(j, 'opensWhen', {
            'all': [
              {'chapterOpen': 1},
              {
                'any': [
                  {'fileFinished': 'h001'},
                  {'hasFinding': 'F9'},
                ],
              },
            ],
          });
        }),
        [
          'small_case.json: opensWhen.all[1].any[1].hasFinding names "F9", '
              'but there is no such finding',
          'small_case.json: rooms[0].objects[0].when.hasCard names "C77", '
              'but there is no such card',
        ],
      );
    });

    test('the piece of a voice', () {
      expect(problemsAfter((j) => setAt(j, 'voices[0].order[1]', 5)), [
        'small_case.json: voices[0].order[1] names 5, '
            'but there is no such piece',
      ]);
    });
  });

  test('the kind of a link matters', () {
    // An item where a card must stand, and the other way round.
    expect(problemsAfter((j) => setAt(j, 'emf[0].card', 'small_key')), [
      'small_case.json: emf[0].card names "small_key", '
          'but there is no such card',
    ]);
    expect(
      problemsAfter(
        (j) => setAt(j, 'rooms[0].hotspots[3].gives[0].kind', 'card'),
      ),
      [
        'small_case.json: rooms[0].hotspots[3].gives[0].id names "small_key", '
            'but there is no such card',
      ],
    );
    // A door must lead to a room, not to a close-up.
    expect(
      problemsAfter(
        (j) => setAt(j, 'rooms[0].hotspots[4].target', 'closeup_clock'),
      ),
      [
        'small_case.json: rooms[0].hotspots[4].target names "closeup_clock", '
            'but there is no such room',
      ],
    );
    // A finding is good in a pair, but a condition asks for the right kind.
    expect(problemsAfter((j) => setAt(j, 'askingOpens', {'hasCard': 'F1'})), [
      'small_case.json: askingOpens.hasCard names "F1", '
          'but there is no such card',
    ]);
    // The right answer of pane 2 is not an answer of pane 1.
    expect(problemsAfter((j) => setAt(j, 'panes[0].right', 'stopped_it')), [
      'small_case.json: panes[0].right names "stopped_it", '
          'but there is no such answer in this pane',
    ]);
  });

  test('a hotspot that must lead somewhere needs a target', () {
    expect(
      problemsAfter((j) => setAt(j, 'rooms[0].hotspots[0].target', null)),
      [
        'small_case.json: rooms[0].hotspots[0].target is missing: '
            'a hotspot of kind container must name a close-up',
      ],
    );
    // A story thing, an item and a screen name nothing inside the case.
    expect(
      problemsAfter((j) => setAt(j, 'rooms[1].hotspots[2].target', 'shop')),
      isEmpty,
    );
  });

  test('all problems of a case are reported, not only the first', () {
    final problems = problemsAfter((j) {
      setAt(j, 'startRoom', 'cellar');
      setAt(j, 'cards[1].room', 'attic');
      setAt(j, 'farewell.room', 'roof');
    });
    expect(problems, [
      'small_case.json: startRoom names "cellar", but there is no such room',
      'small_case.json: cards[1].room names "attic", but there is no such room',
      'small_case.json: farewell.room names "roof", but there is no such room',
    ]);
  });

  test('a removed thing is reported at every place that names it', () {
    final problems = problemsAfter(
      (j) => (j['circuits'] as List<Object?>).removeAt(0),
    );
    expect(problems, [
      'small_case.json: rooms[0].statesOn[0].when.switchIs[0] names '
          '"hall_light", but there is no such circuit',
      'small_case.json: rooms[0].hotspots[1].target names "hall_light", '
          'but there is no such circuit',
      'small_case.json: emf[0].humCircuit names "hall_light", '
          'but there is no such circuit',
      'small_case.json: triggers[0].effects[1].setSwitch[0] names '
          '"hall_light", but there is no such circuit',
    ]);
  });

  group('an id that is used twice is reported:', () {
    /// A list of the case, and the place of the id inside one entry.
    const lists = [
      'people',
      'ghosts',
      'rooms',
      'closeUps',
      'items',
      'cards',
      'circuits',
      'emf',
      'uv',
      'voices',
      'glass',
      'puzzles',
      'findings',
      'panes',
      'goals',
      'triggers',
      'retired',
      'people[0].facts',
      'rooms[0].hotspots',
      'voices[0].pieces',
      'panes[1].answers',
      'farewell.setup',
      'farewell.beliefs',
      'farewell.choices',
    ];
    for (final list in lists) {
      test(list, () {
        final json = smallCaseJson();
        final length = (valueAt(json, list) as List<Object?>).length;
        final id = valueAt(json, '$list[0].id');
        final shown = id is String ? '"$id"' : '$id';
        final problems = problemsAfter((j) => addCopy(j, '$list[0]'));
        expect(
          problems,
          contains(
            'small_case.json: $list[$length].id is $shown, '
            'but this id is already used at $list[0].id',
          ),
        );
        // A copy of a room or close-up also has copies of its hotspots.
        final others = problems.where(
          (p) => list.endsWith('hotspots') || !p.contains('.hotspots['),
        );
        expect(others, hasLength(1));
      });
    }

    test('hotspots share their ids over all rooms and close-ups', () {
      expect(
        problemsAfter((j) => setAt(j, 'closeUps[0].hotspots[0].id', 'coat')),
        [
          'small_case.json: closeUps[0].hotspots[0].id is "coat", '
              'but this id is already used at rooms[0].hotspots[2].id',
          'small_case.json: items[3].usedAt[0] names "clock_works", '
              'but there is no such hotspot',
        ],
      );
    });

    test('a room and a close-up share their ids', () {
      final problems = problemsAfter((j) {
        setAt(j, 'closeUps[0].id', 'study');
        setAt(j, 'rooms[0].hotspots[0].target', 'study');
        setAt(j, 'uv[0].place', 'study');
      });
      expect(problems, [
        'small_case.json: closeUps[0].id is "study", '
            'but this id is already used at rooms[1].id',
      ]);
    });

    test('a card and a finding share their ids', () {
      final problems = problemsAfter((j) {
        setAt(j, 'findings[2].id', 'C4');
        setAt(j, 'ending.kindTruthWhen', <String, Object?>{});
      });
      expect(problems, [
        'small_case.json: findings[2].id is "C4", '
            'but this id is already used at cards[3].id',
      ]);
    });

    test('answers of two panes may have the same id', () {
      expect(
        problemsAfter((j) {
          setAt(j, 'panes[1].answers[0].id', 'ada');
          setAt(j, 'panes[1].crossOuts[0].answer', 'ada');
        }),
        isEmpty,
      );
    });

    test('an id that was retired is never used again', () {
      expect(problemsAfter((j) => setAt(j, 'retired[1].id', 'crank')), [
        'small_case.json: retired[1].id is "crank", '
            'but this id is still used at items[1].id',
      ]);
      expect(problemsAfter((j) => setAt(j, 'retired[0].id', 'F2')), [
        'small_case.json: retired[0].id is "F2", '
            'but this id is still used at findings[1].id',
      ]);
    });
  });

  group('a Farewell is with a ghost or with one living person:', () {
    /// A case without a ghost: one room, one person, a Farewell.
    List<String> problemsOf({String? livingPerson, bool ghost = false}) {
      final caseFile = CaseFile(
        id: 'o01',
        rev: 1,
        kind: CaseKind.odd,
        chapter: 1,
        year: 1930,
        mood: Mood.evening,
        minutes: 15,
        oddRules: const {OddRule.noGhost},
        startRoom: 'hall',
        people: const [Person(id: 'bram', portrait: PortraitKind.photo)],
        ghosts: [
          if (ghost)
            const GhostInfo(id: 'g1', personId: 'bram', beats: 2, look: 'g'),
        ],
        rooms: const [Room(id: 'hall', picture: 'p', mapX: 0, mapY: 0)],
        farewell: Farewell(
          room: 'hall',
          livingPerson: livingPerson,
          gesture: 'open_door',
        ),
        ending: const Ending(),
        closingBonus: 0,
      );
      // Through JSON, as a real file comes.
      final read = CaseFile.parse(
        jsonEncode(caseFile.toJson()),
        file: 'o01.json',
      );
      expect(read, caseFile);
      return [
        for (final p in findLinkProblems(read, file: 'o01.json')) p.toString(),
      ];
    }

    test('no ghost and a living person is good', () {
      expect(problemsOf(livingPerson: 'bram'), isEmpty);
    });

    test('a ghost and no living person is good', () {
      expect(problemsOf(ghost: true), isEmpty);
      expect(problemsAfter((_) {}), isEmpty);
    });

    test('no ghost and no living person is reported', () {
      expect(problemsOf(), [
        'o01.json: farewell.livingPerson is missing: the case has no ghost, '
            'so the Farewell must name a living person',
      ]);
    });

    test('a ghost and a living person is reported', () {
      expect(problemsOf(livingPerson: 'bram', ghost: true), [
        'o01.json: farewell.livingPerson is "bram", but the case has a ghost. '
            'A Farewell is with a ghost or with one living person, '
            'not with both',
      ]);
      expect(problemsAfter((j) => setAt(j, 'farewell.livingPerson', 'cole')), [
        'small_case.json: farewell.livingPerson is "cole", but the case '
            'has a ghost. A Farewell is with a ghost or with one living '
            'person, not with both',
      ]);
    });

    test('the living person must be a person of the case', () {
      expect(problemsOf(livingPerson: 'dora'), [
        'o01.json: farewell.livingPerson names "dora", '
            'but there is no such person',
      ]);
    });

    test('a case without a Farewell needs neither', () {
      final problems = problemsAfter((j) {
        j.remove('farewell');
        j.remove('ghosts');
        setAt(j, 'goals[4].aboutId', null);
      });
      expect(problems.where((p) => p.contains('farewell')), isEmpty);
    });
  });

  test('a problem has file, place and text, like an error of reading', () {
    final caseFile = CaseFile.parse(
      jsonEncode(smallCaseJson()..['startRoom'] = 'cellar'),
      file: 'h017.json',
    );
    final problem = findLinkProblems(caseFile, file: 'h017.json').single;
    expect(problem.file, 'h017.json');
    expect(problem.place, 'startRoom');
    expect(problem.problem, 'names "cellar", but there is no such room');
  });
}
