import 'dart:convert';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

import 'model_check.dart' show node;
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
  'people[0].facts[0].shownBy': 'card or finding',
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
  'items[4].usedAt[0]': 'hotspot',
  'items[4].opensPuzzle': 'puzzle',
  'rooms[0].hotspots[2].gives[1].id': 'item',
  'voices[0].weakRooms[0]': 'room',
  'farewell.items[0]': 'item',
  'items[1].combinesWith': 'item',
  'items[1].makes': 'item',
  'items[1].examineGives[0].id': 'card',
  'cards[1].room': 'room',
  'cards[5].replaces': 'card',
  'cards[2].nameChange': 'card or finding',
  'cards[4].nameChange': 'card or finding',
  'ghosts[0].falseBeliefCard': 'card',
  'emf[1].card': 'card',
  'voices[1].rooms[1]': 'room',
  'puzzles[0].clueHotspots[0]': 'hotspot',
  'panes[0].firstProof': 'card or finding',
  'goals[5].aboutId': 'hotspot',
  'goals[6].aboutId': 'card',
  'farewell.ghost': 'ghost',
  'farewell.beliefs[1].ghost': 'ghost',
  'rooms[1].hotspots[3].needs.hotspotTapped': 'hotspot',
  'goals[5].doneWhen.hotspotTapped': 'hotspot',
  'goals[6].doneWhen.cardStamped': 'card',
  'emf[2].activeWhen.cardStamped': 'card',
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
  'answers[2].about': 'card or finding',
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
  'closeUps[0].statesOn[0].patch': 'state patch in this close-up',
  'closeUps[0].statesOn[0].when.puzzleDone': 'puzzle',
  'emf[3].card': 'card',
  'voices[0].activeWhen.roomVisited': 'room',
  'answers[2].activeWhen.hasFinding': 'finding',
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
        expect(
          problemsAfter((j) => setAt(j, place, 'nothing')),
          contains(
            'small_case.json: $place names "nothing", '
            'but there is no such $what',
          ),
        );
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
        'small_case.json: voices[0].order does not hold piece 1',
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
        // A copy of a hotspot lies on the area of the first.
        // A copy of an EMF source, and only that, gives the hum strip of
        // the first as its clean strip is given.
        final others = problems.where(
          (p) =>
              (list.endsWith('hotspots') || !p.contains('.hotspots[')) &&
              !p.contains('.area overlaps the area of ') &&
              !(list == 'emf' && p.contains('gives this card already')),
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
          'small_case.json: closeUps[0].hotspots[0].needsItem is "winder", '
              'but this item does not name "coat" in usedAt',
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
        setAt(j, 'emf[2].place', 'study');
        setAt(j, 'emf[3].place', 'study');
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
        'small_case.json: findings[2].pairs[0] holds "C4", the finding itself',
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
            const GhostInfo(
              id: 'g1',
              personId: 'bram',
              beats: 2,
              look: 'g',
              falseBeliefCard: 'W1',
            ),
        ],
        rooms: const [Room(id: 'hall', picture: 'p', mapX: 0, mapY: 0)],
        cards: const [
          EvidenceCard(
            id: 'W1',
            kind: CardKind.radioLine,
            proof: ProofKind.radio,
            group: 1,
          ),
        ],
        voices: [
          if (ghost) const RadioMessage(id: 'R1', ghost: 'g1', card: 'W1'),
        ],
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
        'small_case.json: farewell.ghost is given, but this Farewell is '
            'with a living person',
        'small_case.json: farewell.beliefs[1].ghost is given, but this '
            'Farewell is with a living person',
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
        // The two goals about the Farewell go with it.
        (j['goals'] as List<Object?>)
          ..removeAt(7)
          ..removeAt(4);
      });
      expect(problems.where((p) => p.contains('farewell')), isEmpty);
    });
  });

  group('every id of the small case, one at a time, becomes "nothing":', () {
    /// Places that point out of the case, with every index written as [].
    const outside = {
      'id',
      'address',
      'ghosts[].look',
      'rooms[].picture',
      'rooms[].swapsOn[]',
      'rooms[].statesOn[].patch',
      'closeUps[].states[].group',
      'closeUps[].states[].file',
      'rooms[].objects[].object',
      'rooms[].objects[].slot',
      'closeUps[].picture',
      'items[].picture',
      'cards[].picture',
      'cards[].when.day',
      'cards[].when[].day',
      'uv[].layers[].file',
      'voices[].behind[].sound',
      'glass[].picture',
      'puzzles[].twist',
      'pairNotes[].line',
      'triggers[].effects[].showDialogue',
      'triggers[].effects[].say',
      'triggers[].effects[].showStoryPicture',
      'triggers[].effects[].openHandbook',
      'triggers[].effects[].openScreen',
      'farewell.gesture',
      'ending.keepsake',
      'ending.housePage',
      'ending.registerLine',
      // Ids of things that nothing in a case can name.
      'people[].facts[].id',
      'uv[].id',
      'voices[].id',
      'glass[].id',
      'goals[].id',
      'handbookPages[].id',
      'farewell.setup[].id',
      'farewell.choices[].id',
      'retired[].id',
    };

    /// Single places of the small case that may change without a problem.
    const alsoQuiet = {
      // The target of a screen hotspot is an office screen.
      'rooms[1].hotspots[2].target',
      // The sign of a ghost sign is in the library of signs.
      'triggers[0].effects[2].ghostSign[1]',
      // An option that is not the right one.
      'farewell.setup[0].options[0]',
      'farewell.setup[1].options[0]',
      'farewell.setup[1].options[2]',
      'farewell.setup[2].options[1]',
      // Ids that nothing in the small case names.
      'people[3].id',
      'rooms[0].hotspots[3].id',
      'rooms[0].hotspots[4].id',
      'rooms[1].hotspots[1].id',
      'rooms[1].hotspots[3].id',
      'circuits[1].id',
      'emf[0].id',
      'emf[2].id',
      'emf[3].id',
      'triggers[1].id',
      'farewell.beliefs[1].id',
    };

    String withoutIndex(String path) =>
        path.replaceAll(RegExp(r'\[\d+\]'), '[]');

    void walk(Object? value, String path, List<String> out) {
      if (value is Map<String, Object?>) {
        value.forEach(
          (key, child) => walk(child, path.isEmpty ? key : '$path.$key', out),
        );
      } else if (value is List<Object?>) {
        for (var i = 0; i < value.length; i++) {
          walk(value[i], '$path[$i]', out);
        }
      } else if (value is String) {
        out.add(path);
      }
    }

    test('a problem or an error of reading, but for what points out', () {
      final paths = <String>[];
      walk(smallCaseJson(), '', paths);
      expect(paths.length, greaterThan(350));
      final quiet = <String>{};
      var linkProblems = 0;
      var readErrors = 0;
      for (final path in paths) {
        // The inside of a puzzle belongs to the class of its type.
        if (path.contains('.layout.') || path.contains('.solutions[')) continue;
        final json = smallCaseJson();
        setAt(json, path, 'nothing');
        try {
          final caseFile = CaseFile.parse(
            jsonEncode(json),
            file: smallCaseFile,
          );
          if (findLinkProblems(caseFile, file: smallCaseFile).isEmpty) {
            quiet.add(path);
          } else {
            linkProblems++;
          }
        } on JsonDataException {
          // A name of an enum, such as a kind.
          readErrors++;
        }
      }
      final unexpected = quiet.where(
        (path) =>
            !alsoQuiet.contains(path) && !outside.contains(withoutIndex(path)),
      );
      expect(unexpected, isEmpty, reason: 'no problem was reported here');
      // The lists above are true: each of those places is really quiet.
      expect(quiet, containsAll(alsoQuiet));
      expect({for (final p in quiet) withoutIndex(p)}, containsAll(outside));
      expect(linkProblems, greaterThan(200));
      expect(readErrors, greaterThan(50));
    });
  });

  group('fields that belong together:', () {
    void check(
      String name,
      void Function(Map<String, Object?> json) change,
      List<String> expected,
    ) {
      test(name, () {
        expect(problemsAfter(change), [
          for (final text in expected) 'small_case.json: $text',
        ]);
      });
    }

    check(
      'a card that changes its own name',
      (j) => setAt(j, 'cards[4].nameChange', 'M1'),
      ['cards[4].nameChange is "M1", the card itself'],
    );
    check(
      'a card that replaces itself',
      (j) => setAt(j, 'cards[5].replaces', 'M2'),
      ['cards[5].replaces is "M2", the card itself'],
    );
    check(
      'a lock that nothing opens',
      (j) => setAt(j, 'rooms[1].hotspots[3].needs', <String, Object?>{}),
      [
        'rooms[1].hotspots[3] is a lock that nothing opens: it needs a '
            'target puzzle, a needsItem or a needs condition',
      ],
    );
    check('a lock with a key and no puzzle is good', (j) {
      setAt(j, 'rooms[1].hotspots[3].needs', <String, Object?>{});
      setAt(j, 'rooms[1].hotspots[3].needsItem', 'small_key');
      setAt(j, 'items[0].usedAt', ['desk_lock', 'violet_box']);
    }, []);
    check(
      'a hotspot needs an item that is not used there',
      (j) => setAt(j, 'rooms[1].hotspots[3].needsItem', 'small_key'),
      [
        'rooms[1].hotspots[3].needsItem is "small_key", but this item does '
            'not name "violet_box" in usedAt',
      ],
    );
    check('a lock with a puzzle is good', (j) {
      setAt(j, 'rooms[1].hotspots[3].needs', <String, Object?>{});
      setAt(j, 'rooms[1].hotspots[3].target', 'Z1');
    }, []);
    check(
      'a machine still needs its puzzle',
      (j) => setAt(j, 'closeUps[0].hotspots[0].target', null),
      [
        'closeUps[0].hotspots[0].target is missing: a hotspot of kind '
            'machine must name a puzzle',
      ],
    );
    check(
      'the seven-beat source must have 7 beats: none given',
      (j) => setAt(j, 'ending.sevenBeatSource', 'E1'),
      [
        'ending.sevenBeatSource names "E1", but the beats of this EMF '
            'source are not given, not 7',
      ],
    );
    check(
      'the seven-beat source must have 7 beats: another number',
      (j) {
        setAt(j, 'emf[1].beats', 6);
        setAt(j, 'emf[3].beats', 6);
      },
      [
        'ending.sevenBeatSource names "E2", but the beats of this EMF '
            'source are 6, not 7',
      ],
    );
    check('a voice without a ghost', (j) => setAt(j, 'voices[0].ghost', null), [
      'voices[0].ghost is missing: a voice that is not a station needs one',
    ]);
    check('a voice without a card', (j) => setAt(j, 'voices[0].card', null), [
      'voices[0].card is missing: a voice that is not a station needs one',
    ]);
    check('a station with a ghost', (j) => setAt(j, 'voices[1].ghost', 'g1'), [
      'voices[1].ghost is given, but a station is not a ghost',
    ]);
    check(
      'a piece that is not in the order',
      (j) => setAt(j, 'voices[0].order', [2]),
      ['voices[0].order does not hold piece 1'],
    );
    check(
      'a piece that is twice in the order',
      (j) => setAt(j, 'voices[0].order', [2, 1, 2]),
      [
        'voices[0].order[2] is 2, but this piece is already at '
            'voices[0].order[0]',
      ],
    );
    check(
      'a pair of one card with itself',
      (j) => setAt(j, 'findings[1].pairs[0]', ['V1', 'V1']),
      ['findings[1].pairs[0] pairs "V1" with itself'],
    );
    check(
      'a pair note and a valid pair of one card with itself',
      (j) {
        setAt(j, 'pairNotes[0].pair', ['C1', 'C1']);
        setAt(j, 'panes[0].validPairs[0]', ['M2', 'M2']);
      },
      [
        'pairNotes[0].pair pairs "C1" with itself',
        'panes[0].validPairs[0] pairs "M2" with itself',
      ],
    );
    check(
      'a finding built from itself',
      (j) => setAt(j, 'findings[1].pairs[1]', ['F2', 'V1']),
      ['findings[1].pairs[1] holds "F2", the finding itself'],
    );
    check(
      'a finding with no pairs',
      (j) => setAt(j, 'findings[2].pairs', null),
      ['findings[2].pairs is empty: nothing makes this finding'],
    );
    check(
      'combinesWith without makes',
      (j) => setAt(j, 'items[1].makes', null),
      ['items[1].combinesWith is given, but makes is missing'],
    );
    check(
      'makes without combinesWith',
      (j) => setAt(j, 'items[1].combinesWith', null),
      ['items[1].makes is given, but combinesWith is missing'],
    );
    check(
      'an item combined with itself',
      (j) => setAt(j, 'items[1].combinesWith', 'crank'),
      ['items[1].combinesWith combines "crank" with itself'],
    );
    check(
      'two partners that name different results',
      (j) => setAt(j, 'items[2].makes', 'small_key'),
      [
        'items[2].makes is "small_key", but the partner at items[1].makes '
            'says "winder"',
      ],
    );
    check(
      'a goal about a puzzle without its id',
      (j) => setAt(j, 'goals[1].aboutId', null),
      ['goals[1].aboutId is missing: a goal about a puzzle must name it'],
    );
    check(
      'a goal about a room may be without an id',
      (j) => setAt(j, 'goals[0].aboutId', null),
      [],
    );
    check(
      'a cross-out of the right answer',
      (j) => setAt(j, 'panes[0].crossOuts[0].answer', 'ada'),
      ['panes[0].crossOuts[0].answer is "ada", the right answer of this pane'],
    );
    check(
      'the same option twice in a set-up step',
      (j) => setAt(j, 'farewell.setup[1].options', [
        'by_door',
        'by_clock',
        'by_door',
      ]),
      [
        'farewell.setup[1].options[2] is "by_door", but this option is '
            'already in the list',
      ],
    );
    check(
      'a hum card and a hum height without a hum circuit',
      (j) => setAt(j, 'emf[0].humCircuit', null),
      [
        'emf[0].humCard is given, but humCircuit is missing',
        'emf[0].humHeight is given, but humCircuit is missing',
      ],
    );
    check(
      'a feeling without a ghost and without beats',
      (j) => setAt(j, 'emf[0].ghost', null),
      ['emf[0].feeling is given, but both ghost and beats are missing'],
    );
    check('a feeling with its own beats and no ghost is good', (j) {
      setAt(j, 'emf[0].ghost', null);
      setAt(j, 'emf[0].beats', 4);
    }, []);
    check(
      'the false belief must be a card that the ghost gives',
      (j) => setAt(j, 'ghosts[0].falseBeliefCard', 'C2'),
      [
        'ghosts[0].falseBeliefCard is "C2", but no voice and no answer of '
            'this ghost gives this card',
      ],
    );
    check('the false belief may be the card of a voice', (j) {
      setAt(j, 'ghosts[0].falseBeliefCard', 'W1');
    }, []);
    check(
      'a ghost may be without a false belief card',
      (j) => setAt(j, 'ghosts[0].falseBeliefCard', null),
      [],
    );
    check(
      'an item that opens a puzzle needs a hotspot for it',
      (j) => setAt(j, 'items[4].usedAt', null),
      [
        'items[4].opensPuzzle is given, but usedAt is empty: the item opens '
            'the puzzle at a hotspot',
      ],
    );
    check(
      'a voice is clear or weak in a room, not both',
      (j) => setAt(j, 'voices[0].weakRooms', ['hall', 'study']),
      [
        'voices[0].weakRooms[1] is "study", but the voice is clear in this '
            'room',
      ],
    );
    check(
      'a station is not weak anywhere',
      (j) => setAt(j, 'voices[1].weakRooms', ['hall']),
      ['voices[1].weakRooms is given, but a station is the same in every room'],
    );
    check(
      'a strip card comes from one source',
      (j) => setAt(j, 'emf[1].card', 'M2'),
      [
        'emf[1].card is "M2", but emf[0].card gives this card already, with '
            'another feeling, other beats or another hum',
      ],
    );
    test('two sources with the same truth may give one strip card', () {
      // The small case has this: E2 in the study and E4 in the close-up.
      final c = smallCaseJson();
      expect(valueAt(c, 'emf[1].card'), valueAt(c, 'emf[3].card'));
      expect(problemsAfter((_) {}), isEmpty);
      // The beats of a ghost and the same beats of the source are one truth.
      expect(
        problemsAfter((j) {
          setAt(j, 'emf[3].card', 'M2');
          setAt(j, 'emf[3].feeling', 'promise');
          setAt(j, 'emf[3].beats', 3);
        }),
        isEmpty,
      );
    });
    check(
      'the second source of a strip card has other beats',
      (j) => setAt(j, 'emf[3].beats', 5),
      [
        'emf[3].card is "M3", but emf[1].card gives this card already, with '
            'another feeling, other beats or another hum',
      ],
    );
    check(
      'the second source of a strip card has another feeling',
      (j) => setAt(j, 'emf[3].feeling', 'guilt'),
      [
        'emf[3].card is "M3", but emf[1].card gives this card already, with '
            'another feeling, other beats or another hum',
      ],
    );
    check(
      'a hum strip is not the clean strip of another source',
      (j) => setAt(j, 'emf[3].card', 'M1'),
      [
        'emf[3].card is "M1", but emf[0].humCard gives this card already, '
            'with another feeling, other beats or another hum',
      ],
    );
    check(
      'the strip of a ghost shows a feeling',
      (j) => setAt(j, 'emf[0].feeling', null),
      [
        'emf[0].feeling is missing: the strip of a ghost with height 4 '
            'shows a feeling',
      ],
    );
    check(
      'a silent thing has no feeling',
      (j) {
        setAt(j, 'emf[1].height', 0);
        setAt(j, 'emf[3].height', 0);
      },
      [
        for (final i in [1, 3])
          'emf[$i].feeling is given, but the height is 0: a silent thing '
              'has no feeling',
      ],
    );
    check('a silent thing of a ghost needs no feeling', (j) {
      setAt(j, 'emf[0].height', 0);
      setAt(j, 'emf[0].feeling', null);
    }, []);
    check(
      'a room twice in the weak rooms',
      (j) => setAt(j, 'voices[0].weakRooms', ['hall', 'hall']),
      ['voices[0].weakRooms[1] is "hall", but this room is already in the list'],
    );
    check(
      'weak rooms without a room in which the voice is clear',
      (j) => setAt(j, 'voices[0].rooms', null),
      [
        'voices[0].weakRooms is given, but rooms is empty: a voice is clear '
            'in at least one room',
      ],
    );
    check(
      'an item twice in the Farewell',
      (j) => setAt(j, 'farewell.items', ['winder', 'winder']),
      ['farewell.items[1] is "winder", but this item is already in the list'],
    );
    check(
      'two answers of one ghost to one question about one card',
      (j) => addCopy(j, 'answers[0]', (a) => a['card'] = null),
      [
        'answers[3] asks ghost "g1" the question whose about "C2", but '
            'answers[0] answers this already',
      ],
    );
    check(
      'another question about the same card is another answer',
      (j) => addCopy(j, 'answers[0]', (a) => a['question'] = 'whatHappened'),
      [],
    );
    check(
      'a fact of a person is shown by a card or by a finding',
      (j) => setAt(j, 'people[0].facts[0].shownBy', 'F1'),
      [],
    );
    check(
      'the radio as a main tool needs a ghost with a false belief',
      (j) {
        setAt(j, 'mainTools', ['emf', 'radio']);
        setAt(j, 'ghosts[0].falseBeliefCard', null);
      },
      [
        'ghosts has no falseBeliefCard, but the radio is a main tool: at '
            'least one ghost must have one',
      ],
    );
    check('the radio as a main tool, with a false belief', (j) {
      setAt(j, 'mainTools', ['emf', 'radio']);
    }, []);
    check('no radio as a main tool, no false belief', (j) {
      setAt(j, 'ghosts[0].falseBeliefCard', null);
    }, []);
    check(
      'a state of a close-up is used twice',
      (j) => addCopy(j, 'closeUps[0].states[0]'),
      [
        'closeUps[0].states[1].id is "works_open", but this id is already '
            'used at closeUps[0].states[0].id',
      ],
    );

    group('two hotspots on one area:', () {
      // The handle box of the study, moved onto the lock of the desk.
      void onTheLock(Map<String, Object?> j) => setAt(
        j,
        'rooms[1].hotspots[1].area',
        valueAt(j, 'rooms[1].hotspots[0].area'),
      );
      const overlap =
          'small_case.json: rooms[1].hotspots[1].area overlaps the area of '
          '"desk_lock" at rooms[1].hotspots[0]. Only a lock or machine and '
          'the thing behind its puzzle may share an area';

      test('the thing behind the puzzle of a lock may lie on the lock', () {
        expect(problemsAfter(onTheLock), isEmpty);
        expect(
          problemsAfter((j) {
            onTheLock(j);
            setAt(j, 'rooms[1].hotspots[1].activeWhen', {
              'all': [
                {'puzzleDone': 'Z1'},
                {'hasCard': 'C2'},
              ],
            });
          }),
          isEmpty,
        );
      });

      test('a thing that is active before the puzzle is done may not', () {
        for (final when in [
          <String, Object?>{},
          {'puzzleDone': 'Z2'},
          {'hasCard': 'C2'},
          {
            'any': [
              {'puzzleDone': 'Z1'},
              {'hasCard': 'C2'},
            ],
          },
        ]) {
          expect(
            problemsAfter((j) {
              onTheLock(j);
              setAt(j, 'rooms[1].hotspots[1].activeWhen', when);
            }),
            [overlap],
            reason: '$when',
          );
        }
      });

      test('a lock without a puzzle hides nothing', () {
        expect(
          problemsAfter((j) {
            onTheLock(j);
            setAt(j, 'rooms[1].hotspots[0].target', null);
          }),
          [overlap],
        );
      });

      test('areas that only touch do not overlap', () {
        expect(
          problemsAfter(
            (j) => setAt(j, 'rooms[1].hotspots[1].area', {
              'x': 1150,
              'y': 600,
              'w': 100,
              'h': 200,
            }),
          ),
          isEmpty,
        );
        const lock = Area(900, 600, 250, 200);
        expect(lock.overlaps(const Area(1150, 600, 100, 200)), isFalse);
        expect(lock.overlaps(const Area(900, 800, 100, 200)), isFalse);
        expect(lock.overlaps(const Area(1149, 799, 100, 200)), isTrue);
        expect(lock.overlaps(const Area(950, 650, 10, 10)), isTrue);
        expect(const Area(950, 650, 10, 10).overlaps(lock), isTrue);
      });

      test('a room and its close-up are two pictures', () {
        // The works in the close-up lie on the area of the clock in the
        // hall. That is no problem.
        final j = smallCaseJson();
        final clock = Area.read(node(valueAt(j, 'rooms[0].hotspots[0].area')));
        final works = Area.read(
          node(valueAt(j, 'closeUps[0].hotspots[0].area')),
        );
        expect(clock.overlaps(works), isTrue);
        expect(problemsAfter((_) {}), isEmpty);
      });

      test('the model can say which hotspot is behind which', () {
        final c = CaseFile.parse(smallCaseText(), file: 'small_case.json');
        final lock = c.rooms[1].hotspots[0];
        final box = c.rooms[1].hotspots[1];
        expect(lock.closedByPuzzle, 'Z1');
        expect(box.closedByPuzzle, isNull);
        expect(box.isBehind(lock), isTrue);
        expect(lock.isBehind(box), isFalse);
      });
    });
    check(
      'the clean strip and the hum strip are two cards',
      (j) => setAt(j, 'emf[0].humCard', 'M2'),
      [
        'emf[0].humCard is "M2", but emf[0].card gives this card already, '
            'with another feeling, other beats or another hum',
      ],
    );
    check(
      'an item of the Farewell must be an item of the case',
      (j) => setAt(j, 'farewell.items', ['winder', 'C2']),
      ['farewell.items[1] names "C2", but there is no such item'],
    );

    test('with two ghosts each belief names the ghost that speaks', () {
      void secondGhost(Map<String, Object?> j) {
        addCopy(j, 'ghosts[0]', (g) {
          g['id'] = 'g2';
          g['personId'] = 'bram';
          g['falseBeliefCard'] = 'W1';
        });
        addCopy(j, 'voices[0]', (v) {
          v['id'] = 'R3';
          v['ghost'] = 'g2';
        });
      }

      // The Farewell names one ghost for all beliefs.
      expect(problemsAfter(secondGhost), isEmpty);
      expect(
        problemsAfter((j) {
          secondGhost(j);
          setAt(j, 'farewell.ghost', null);
        }),
        [
          'small_case.json: farewell.beliefs[0].ghost is missing: the case '
              'has 2 ghosts, so the belief or the Farewell must name the '
              'ghost that speaks',
        ],
      );
      // With one ghost nobody has to name it.
      expect(
        problemsAfter((j) {
          setAt(j, 'farewell.ghost', null);
          setAt(j, 'farewell.beliefs[1].ghost', null);
        }),
        isEmpty,
      );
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
