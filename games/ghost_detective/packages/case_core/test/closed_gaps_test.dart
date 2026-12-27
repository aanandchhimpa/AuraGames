/// The fields and rules of task F-08b. They close the gaps that the first
/// two real cases found (`docs/evidence/F-08_findings.md`). Each new field
/// is read strictly and goes there and back. Each new rule of the link
/// check has a case that passes and a case that fails.
library;

import 'dart:convert';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

import 'condition_test.dart' show Facts;
import 'model_check.dart';
import 'small_case.dart';

CaseFile caseAfter(void Function(Map<String, Object?> json) change) {
  final json = smallCaseJson();
  change(json);
  return CaseFile.parse(jsonEncode(json), file: smallCaseFile);
}

List<String> problemsAfter(void Function(Map<String, Object?> json) change) => [
  for (final p in findLinkProblems(caseAfter(change), file: smallCaseFile))
    p.toString(),
];

String readErrorAfter(void Function(Map<String, Object?> json) change) =>
    errorOf(() => caseAfter(change));

/// The path of the first hotspot of [kind] in the small case.
String hotspotOf(String kind) {
  final rooms = smallCaseJson()['rooms'] as List<Object?>;
  for (var i = 0; i < rooms.length; i++) {
    final hotspots = (rooms[i] as Map<String, Object?>)['hotspots'] as List;
    for (var j = 0; j < hotspots.length; j++) {
      if ((hotspots[j] as Map<String, Object?>)['kind'] == kind) {
        return 'rooms[$i].hotspots[$j]';
      }
    }
  }
  fail('the small case has no hotspot of kind $kind');
}

const always = <String, Object?>{};

void main() {
  test('the small case uses every new form, and has no link problem', () {
    expect(problemsAfter((_) {}), isEmpty);
    final c = caseAfter((_) {});
    expect(c.rooms.any((r) => r.mood != null), isTrue);
    expect(c.cards.any((card) => card.when.length > 1), isTrue);
    expect(c.voices.any((v) => v.askLimit != null), isTrue);
    expect(c.pairNotes.any((n) => n.result == PairResult.ownLine), isTrue);
    expect(c.goals.any((g) => g.optional), isTrue);
    expect(c.goals.any((g) => g.about == GoalFor.farewell), isTrue);
    expect(c.handbookPages, isNotEmpty);
  });

  group('1. a lantern line for a pair of proofs:', () {
    final c = caseAfter((_) {});
    final keys = expectedTextKeys(c);

    test('the key has the two ids in the order of the file', () {
      // Cards in the order of the list, then findings.
      expect(keys.optional, contains('panes.P1.pairs.C1_C2'));
      expect(keys.optional, contains('panes.P2.pairs.C2_F1'));
      expect(keys.optional, contains('panes.P1.pairs.F1_F2'));
      expect(keys.required.where((k) => k.contains('.pairs.')), isEmpty);
      expect(keys.allows('panes.P1.pairs.C2_C1'), isFalse);
      expect(keys.allows('panes.P1.pairs.F1_C2'), isFalse);
      expect(keys.allows('panes.P1.pairs.C1_C1'), isFalse);
      expect(keys.allows('panes.P1.pairs.C1_C99'), isFalse);
      expect(keys.allows('panes.P9.pairs.C1_C2'), isFalse);
    });

    test('pairLineKey gives the key for either order', () {
      expect(pairLineKey(c, 'P1', 'C2', 'C1'), 'panes.P1.pairs.C1_C2');
      expect(pairLineKey(c, 'P1', 'C1', 'C2'), 'panes.P1.pairs.C1_C2');
      expect(pairLineKey(c, 'P2', 'F1', 'C2'), 'panes.P2.pairs.C2_F1');
      expect(pairLineKey(c, 'P1', 'C1', 'C1'), isNull);
      expect(pairLineKey(c, 'P1', 'C1', 'C99'), isNull);
      for (final pane in c.panes) {
        expect(keys.allows(pairLineKey(c, pane.id, 'W1', 'M2')!), isTrue);
      }
    });

    test('the text check passes a pair line, and names what is wrong', () {
      List<String> problems(String key) => [
        for (final p in findTextProblems(c, {
          ...keys.required,
          key,
        }, file: 'small_case.text.json'))
          p.toString(),
      ];
      expect(problems('panes.P1.pairs.C1_C2'), isEmpty);
      expect(problems('panes.P1.pairs.C2_C1'), [
        'small_case.text.json: panes.P1.pairs.C2_C1 is not the line of a '
            'pair: the name must be two different card or finding ids of '
            'the case, joined by _, in the order of the file',
      ]);
      expect(problems('panes.P1.pairs.C1_C99'), hasLength(1));
      expect(problems('panes.P9.pairs.C1_C2'), [
        'small_case.text.json: panes.P9.pairs.C1_C2 names "P9", but there '
            'is no such pane',
      ]);
    });

    test('two pairs must not give the same name', () {
      // Ids without "_" can never do so.
      expect(problemsAfter((_) {}), isEmpty);
      final problems = problemsAfter((j) {
        final cards = j['cards'] as List<Object?>;
        for (final id in ['a_b', 'c', 'a', 'b_c']) {
          cards.add({'id': id, 'kind': 'object', 'proof': 'thing', 'group': 3});
        }
      });
      expect(problems, [
        'small_case.json: cards has two pairs with the same text key '
            '"a_b_c": "a_b" with "c", and "a" with "b_c"',
      ]);
    });
  });

  group('2. a target on a hotspot that ignores it:', () {
    test('a story thing and a thing to take have no target', () {
      for (final kind in ['story', 'item']) {
        final at = hotspotOf(kind);
        expect(valueAt(smallCaseJson(), '$at.target'), isNull);
        expect(problemsAfter((j) => setAt(j, '$at.target', 'hall_light')), [
          'small_case.json: $at.target is "hall_light", but a hotspot of '
              'kind $kind has no target. A tap that does something is a '
              'trigger with hotspotTapped',
        ]);
      }
    });

    test('a hotspot has no effects of its own', () {
      expect(
        readErrorAfter((j) => setAt(j, '${hotspotOf('story')}.effects', [])),
        'small_case.json: ${hotspotOf('story')}.effects is an unknown key',
      );
    });
  });

  group('3. handbook pages:', () {
    checkModel(
      'HandbookPage',
      full: {
        'id': 'silence',
        'opensWhen': {'hasCard': 'M3'},
      },
      required: {'id', 'opensWhen'},
      read: HandbookPage.read,
    );

    test('title and body are required text', () {
      final keys = expectedTextKeys(caseAfter((_) {}));
      expect(
        keys.required,
        containsAll([
          'handbook.strips.title',
          'handbook.strips.body',
          'handbook.silence.title',
          'handbook.silence.body',
        ]),
      );
      expect(keys.allows('handbook.radio.title'), isFalse);
    });

    test('an id twice, and a condition that points to nothing', () {
      expect(problemsAfter((j) => setAt(j, 'handbookPages[1].id', 'strips')), [
        'small_case.json: handbookPages[1].id is "strips", but this id is '
            'already used at handbookPages[0].id',
      ]);
      expect(
        problemsAfter(
          (j) => setAt(j, 'handbookPages[1].opensWhen', {'hasCard': 'C99'}),
        ),
        [
          'small_case.json: handbookPages[1].opensWhen.hasCard names "C99", '
              'but there is no such card',
        ],
      );
    });

    test('the handbook is not a thing to get', () {
      expect(
        readErrorAfter(
          (j) => setAt(j, '${hotspotOf('story')}.gives', [
            {'kind': 'equipment', 'id': 'handbook'},
          ]),
        ),
        contains('gives[0].id is "handbook", but must be one of: emf'),
      );
    });
  });

  group('4. a table reply of its own:', () {
    test('JSON there and back', () {
      const json = {
        'pair': ['C2', 'C3'],
        'result': 'ownLine',
        'line': 'look_at_the_date',
      };
      final note = PairNote.read(node(json));
      expect(note.result, PairResult.ownLine);
      expect(note.toJson(), json);
    });

    test('it must name its line', () {
      expect(problemsAfter((j) => setAt(j, 'pairNotes[3].line', null)), [
        'small_case.json: pairNotes[3].line is missing: a pair note with '
            'the result ownLine must name its line',
      ]);
      // The other results may be without a line.
      expect(valueAt(smallCaseJson(), 'pairNotes[0].line'), isNull);
    });

    test('an unknown result names all four', () {
      expect(
        readErrorAfter((j) => setAt(j, 'pairNotes[3].result', 'newLine')),
        'small_case.json: pairNotes[3].result is "newLine", but must be '
        'one of: knownAlready, seemsToFit, toLantern, ownLine',
      );
    });
  });

  group('5. free lines:', () {
    final c = caseAfter((_) {});
    final keys = expectedTextKeys(c);

    test('a say effect needs its line', () {
      expect(keys.required, contains('lines.a_cold_room'));
      final without = keys.required.difference({'lines.a_cold_room'});
      expect(findTextProblems(c, without, file: 't.json').map((p) => '$p'), [
        't.json: lines.a_cold_room is missing: a say effect names the '
            'line "a_cold_room"',
      ]);
      expect(findTextProblems(c, keys.required, file: 't.json'), isEmpty);
    });

    test('a line that no effect names is a problem', () {
      expect(keys.allows('lines.nobody_says_this'), isFalse);
      expect(
        findTextProblems(c, {
          ...keys.required,
          'lines.nobody_says_this',
        }, file: 't.json').map((p) => '$p'),
        [
          't.json: lines.nobody_says_this is a free line, but no say '
              'effect names it',
        ],
      );
    });

    test('the text check also names every other key that is wrong', () {
      expect(
        findTextProblems(c, {
          ...keys.required.difference({'case.title'}),
          'cards.C99.title',
        }, file: 't.json').map((p) => '$p'),
        [
          't.json: case.title is missing',
          't.json: cards.C99.title is not a text key of this case',
        ],
      );
    });

    test('the value of say is an id', () {
      expect(
        errorOf(() => Effect.read(node({'say': 'two words'}))),
        'f.json: say is not a valid id: "two words"',
      );
    });
  });

  group('6. the radio limit:', () {
    test('a whole number of 1 or more', () {
      expect(caseAfter((_) {}).voices.first.askLimit, 3);
      expect(caseAfter((j) => setAt(j, 'voices[0].askLimit', 1)), isNotNull);
      expect(
        readErrorAfter((j) => setAt(j, 'voices[0].askLimit', 0)),
        'small_case.json: voices[0].askLimit is 0, but must be at least 1',
      );
      expect(
        readErrorAfter((j) => setAt(j, 'voices[0].askLimit', 2.5)),
        'small_case.json: voices[0].askLimit must be a whole number, but '
        'is a number with a fraction',
      );
    });

    test('the rest line is required only with a limit', () {
      expect(
        expectedTextKeys(caseAfter((_) {})).required,
        contains('voices.R1.rest'),
      );
      final without = expectedTextKeys(
        caseAfter((j) => setAt(j, 'voices[0].askLimit', null)),
      );
      expect(without.allows('voices.R1.rest'), isFalse);
      expect(without.allows('voices.R2.rest'), isFalse);
    });

    test('a station has no limit', () {
      expect(problemsAfter((j) => setAt(j, 'voices[1].askLimit', 3)), [
        'small_case.json: voices[1].askLimit is given, but a station '
            'answers no questions',
      ]);
    });
  });

  group('7. a goal about the Farewell:', () {
    test('it names nothing', () {
      expect(valueAt(smallCaseJson(), 'goals[7].about'), 'farewell');
      expect(problemsAfter((j) => setAt(j, 'goals[7].aboutId', 'B1')), [
        'small_case.json: goals[7].aboutId is "B1", but a goal about the '
            'Farewell names nothing',
      ]);
    });

    test('the case must have a Farewell', () {
      final problems = problemsAfter((j) {
        j.remove('farewell');
        j.remove('ghosts');
        (j['goals'] as List<Object?>).removeAt(4);
      });
      expect(
        problems,
        contains(
          'small_case.json: goals[6].about is farewell, but the case has '
          'no Farewell',
        ),
      );
    });

    test('its line is required, its hints may be there', () {
      final keys = expectedTextKeys(caseAfter((_) {}));
      expect(keys.required, contains('goals.G_farewell.line'));
      expect(keys.optional, contains('goals.G_farewell.hint1'));
      expect(keys.required, contains('goals.G_strip.hint1'));
      expect(keys.allows('goals.G_goodbye.hint1'), isFalse);
    });
  });

  group('8. farewellDone:', () {
    test('it is true when the Farewell is over, and stays so', () {
      final facts = Facts();
      expect(const FarewellDone().holds(facts), isFalse);
      facts.farewellStep = 9;
      expect(const FarewellDone().holds(facts), isFalse);
      facts.farewellDone = true;
      expect(const FarewellDone().holds(facts), isTrue);
    });

    test('only true can be asked: there is no NOT', () {
      expect(
        errorOf(() => Cond.read(node({'farewellDone': false}))),
        'f.json: farewellDone must be true',
      );
      expect(
        errorOf(() => Cond.read(node({'farewellDone': 1}))),
        'f.json: farewellDone must be true or false, but is a whole number',
      );
    });

    test('farewellStep n: step n has been reached', () {
      final facts = Facts()..farewellStep = 2;
      expect(const FarewellStep(2).holds(facts), isTrue);
      expect(const FarewellStep(3).holds(facts), isFalse);
    });

    test('both need a case with a Farewell', () {
      final problems = problemsAfter((j) {
        j.remove('farewell');
        j.remove('ghosts');
      });
      expect(
        problems,
        containsAll([
          'small_case.json: goals[4].doneWhen.farewellStep is asked, but '
              'the case has no Farewell',
          'small_case.json: goals[7].doneWhen.farewellDone is asked, but '
              'the case has no Farewell',
        ]),
      );
    });
  });

  group('9. an optional goal:', () {
    test('JSON there and back, and false is left out', () {
      const json = {
        'id': 'G7b',
        'activeWhen': always,
        'doneWhen': {'hasFinding': 'F2'},
        'about': 'finding',
        'aboutId': 'F2',
        'optional': true,
      };
      final goal = Goal.read(node(json));
      expect(goal.optional, isTrue);
      expect(goal.toJson(), json);
      final must = Goal.read(node({...json}..remove('optional')));
      expect(must.optional, isFalse);
      expect(must.toJson().containsKey('optional'), isFalse);
      expect(
        errorOf(() => Goal.read(node({...json, 'optional': 'yes'}))),
        'f.json: optional must be true or false, but is a string',
      );
    });
  });

  group('10. findingsAtLeast:', () {
    test('it counts the findings of the player', () {
      final facts = Facts();
      expect(const FindingsAtLeast(1).holds(facts), isFalse);
      facts.findingsCount = 1;
      expect(const FindingsAtLeast(1).holds(facts), isTrue);
      expect(const FindingsAtLeast(2).holds(facts), isFalse);
    });

    test('a whole number of 1 or more', () {
      expect(
        errorOf(() => Cond.read(node({'findingsAtLeast': 0}))),
        'f.json: findingsAtLeast is 0, but must be at least 1',
      );
      expect(
        errorOf(() => Cond.read(node({'findingsAtLeast': 'F1'}))),
        'f.json: findingsAtLeast must be a whole number, but is a string',
      );
    });

    test('not more than the case has', () {
      expect(caseAfter((_) {}).findings, hasLength(3));
      expect(
        problemsAfter(
          (j) => setAt(j, 'goals[7].activeWhen', {'findingsAtLeast': 3}),
        ),
        isEmpty,
      );
      expect(
        problemsAfter(
          (j) => setAt(j, 'goals[7].activeWhen', {'findingsAtLeast': 4}),
        ),
        [
          'small_case.json: goals[7].activeWhen.findingsAtLeast is 4, but '
              'the case has only 3 findings',
        ],
      );
    });
  });

  group('11. fields that a case may not have:', () {
    test('a ghost without beats, in a case that shows none', () {
      final quiet = caseAfter((j) {
        setAt(j, 'ghosts[0].beats', 0);
        j.remove('showBeats');
      });
      expect(quiet.ghosts.single.beats, 0);
      expect(quiet.toJson()['ghosts'], [containsPair('beats', 0)]);
      expect(
        findLinkProblems(quiet, file: smallCaseFile).map((p) => '$p'),
        isEmpty,
      );
      expect(problemsAfter((j) => setAt(j, 'ghosts[0].beats', 0)), [
        'small_case.json: ghosts[0].beats is 0, but showBeats is true: a '
            'ghost without beats is for a case that shows none',
      ]);
      expect(
        readErrorAfter((j) => setAt(j, 'ghosts[0].beats', -1)),
        'small_case.json: ghosts[0].beats is -1, but must be 0 or more',
      );
      expect(
        readErrorAfter((j) => setAt(j, 'ghosts[0].beats', null)),
        'small_case.json: ghosts[0].beats is missing',
      );
    });

    test('chapter 0 is only for the tutorial', () {
      final tutorial = caseAfter((j) {
        j['kind'] = 'tutorial';
        j['chapter'] = 0;
      });
      expect(tutorial.chapter, 0);
      expect(tutorial.toJson()['chapter'], 0);
      expect(
        readErrorAfter((j) => j['chapter'] = 0),
        'small_case.json: chapter is 0, but only a case of kind tutorial '
        'may be in no chapter',
      );
      expect(
        readErrorAfter((j) => j['chapter'] = -1),
        'small_case.json: chapter is -1, but must be 0 or more',
      );
      // The tutorial may also say a chapter.
      expect(caseAfter((j) => j['kind'] = 'tutorial').chapter, 1);
    });

    test('the closing bonus is 0 if it is missing, and 0 is left out', () {
      expect(caseAfter((_) {}).closingBonus, 40);
      final without = caseAfter((j) => j.remove('closingBonus'));
      expect(without.closingBonus, 0);
      expect(without.toJson().containsKey('closingBonus'), isFalse);
      final zero = caseAfter((j) => j['closingBonus'] = 0);
      expect(zero, without);
      expect(
        readErrorAfter((j) => j['closingBonus'] = 'x'),
        'small_case.json: closingBonus must be a whole number, but is a '
        'string',
      );
    });
  });

  group('12. a card with more than one time:', () {
    const card = {'id': 'C0', 'kind': 'paper', 'proof': 'thing', 'group': 1};
    const first = {'day': '2005-10-03'};
    const second = {'day': '1968-06-28', 'hour': 17};

    test('none, one object, or a list', () {
      expect(EvidenceCard.read(node(card)).when, isEmpty);
      final one = EvidenceCard.read(node({...card, 'when': first}));
      expect(one.when, const [When('2005-10-03')]);
      expect(one.toJson(), {...card, 'when': first});
      final json = {
        ...card,
        'when': [first, second],
      };
      final two = EvidenceCard.read(node(json));
      expect(two.when, const [
        When('2005-10-03'),
        When('1968-06-28', hour: 17),
      ]);
      expect(two.toJson(), json);
      expect(EvidenceCard.read(node(two.toJson())), two);
      expect(() => two.when.add(const When('x')), throwsUnsupportedError);
    });

    test('a list of one is written as the object, an empty list is left '
        'out', () {
      final one = EvidenceCard.read(
        node({
          ...card,
          'when': [first],
        }),
      );
      expect(one.toJson(), {...card, 'when': first});
      final none = EvidenceCard.read(node({...card, 'when': <Object?>[]}));
      expect(none.toJson(), card);
    });

    test('an error names the place in the list', () {
      expect(
        errorOf(
          () => EvidenceCard.read(
            node({
              ...card,
              'when': [
                first,
                {'hour': 5},
              ],
            }),
          ),
        ),
        'f.json: when[1].day is missing',
      );
      expect(
        errorOf(() => EvidenceCard.read(node({...card, 'when': 'Friday'}))),
        'f.json: when must be an object, but is a string',
      );
    });
  });

  group('13. the unit of the dial:', () {
    Map<String, Object?> piece(String key, int value) => {
      'id': 1,
      'dial': 50,
      'leftEnd': 0,
      'rightEnd': 0,
      key: value,
    };

    test('0 to 100 for the place and for both ends', () {
      expect(VoicePiece.dialMax, 100);
      for (final key in ['dial', 'leftEnd', 'rightEnd']) {
        expect(VoicePiece.read(node(piece(key, 0))).toJson()[key], 0);
        expect(VoicePiece.read(node(piece(key, 100))).toJson()[key], 100);
        expect(
          errorOf(() => VoicePiece.read(node(piece(key, 101)))),
          'f.json: $key is 101, but must be from 0 to 100',
        );
        expect(
          errorOf(() => VoicePiece.read(node(piece(key, -1)))),
          'f.json: $key is -1, but must be from 0 to 100',
        );
      }
    });

    test('in a case the error names the piece', () {
      expect(
        readErrorAfter((j) => setAt(j, 'voices[0].pieces[1].dial', 655)),
        'small_case.json: voices[0].pieces[1].dial is 655, but must be '
        'from 0 to 100',
      );
    });
  });

  group('14. the light of one room:', () {
    test('its own mood, or that of the case', () {
      final c = caseAfter((_) {});
      expect(c.mood, Mood.night);
      expect(c.rooms[0].mood, isNull);
      expect(c.rooms[1].mood, Mood.morning);
      expect(c.rooms[0].toJson().containsKey('mood'), isFalse);
      expect(c.rooms[1].toJson()['mood'], 'morning');
      expect(
        readErrorAfter((j) => setAt(j, 'rooms[1].mood', 'early_night')),
        'small_case.json: rooms[1].mood is "early_night", but must be one '
        'of: evening, night, morning',
      );
    });
  });

  test('a letter is one sheet: its wave has no limit of questions', () {
    final letter = Letter.read(
      node({
        'id': 'l001',
        'wave': {
          'id': 'w',
          'isStation': true,
          'pieces': [
            {'id': 1, 'dial': 40, 'leftEnd': 0, 'rightEnd': 0},
          ],
          'order': [1],
          'askLimit': 2,
          'activeWhen': always,
        },
        'answers': ['a', 'b'],
        'right': 'a',
      }),
    );
    expect(findLetterProblems(letter, file: 'l001.json').map((p) => '$p'), [
      'l001.json: wave.askLimit is given, but a letter has no questions',
    ]);
  });
}
