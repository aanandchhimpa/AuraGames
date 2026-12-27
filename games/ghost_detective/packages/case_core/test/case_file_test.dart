import 'dart:convert';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

import 'model_check.dart';
import 'small_case.dart';

CaseFile readCase(Object? json) =>
    CaseFile.parse(jsonEncode(json), file: smallCaseFile);

String caseErrorOf(void Function(Map<String, Object?> json) change) {
  final json = smallCaseJson();
  change(json);
  return errorOf(() => readCase(json));
}

const always = <String, Object?>{};
const hasCard = {'hasCard': 'C2'};

const finding = {
  'id': 'F2',
  'stamp': 'match',
  'pairs': [
    ['M2', 'V1'],
    ['F1', 'V1'],
  ],
  'mainConflict': true,
  'optional': true,
};

const pane = {
  'id': 'P1',
  'opensWhen': {'hasFinding': 'F1'},
  'answers': [
    {'id': 'ivo', 'personId': 'ivo'},
    {'id': 'nell', 'personId': 'nell'},
    {'id': 'tobin', 'personId': 'tobin'},
  ],
  'right': 'nell',
  'firstProof': 'M4',
  'onlyKind': 'meter',
  'crossOuts': [
    {
      'answer': 'tobin',
      'needs': ['M4'],
    },
    {
      'answer': 'ivo',
      'needs': ['C8', 'V2'],
    },
  ],
  'validPairs': [
    ['M4', 'C8'],
    ['F1', 'V2'],
  ],
  'natural': [
    {
      'pair': ['C1', 'V2'],
      'forAnswer': 'ivo',
    },
  ],
};

const puzzle = {
  'id': 'Z1',
  'type': 'numberLock',
  'twist': 'one_way',
  'level': 'hard',
  'layout': {
    'wheels': 3,
    'code': [4, 1, 7],
    'deep': {
      'list': [
        {'a': null},
      ],
    },
  },
  'solutions': [
    [4, 1, 7],
    {'turns': 2},
    'text',
  ],
  'clueCards': ['C2'],
  'clueHotspots': ['clocks'],
  'opensWhen': hasCard,
  'gives': [
    {'kind': 'item', 'id': 'crank'},
  ],
};

const farewell = {
  'room': 'hall',
  'livingPerson': 'bram',
  'ghost': 'g1',
  'setup': [
    {
      'id': 'lamp',
      'kind': 'light',
      'options': ['lamp_on', 'lamp_off'],
      'right': 'lamp_off',
    },
  ],
  'beliefs': [
    {
      'id': 'B1',
      'rightCards': ['C3'],
      'showWith': 'radio',
    },
  ],
  'choices': [
    {'id': 'tell_all'},
    {'id': 'tell_little'},
  ],
  'gesture': 'wind_clock',
};

/// Every kind of effect: its JSON and the object.
final effects = <(Map<String, Object?>, Effect)>[
  ({'giveCard': 'C4'}, const GiveCard('C4')),
  ({'giveItem': 'key'}, const GiveItem('key')),
  (
    {
      'setSwitch': ['wall_light', false],
    },
    const SetSwitch('wall_light', false),
  ),
  ({'showDialogue': 'first_step'}, const ShowDialogue('first_step')),
  (
    {'showStoryPicture': 'story_1.webp'},
    const ShowStoryPicture('story_1.webp'),
  ),
  ({'openHandbook': 'strips'}, const OpenHandbook('strips')),
  (
    {
      'ghostSign': ['hall', 'cold_breath'],
    },
    const GhostSign('hall', 'cold_breath'),
  ),
  ({'openScreen': 'journal'}, const OpenScreen('journal')),
  ({'giveEquipment': 'longAerial'}, const GiveEquipment(Equipment.longAerial)),
  (
    {
      'limitTaps': ['clock', 'coat'],
    },
    const LimitTaps(['clock', 'coat']),
  ),
  ({'freeTaps': true}, const FreeTaps()),
  ({'say': 'a_cold_room'}, const Say('a_cold_room')),
];

void main() {
  group('the small case', () {
    test('JSON there and back', () {
      final caseFile = CaseFile.parse(smallCaseText(), file: smallCaseFile);
      // The object writes exactly what the hand-written file says.
      expect(caseFile.toJson(), smallCaseJson());
      final again = CaseFile.parse(
        jsonEncode(caseFile.toJson()),
        file: smallCaseFile,
      );
      expect(again, caseFile);
      expect(again.hashCode, caseFile.hashCode);
      expect(jsonEncode(again.toJson()), jsonEncode(caseFile.toJson()));
    });

    test('it is complete: every field of a case is in it', () {
      expect(smallCaseJson().keys, [
        'format',
        'id',
        'rev',
        'kind',
        'chapter',
        'address',
        'year',
        'mood',
        'minutes',
        'opensWhen',
        'mainTools',
        'showBeats',
        'ghosts',
        'oddRules',
        'askingOpens',
        'startRoom',
        'people',
        'rooms',
        'closeUps',
        'items',
        'cards',
        'circuits',
        'emf',
        'uv',
        'voices',
        'answers',
        'glass',
        'puzzles',
        'findings',
        'pairNotes',
        'panes',
        'goals',
        'triggers',
        'handbookPages',
        'farewell',
        'ending',
        'closingBonus',
        'retired',
      ]);
      final caseFile = readCase(smallCaseJson());
      final kinds = {
        for (final t in caseFile.triggers)
          for (final e in t.effects) e.runtimeType,
      };
      expect(kinds, {for (final e in effects) e.$2.runtimeType});
      final hotspotKinds = {
        for (final r in caseFile.rooms)
          for (final h in r.hotspots) h.kind,
        for (final c in caseFile.closeUps)
          for (final h in c.hotspots) h.kind,
      };
      expect(hotspotKinds, HotspotKind.values.toSet());
      expect({for (final g in caseFile.goals) g.about}, GoalFor.values.toSet());
    });

    test('its ids all point to something', () {
      expect(
        findLinkProblems(readCase(smallCaseJson()), file: smallCaseFile),
        isEmpty,
      );
    });

    test('the fields hold what the file says', () {
      final c = readCase(smallCaseJson());
      expect(c.format, CaseFile.currentFormat);
      expect(c.id, 'small_case');
      expect(c.rev, 3);
      expect(c.kind, CaseKind.story);
      expect(c.address, 'kl2');
      expect(c.mood, Mood.night);
      expect(c.opensWhen, const ChapterOpen(1));
      expect(c.mainTools, [ToolId.emf, ToolId.uv]);
      expect(c.showBeats, isTrue);
      expect(c.ghosts.single.personId, 'ada');
      expect(c.ghosts.single.beats, 3);
      expect(c.oddRules, {OddRule.clientIsWrong});
      expect(c.askingOpens, const PaneLit('P1'));
      expect(c.startRoom, 'hall');
      expect(c.people.map((p) => p.portrait), [
        PortraitKind.photo,
        PortraitKind.silhouette,
        PortraitKind.painting,
        PortraitKind.letter,
      ]);
      expect(c.ghosts.single.falseBeliefCard, 'W2');
      expect(c.people.first.facts.single.shownBy, 'C3');
      expect(c.rooms.map((r) => r.id), ['hall', 'study']);
      expect(c.closeUps.single.parentRoom, 'hall');
      expect(c.items, hasLength(5));
      expect(c.items.last.opensPuzzle, 'Z3');
      expect(c.items.last.usedAt, ['clock']);
      expect(c.items.first.opensPuzzle, isNull);
      expect(c.cards, hasLength(11));
      expect(c.cards[4].nameChange, 'C2');
      expect(c.cards[2].nameChange, 'F1');
      expect(c.circuits.map((x) => x.startsOn), [true, false]);
      expect(c.emf.first.humCard, 'M1');
      expect(c.emf.first.humHeight, 5);
      expect(c.emf.first.beats, isNull);
      expect(c.emf[1].beats, 7);
      expect(c.emf[1].ghost, isNull);
      expect(c.emf[2].card, isNull);
      expect(c.uv.single.layers, hasLength(3));
      expect(c.uv.single.layers.last.stuff, UvStuff.sugar);
      expect(c.voices.first.order, [2, 1]);
      expect(c.voices.first.ghost, 'g1');
      expect(c.voices.first.rooms, ['study']);
      expect(c.voices.first.weakRooms, ['hall']);
      expect(c.voices.last.weakRooms, isEmpty);
      expect(c.voices.last.isStation, isTrue);
      expect(c.voices.last.ghost, isNull);
      expect(c.voices.last.card, isNull);
      expect(c.answers.map((a) => a.card), ['W2', 'W2', null]);
      expect(c.answers.last.card, isNull);
      expect(c.glass.single.card, 'L1');
      expect(c.puzzles.map((p) => p.type), [
        PuzzleType.numberLock,
        PuzzleType.levers,
        PuzzleType.tornThing,
      ]);
      expect(c.puzzles.first.layout['code'], [4, 1, 7]);
      expect(c.puzzles[1].twist, 'one_way');
      expect(c.findings.map((f) => f.stamp), [
        StampRule.conflict,
        StampRule.match,
        StampRule.both,
      ]);
      expect(c.findings.first.mainConflict, isTrue);
      expect(c.findings[1].pairs, const [Pair('M2', 'V1'), Pair('F1', 'V1')]);
      expect(c.pairNotes.map((n) => n.result), PairResult.values);
      expect(c.pairNotes[1].line, 'coat_and_prints');
      expect(c.panes.first.right, 'ada');
      expect(c.panes.first.crossOuts.last.needs, ['W1', 'C2']);
      expect(c.panes.first.natural.single.forAnswer, 'bram');
      expect(c.panes.last.answers.first.personId, isNull);
      expect(c.panes.first.firstProof, 'M2');
      expect(c.panes.first.onlyKind, isNull);
      expect(c.panes.last.answers.map((a) => a.needsWitness), [
        false,
        false,
        true,
      ]);
      expect(c.puzzles.first.clueHotspots, ['coat']);
      final box = c.rooms.last.hotspots.last;
      expect(box.kind, HotspotKind.lock);
      expect(box.target, isNull);
      expect(box.needs, const HotspotTapped('diary'));
      expect(box.gives.single.equipment, Equipment.uv);
      expect(c.farewell!.ghost, 'g1');
      expect(c.farewell!.items, ['winder']);
      expect(c.farewell!.beliefs.map((b) => b.ghost), [null, 'g1']);
      expect(c.farewell!.setup.last.kind, SetupKind.door);
      expect(c.goals[4].doneWhen, const FarewellStep(3));
      expect(c.goals[6].doneWhen, const CardStamped('M2'));
      expect(c.goals[6].about, GoalFor.card);
      expect(c.goals[6].optional, isTrue);
      expect(c.goals.last.about, GoalFor.farewell);
      expect(c.goals.last.aboutId, isNull);
      expect(c.goals.last.activeWhen, const FindingsAtLeast(2));
      expect(c.goals.last.doneWhen, const FarewellDone());
      expect(c.rooms.map((r) => r.mood), [null, Mood.morning]);
      expect(c.cards[3].when, const [
        When('1934-03-02', hour: 20),
        When('1934-03-03'),
      ]);
      expect(c.cards[2].when, const [When('1934-03-02', hour: 21)]);
      expect(c.cards[0].when, isEmpty);
      expect(c.voices.map((v) => v.askLimit), [3, null]);
      expect(c.pairNotes.last.result, PairResult.ownLine);
      expect(c.handbookPages.map((p) => p.id), ['strips', 'silence']);
      expect(c.handbookPages.last.opensWhen, const HasCard('M3'));
      expect(c.triggers.first.effects.first, const ShowDialogue('first_step'));
      expect(c.farewell!.setup.first.kind, SetupKind.light);
      expect(c.farewell!.beliefs.last.showWith, ShowWith.uv);
      expect(c.farewell!.choices.map((x) => x.id), ['tell_all', 'tell_little']);
      expect(c.farewell!.gesture, 'wind_clock');
      expect(c.farewell!.livingPerson, isNull);
      expect(c.ending.keepsake, 'clock_key');
      expect(c.ending.kindTruthWhen, const HasFinding('F3'));
      expect(c.closingBonus, 40);
      expect(c.retired, const [
        Retired('C9', becomes: 'C3'),
        Retired('old_rag'),
      ]);
    });

    test('nothing that was read can be changed', () {
      final c = readCase(smallCaseJson());
      expect(() => c.cards.clear(), throwsUnsupportedError);
      expect(() => c.oddRules.add(OddRule.noGhost), throwsUnsupportedError);
      expect(
        () => c.panes.first.crossOuts.first.needs.add('x'),
        throwsUnsupportedError,
      );
      expect(
        () => c.farewell!.setup.first.options.add('x'),
        throwsUnsupportedError,
      );
      final layout = c.puzzles.first.layout;
      expect(() => layout['wheels'] = 4, throwsUnsupportedError);
      expect(
        () => (layout['code'] as List<Object?>).add(1),
        throwsUnsupportedError,
      );
      final limit = c.triggers.first.effects.last as LimitTaps;
      expect(() => limit.hotspots.add('x'), throwsUnsupportedError);
    });

    test('errors name the file and the whole place', () {
      expect(
        caseErrorOf((j) => setAt(j, 'panes[1].crossOuts[0].answer', null)),
        'small_case.json: panes[1].crossOuts[0].answer is missing',
      );
      expect(
        caseErrorOf((j) => setAt(j, 'rooms[0].hotspots[2].gives[0].kind', 7)),
        'small_case.json: rooms[0].hotspots[2].gives[0].kind must be a string, '
        'but is a whole number',
      );
      expect(
        caseErrorOf((j) => setAt(j, 'triggers[0].effects[1].colour', 'red')),
        'small_case.json: triggers[0].effects[1] must have one effect, '
        'but has: setSwitch, colour',
      );
      expect(
        caseErrorOf((j) => setAt(j, 'farewell.beliefs[1].why', 'x')),
        'small_case.json: farewell.beliefs[1].why is an unknown key',
      );
      expect(
        caseErrorOf((j) => setAt(j, 'findings[1].pairs[1]', ['F1'])),
        'small_case.json: findings[1].pairs[1] must be a list of two ids',
      );
      expect(
        caseErrorOf((j) => setAt(j, 'title', 'A name')),
        'small_case.json: title is an unknown key',
      );
      expect(
        errorOf(() => CaseFile.parse('{"format": 1,', file: 'h017.json')),
        startsWith('h017.json: the top level is not valid JSON'),
      );
    });

    test('another format is refused', () {
      expect(
        caseErrorOf((j) => j['format'] = 2),
        'small_case.json: format is 2, but this version reads only format 1',
      );
    });

    test('an odd rule may be listed once', () {
      expect(
        caseErrorOf((j) => j['oddRules'] = ['noGhost', 'noNames', 'noGhost']),
        'small_case.json: oddRules[2] is listed twice: "noGhost"',
      );
      expect(
        caseErrorOf((j) => j['oddRules'] = ['noGhosts']),
        startsWith('small_case.json: oddRules[0] is "noGhosts", but must be'),
      );
    });

    test('a set is written in the order of its enum', () {
      final json = smallCaseJson()
        ..['oddRules'] = ['noNames', 'clientIsWrong', 'noGhost']
        ..['mainTools'] = ['radio', 'emf'];
      final c = readCase(json);
      expect(c.toJson()['oddRules'], ['noGhost', 'clientIsWrong', 'noNames']);
      expect(c.toJson()['mainTools'], ['emf', 'radio']);
      // So two files with the same set are equal.
      json['oddRules'] = ['noGhost', 'noNames', 'clientIsWrong'];
      json['mainTools'] = ['emf', 'radio'];
      expect(readCase(json), c);
      expect(
        caseErrorOf((j) => j['mainTools'] = ['emf', 'uv', 'emf']),
        'small_case.json: mainTools[2] is listed twice: "emf"',
      );
    });

    test('a null for a list or a true-or-false field is an error', () {
      expect(
        caseErrorOf((j) => j['rooms'] = null),
        'small_case.json: rooms must be a list, but is null',
      );
      expect(
        caseErrorOf((j) => j['oddRules'] = null),
        'small_case.json: oddRules must be a list, but is null',
      );
      expect(
        caseErrorOf((j) => j['showBeats'] = null),
        'small_case.json: showBeats must be true or false, but is null',
      );
      expect(
        caseErrorOf(
          (j) => (valueAt(j, 'cards[0]') as Map<String, Object?>)['optional'] =
              null,
        ),
        'small_case.json: cards[0].optional must be true or false, but is null',
      );
      // A null for another optional field is the same as a missing field.
      final json = smallCaseJson()..['address'] = null;
      expect(readCase(json).address, isNull);
    });

    test('a gain of equipment must name a tool', () {
      expect(
        caseErrorOf(
          (j) => setAt(j, 'rooms[1].hotspots[3].gives[0].id', 'torch'),
        ),
        startsWith(
          'small_case.json: rooms[1].hotspots[3].gives[0].id is "torch", '
          'but must be one of: emf, uv, radio, memoryGlass,',
        ),
      );
      expect(const Gain(GainKind.card, 'uv').equipment, isNull);
    });

    test('the smallest case: a parcel with one room, its workbench', () {
      final json = {
        'format': 1,
        'id': 'p001',
        'rev': 1,
        'kind': 'parcel',
        'chapter': 1,
        'year': 1930,
        'mood': 'evening',
        'minutes': 3,
        'opensWhen': always,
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
        'panes': [
          {
            'id': 'P1',
            'opensWhen': always,
            'answers': [
              {'id': 'yes'},
              {'id': 'no'},
            ],
            'right': 'yes',
          },
        ],
        'ending': {'kindTruthWhen': always},
      };
      final c = readCase(json);
      expect(c.toJson(), json);
      expect(findLinkProblems(c, file: 'p001.json'), isEmpty);
      // Without the room the start room points to nothing, and a parcel
      // needs its workbench.
      expect(
        findLinkProblems(
          readCase({...json}..remove('rooms')),
          file: 'p001.json',
        ).map((p) => p.toString()),
        [
          'p001.json: rooms has 0 rooms, but a parcel has exactly one room: '
              'its workbench',
          'p001.json: startRoom names "bench", but there is no such room',
        ],
      );
      expect(c.address, isNull);
      expect(c.farewell, isNull);
      expect(c.ghosts, isEmpty);
      expect(c.oddRules, isEmpty);
      expect(c.showBeats, isFalse);
      expect(
        c,
        const CaseFile(
          id: 'p001',
          rev: 1,
          kind: CaseKind.parcel,
          chapter: 1,
          year: 1930,
          mood: Mood.evening,
          minutes: 3,
          startRoom: 'bench',
          rooms: [
            Room(id: 'bench', picture: 'r_office_bench_a', mapX: 0, mapY: 0),
          ],
          panes: [
            Pane(
              id: 'P1',
              answers: [Answer('yes'), Answer('no')],
              right: 'yes',
            ),
          ],
          ending: Ending(),
          closingBonus: 0,
        ),
      );
    });
  });

  checkModel(
    'CaseFile',
    full: smallCaseJson(),
    required: {
      'format',
      'id',
      'rev',
      'kind',
      'chapter',
      'year',
      'mood',
      'minutes',
      'opensWhen',
      'askingOpens',
      'startRoom',
      'ending',
    },
    read: CaseFile.read,
  );
  checkModel(
    'GhostInfo',
    full: {
      'id': 'g1',
      'personId': 'ada',
      'beats': 3,
      'look': 'ghost_ada',
      'falseBeliefCard': 'W2',
    },
    required: {'id', 'personId', 'beats', 'look'},
    read: GhostInfo.read,
  );
  checkModel(
    'Person',
    full: {
      'id': 'ada',
      'portrait': 'photo',
      'facts': [
        {'id': 'wound_clock', 'shownBy': 'C3'},
      ],
    },
    required: {'id', 'portrait'},
    read: Person.read,
  );
  checkModel(
    'PersonFact',
    full: {'id': 'wound_clock', 'shownBy': 'C3'},
    required: {'id', 'shownBy'},
    read: PersonFact.read,
  );
  checkModel(
    'Circuit',
    full: {'id': 'hall_light', 'startsOn': true},
    required: {'id'},
    read: Circuit.read,
  );
  checkModel(
    'Retired',
    full: {'id': 'C7', 'becomes': 'C8'},
    required: {'id'},
    read: Retired.read,
  );
  checkModel(
    'Puzzle',
    full: puzzle,
    required: {'id', 'type', 'level', 'layout', 'opensWhen'},
    read: Puzzle.read,
  );
  checkModel(
    'Finding',
    full: finding,
    required: {'id', 'stamp'},
    read: Finding.read,
  );
  checkModel(
    'PairNote',
    full: {
      'pair': ['C2', 'V1'],
      'result': 'seemsToFit',
      'line': 'coat_and_prints',
    },
    required: {'pair', 'result'},
    read: PairNote.read,
  );
  checkModel(
    'Pane',
    full: pane,
    required: {'id', 'opensWhen', 'right'},
    read: Pane.read,
  );
  checkModel(
    'Answer',
    full: {'id': 'nell', 'personId': 'nell', 'needsWitness': true},
    required: {'id'},
    read: Answer.read,
  );
  checkModel(
    'CrossOut',
    full: {
      'answer': 'ivo',
      'needs': ['V1', 'W2'],
    },
    required: {'answer', 'needs'},
    read: CrossOut.read,
  );
  checkModel(
    'NaturalPair',
    full: {
      'pair': ['C1', 'V2'],
      'forAnswer': 'ivo',
    },
    required: {'pair', 'forAnswer'},
    read: NaturalPair.read,
  );
  checkModel(
    'Goal',
    full: {
      'id': 'G3',
      'activeWhen': hasCard,
      'doneWhen': {'puzzleDone': 'Z1'},
      'about': 'puzzle',
      'aboutId': 'Z1',
      'placeRoom': 'study',
    },
    required: {'id', 'activeWhen', 'doneWhen', 'about'},
    read: Goal.read,
  );
  checkModel(
    'Trigger',
    full: {
      'id': 't1',
      'when': hasCard,
      'effects': [for (final e in effects) e.$1],
    },
    required: {'id', 'when'},
    read: Trigger.read,
  );
  checkModel(
    'Farewell',
    full: farewell,
    required: {'room', 'gesture'},
    read: Farewell.read,
  );
  checkModel(
    'SetupStep',
    full: {
      'id': 'lamp',
      'kind': 'light',
      'options': ['lamp_on', 'lamp_off'],
      'right': 'lamp_off',
    },
    required: {'id', 'kind', 'options', 'right'},
    read: SetupStep.read,
  );
  checkModel(
    'Belief',
    full: {
      'id': 'B1',
      'ghost': 'g2',
      'rightCards': ['C3'],
      'showWith': 'radio',
    },
    required: {'id', 'showWith'},
    read: Belief.read,
  );
  checkModel(
    'KindChoice',
    full: {'id': 'tell_all'},
    required: {'id'},
    read: KindChoice.read,
  );
  checkModel(
    'Ending',
    full: {
      'keepsake': 'clock_key',
      'hasKindTruth': true,
      'kindTruthWhen': {'hasFinding': 'F3'},
      'sevenBeatSource': 'E1',
      'housePage': 'kl2_page_3',
      'registerLine': 'kl2_ada',
    },
    required: {'kindTruthWhen'},
    read: Ending.read,
  );

  group('Pair', () {
    test('JSON there and back: a list of two ids', () {
      final pair = Pair.read(node(['M4', 'C8']));
      expect(pair, const Pair('M4', 'C8'));
      expect(pair.toJson(), ['M4', 'C8']);
      expect(Pair.read(node(pair.toJson())), pair);
    });

    test('the order does not matter for sameAs, but it is kept', () {
      const pair = Pair('M4', 'C8');
      expect(pair.sameAs(const Pair('C8', 'M4')), isTrue);
      expect(pair.sameAs(const Pair('M4', 'C8')), isTrue);
      expect(pair.sameAs(const Pair('M4', 'C9')), isFalse);
      expect(pair, isNot(const Pair('C8', 'M4')));
      expect(pair.has('C8'), isTrue);
      expect(pair.has('C9'), isFalse);
    });

    test('a wrong form gives file and place', () {
      PairNote read(Object? pair) =>
          PairNote.read(node({'pair': pair, 'result': 'toLantern'}));
      expect(
        errorOf(() => read(['M4'])),
        'f.json: pair must be a list of two ids',
      );
      expect(
        errorOf(() => read(['M4', 'C8', 'V1'])),
        'f.json: pair must be a list of two ids',
      );
      expect(
        errorOf(() => read(['M4', 8])),
        'f.json: pair[1] must be a string, but is a whole number',
      );
      expect(
        errorOf(() => read({'a': 'M4', 'b': 'C8'})),
        'f.json: pair must be a list, but is an object',
      );
    });
  });

  group('Effect', () {
    for (final (json, effect) in effects) {
      test('${json.keys.single}: JSON there and back', () {
        expect(Effect.read(node(json)), effect);
        expect(effect.toJson(), json);
        expect(Effect.read(node(effect.toJson())).hashCode, effect.hashCode);
      });
    }

    test('two kinds with the same value are not equal', () {
      expect(const GiveCard('x'), isNot(const GiveItem('x')));
      expect(const GiveCard('x'), isNot(const GiveCard('y')));
    });

    test('errors name file and place', () {
      Trigger read(Object? effect) => Trigger.read(
        node({
          'id': 't1',
          'when': always,
          'effects': [
            {'freeTaps': true},
            effect,
          ],
        }),
      );
      expect(
        errorOf(() => read(always)),
        'f.json: effects[1] must have one effect, but has: none',
      );
      expect(
        errorOf(() => read({'giveCard': 'C1', 'giveItem': 'key'})),
        'f.json: effects[1] must have one effect, but has: giveCard, giveItem',
      );
      expect(
        errorOf(() => read({'runScript': 'x'})),
        'f.json: effects[1].runScript is an unknown key',
      );
      expect(
        errorOf(() => read({'giveCard': 4})),
        'f.json: effects[1].giveCard must be a string, but is a whole number',
      );
      expect(
        errorOf(
          () => read({
            'setSwitch': ['wall_light'],
          }),
        ),
        'f.json: effects[1].setSwitch must be a list of two values',
      );
      expect(
        errorOf(
          () => read({
            'setSwitch': ['wall_light', 'off'],
          }),
        ),
        'f.json: effects[1].setSwitch[1] must be true or false, but is a string',
      );
      expect(
        errorOf(
          () => read({
            'ghostSign': ['hall', 'a sign'],
          }),
        ),
        'f.json: effects[1].ghostSign[1] is not a valid id: "a sign"',
      );
      expect(
        errorOf(() => read({'giveEquipment': 'torch'})),
        startsWith('f.json: effects[1].giveEquipment is "torch", but must be'),
      );
      expect(
        errorOf(
          () => read({
            'limitTaps': ['clock', 3],
          }),
        ),
        'f.json: effects[1].limitTaps[1] must be a string, but is a whole number',
      );
      expect(
        errorOf(() => read({'freeTaps': false})),
        'f.json: effects[1].freeTaps must be true',
      );
      expect(
        errorOf(() => read('freeTaps')),
        'f.json: effects[1] must be an object, but is a string',
      );
    });
  });

  group('limits that reading checks', () {
    test('a cross-out needs 1 or 2 ids', () {
      CrossOut read(List<String> needs) =>
          CrossOut.read(node({'answer': 'ivo', 'needs': needs}));
      expect(read(['V1']).needs, ['V1']);
      expect(
        errorOf(() => read([])),
        'f.json: needs must have 1 or 2 ids, but has 0',
      );
      expect(
        errorOf(() => read(['V1', 'W2', 'C3'])),
        'f.json: needs must have 1 or 2 ids, but has 3',
      );
    });

    test('a set-up step needs at least 2 options', () {
      expect(
        errorOf(
          () => SetupStep.read(
            node({
              'id': 'lamp',
              'kind': 'light',
              'options': ['lamp_off'],
              'right': 'lamp_off',
            }),
          ),
        ),
        'f.json: options must have at least 2 ids, but has 1',
      );
    });

    test('the layout of a puzzle is an object, a solution is any value', () {
      expect(
        errorOf(
          () => Puzzle.read(
            node({
              ...puzzle,
              'layout': [1, 2],
            }),
          ),
        ),
        'f.json: layout must be an object, but is a list',
      );
      final p = Puzzle.read(node(puzzle));
      expect(p.solutions, [
        [4, 1, 7],
        {'turns': 2},
        'text',
      ]);
      final deep = p.layout['deep'] as Map<String, Object?>;
      expect(
        () => (deep['list'] as List<Object?>).clear(),
        throwsUnsupportedError,
      );
    });
  });
}
