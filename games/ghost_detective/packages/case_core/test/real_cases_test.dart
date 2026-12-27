/// The two cases that are written as real data files (task F-08): the
/// Ferry House of 02, section 7.7, and the tutorial of 06, Part 1. They are
/// the first test of the data model with a whole case.
///
/// What the design needs and the model cannot hold is listed in
/// `docs/evidence/F-08_findings.md`. What was invented is listed in
/// `docs/evidence/F-08_invented.md`. Task F-08b closed most of these gaps;
/// `docs/evidence/F-08b_closed_gaps.md` says which forms the two files use
/// now, and what is still a workaround.
library;

import 'dart:convert';
import 'dart:io';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

String fixture(String name) => File('test/fixtures/$name').readAsStringSync();

CaseFile readCase(String name) =>
    CaseFile.parse(fixture('$name.json'), file: '$name.json');

Map<String, String> readText(String name) =>
    (jsonDecode(fixture('$name.text.json')) as Map<String, Object?>)
        .cast<String, String>();

/// The cards of the design. A strip with hum is not one of them: it is an
/// entry of its own in the file, but in the design it is only the back of
/// the clean strip (03, section 5.6). A paper card that a UV photo replaces
/// (Ferry House: C6 and V2) is a card of the design.
List<EvidenceCard> designCards(CaseFile c) {
  final replaced = {for (final card in c.cards) ?card.replaces};
  return [
    for (final card in c.cards)
      if (!replaced.contains(card.id) || card.kind != CardKind.strip) card,
  ];
}

/// The kinds of proof of a card or a finding. A finding counts for every
/// kind it was made from (02, section 7.4).
Set<ProofKind> kindsOf(CaseFile c, String id) {
  for (final card in c.cards) {
    if (card.id == id) return {card.proof};
  }
  final finding = c.findings.singleWhere((f) => f.id == id);
  final first = finding.pairs.first;
  return {...kindsOf(c, first.a), ...kindsOf(c, first.b)};
}

/// The answers that the two proofs leave open (03, section 5.9).
Set<String> openAnswers(Pane pane, String a, String b) => {
  for (final answer in pane.answers)
    if (!pane.crossOuts.any(
      (x) => x.answer == answer.id && x.needs.every((n) => n == a || n == b),
    ))
      answer.id,
};

/// Every valid pair of [pane], counted over all pairs of cards and
/// findings, as `a+b` with the ids in the order of the alphabet.
Set<String> countedValidPairs(CaseFile c, Pane pane) {
  final proofs = [
    for (final card in c.cards) card.id,
    for (final finding in c.findings) finding.id,
  ];
  final valid = <String>{};
  for (var i = 0; i < proofs.length; i++) {
    for (var j = i + 1; j < proofs.length; j++) {
      final a = proofs[i], b = proofs[j];
      final open = openAnswers(pane, a, b);
      final kinds = {...kindsOf(c, a), ...kindsOf(c, b)};
      if (open.length == 1 && open.single == pane.right && kinds.length >= 2) {
        valid.add(pairName(a, b));
      }
    }
  }
  return valid;
}

String pairName(String a, String b) => a.compareTo(b) < 0 ? '$a+$b' : '$b+$a';

Set<String> writtenValidPairs(Pane pane) => {
  for (final pair in pane.validPairs) pairName(pair.a, pair.b),
};

int todoCount(Map<String, String> text) =>
    text.values.where((line) => line.startsWith('TODO:')).length;

/// The checks that both files must pass.
void sharedChecks(String name, {required int todos}) {
  test('reads without an error', () {
    expect(readCase(name).format, CaseFile.currentFormat);
  });

  test('has no link problem', () {
    final problems = findLinkProblems(readCase(name), file: '$name.json');
    expect([for (final p in problems) p.toString()], isEmpty);
  });

  test('JSON there and back is equal', () {
    final c = readCase(name);
    // The file has nothing that toJson leaves out, and nothing more.
    expect(c.toJson(), jsonDecode(fixture('$name.json')));
    expect(CaseFile.parse(jsonEncode(c.toJson()), file: '$name.json'), c);
  });

  test('the text file has every required key and no unknown key', () {
    final keys = expectedTextKeys(readCase(name));
    final text = readText(name);
    expect(keys.required.difference(text.keys.toSet()), isEmpty);
    expect(text.keys.where((key) => !keys.allows(key)), isEmpty);
    expect(text.values.where((line) => line.trim().isEmpty), isEmpty);
    expect(
      findTextProblems(readCase(name), text.keys, file: '$name.text.json'),
      isEmpty,
    );
  });

  test('the text file has $todos placeholders', () {
    expect(todoCount(readText(name)), todos);
  });

  test('the valid pairs of every pane follow from its cross-outs', () {
    final c = readCase(name);
    for (final pane in c.panes) {
      expect(
        countedValidPairs(c, pane),
        writtenValidPairs(pane),
        reason: pane.id,
      );
    }
  });

  test('a first proof is in a valid pair, a natural pair is not twice', () {
    final c = readCase(name);
    for (final pane in c.panes) {
      final first = pane.firstProof;
      if (first != null) {
        expect(pane.validPairs.every((pair) => pair.has(first)), isTrue);
      }
      final seen = <String>{};
      for (final natural in pane.natural) {
        expect(seen.add(pairName(natural.pair.a, natural.pair.b)), isTrue);
      }
    }
  });
}

void main() {
  group('the Ferry House (02, section 7.7):', () {
    const name = 'ferry_house';
    sharedChecks(name, todos: 46);

    test('it is a test case, never released content', () {
      final c = readCase(name);
      expect(c.id, 'ferry_house');
      expect(ContentIdKind.of(c.id), isNull);
    });

    test('2 rooms, 16 cards of the design and the hum strip', () {
      final c = readCase(name);
      expect(c.rooms, hasLength(2));
      expect(c.people.map((p) => p.id), ['ivo', 'nell', 'tobin']);
      expect(c.cards, hasLength(17));
      expect(designCards(c), hasLength(16));
      // The clean strip of the lamp replaces the strip with hum.
      final lamp = c.cards.singleWhere((card) => card.id == 'M2');
      expect(lamp.replaces, 'M2h');
      final source = c.emf.singleWhere((s) => s.card == 'M2');
      expect(source.humCard, 'M2h');
      expect(source.height, 4);
      expect(source.humHeight, 5);
      expect(source.feeling, Feeling.guilt);
      // The photo of the log replaces the paper card.
      expect(c.cards.singleWhere((card) => card.id == 'V2').replaces, 'C6');
    });

    test('groups of 8, 5 and 2 cards, and the call (CR11)', () {
      final c = readCase(name);
      int inGroup(int group) =>
          designCards(c).where((card) => card.group == group).length;
      expect([inGroup(0), inGroup(1), inGroup(2), inGroup(3)], [1, 8, 5, 2]);
      expect(c.cards.where((card) => card.startsKnown).single.id, 'C0');
    });

    test('4 findings: one with both stamps, one clean main conflict', () {
      final c = readCase(name);
      expect(
        {
          for (final f in c.findings)
            f.id:
                '${pairName(f.pairs.single.a, f.pairs.single.b)} '
                '${f.stamp.name}',
        },
        {
          'F1': 'C4+M4 both',
          'F2': 'C1+M2 match',
          'F3': 'C5+V1 match',
          'F4': 'V2+W3 conflict',
        },
      );
      expect(c.findings.where((f) => f.mainConflict).single.id, 'F4');
      expect(c.pairNotes, hasLength(11));
      // "Look at the days" is a line of its own, not "known already".
      expect(
        c.pairNotes.where((n) => n.result == PairResult.ownLine).single.line,
        'look_at_days',
      );
    });

    test('the office opens after the first finding, whichever', () {
      final c = readCase(name);
      expect(c.rooms[1].opensWhen, const FindingsAtLeast(1));
      final door = c.rooms[0].hotspots.singleWhere(
        (h) => h.kind == HotspotKind.door,
      );
      expect(door.needs, const FindingsAtLeast(1));
    });

    test('7 lantern lines of 02 are lines of a pair of proofs', () {
      final c = readCase(name);
      final text = readText(name);
      // The pairs of the tables of 02, 7.7, in the order of 02. The other
      // two of the nine (W2 + W3, C0 + C1) get the standard line for one
      // kind of proof.
      const offered = {
        'P1': [
          ['C1', 'M2'],
          ['C5', 'M5'],
          ['C2', 'W1'],
          ['C1', 'V2'],
        ],
        'P2': [
          ['C9', 'V1'],
          ['W2', 'C1'],
        ],
        'P3': [
          ['W3', 'V2'],
        ],
      };
      final keys = {
        for (final pane in offered.entries)
          for (final pair in pane.value)
            pairLineKey(c, pane.key, pair[0], pair[1])!,
      };
      expect(text.keys.where((k) => k.contains('.pairs.')).toSet(), keys);
      expect(keys, hasLength(7));
      expect(
        text['panes.P1.pairs.C1_V2'],
        startsWith('Ivo locked up on Friday.'),
      );
      // No line of one card says what is true only with its partner.
      expect(text.keys.where((k) => k.contains('.notes.')), [
        'panes.P1.notes.F2',
      ]);
    });

    test('3 panes with the right answers and the valid pairs', () {
      final c = readCase(name);
      expect(c.panes.map((p) => p.id), ['P1', 'P2', 'P3']);
      expect(c.panes.map((p) => p.right), ['nell', 'c', 'b']);
      expect(c.panes.every((p) => p.answers.length == 3), isTrue);
      expect(writtenValidPairs(c.panes[0]), {
        'C8+M4',
        'M4+V2',
        'C8+F1',
        'F1+V2',
      });
      expect(writtenValidPairs(c.panes[1]), {'C9+W2', 'V1+W2', 'F3+W2'});
      expect(writtenValidPairs(c.panes[2]), {
        'M2+V2',
        'F4+M2',
        'F2+V2',
        'F2+F4',
      });
    });

    test('the lantern replies of 02 to the offered proofs', () {
      final c = readCase(name);
      // Pane 1.
      expect(openAnswers(c.panes[0], 'C1', 'M2'), {'ivo', 'nell', 'tobin'});
      expect(openAnswers(c.panes[0], 'C5', 'M5'), {'ivo', 'nell', 'tobin'});
      expect(openAnswers(c.panes[0], 'C2', 'W1'), {'ivo', 'nell', 'tobin'});
      expect(openAnswers(c.panes[0], 'C1', 'V2'), {'nell', 'tobin'});
      // Pane 2. V1 crosses out b only together with W2.
      expect(openAnswers(c.panes[1], 'C9', 'V1'), {'a', 'c'});
      expect(openAnswers(c.panes[1], 'W2', 'C1'), {'b', 'c'});
      expect(kindsOf(c, 'W2').union(kindsOf(c, 'W3')), {ProofKind.radio});
      // Pane 3.
      expect(openAnswers(c.panes[2], 'W3', 'V2'), {'b', 'c'});
      expect(kindsOf(c, 'C0').union(kindsOf(c, 'C1')), {ProofKind.thing});
    });

    test('each tool has a pane that it alone can light (CR5)', () {
      final c = readCase(name);
      int without(Pane pane, ProofKind kind) => pane.validPairs
          .where(
            (pair) =>
                !kindsOf(c, pair.a).contains(kind) &&
                !kindsOf(c, pair.b).contains(kind),
          )
          .length;
      // The table of 02, 7.7: valid pairs left without EMF, UV, radio.
      expect(
        [
          for (final pane in c.panes)
            [
              without(pane, ProofKind.meter),
              without(pane, ProofKind.light),
              without(pane, ProofKind.radio),
            ],
        ],
        [
          [0, 2, 4],
          [3, 1, 0],
          [0, 0, 2],
        ],
      );
    });

    test('the ghost, its false belief and the answers of the radio', () {
      final c = readCase(name);
      final ghost = c.ghosts.single;
      expect(ghost.personId, 'nell');
      expect(ghost.falseBeliefCard, 'W3');
      // Two answers and more give W3: the duty sheet or the log.
      expect(
        c.answers.where((a) => a.card == 'W3').map((a) => a.about).toSet(),
        {'C1', 'C6', 'V2'},
      );
      expect(c.answers.singleWhere((a) => a.card == 'W2').about, 'M2');
      expect(c.askingOpens, const PaneLit('P1'));
      // The case shows no beats (02, 7.7), so the ghost has none.
      expect(c.showBeats, isFalse);
      expect(ghost.beats, 0);
      expect(c.voices.single.pieces, hasLength(3));
    });

    test('the Farewell has 3 things to set and 2 beliefs', () {
      final farewell = readCase(name).farewell!;
      expect(farewell.setup.map((s) => s.right), [
        'light_off',
        'log_open',
        'glove_by_lamp',
      ]);
      expect(
        [for (final b in farewell.beliefs) b.rightCards],
        [
          ['F3'],
          ['V2'],
        ],
      );
      expect(farewell.beliefs.last.showWith, ShowWith.uv);
    });
  });

  group('the tutorial (06, Part 1):', () {
    const name = 'quiet_clerk';
    sharedChecks(name, todos: 7);

    test('the id is the tutorial id of 03, section 2.2', () {
      final c = readCase(name);
      expect(c.id, 't00');
      expect(ContentIdKind.of(c.id), ContentIdKind.tutorial);
      expect(c.kind, CaseKind.tutorial);
      expect(c.minutes, 18);
      // The tutorial is in no chapter (03, section 5.13).
      expect(c.chapter, 0);
      expect(c.mood, Mood.evening);
      // R3 is "early night" (06, 1.4).
      expect(c.rooms.map((r) => r.mood), [null, null, Mood.night]);
      expect(c.mainTools, [ToolId.emf, ToolId.uv, ToolId.radio]);
    });

    test('the size of the case sheet (06, 1.1)', () {
      final c = readCase(name);
      expect(c.rooms.map((r) => r.id), ['R1', 'R2', 'R3']);
      expect([for (final r in c.rooms) r.hotspots.length], [8, 8, 5]);
      expect([for (final r in c.rooms) ...r.hotspots].map((h) => h.id), [
        for (var n = 1; n <= 21; n++) 'H$n',
      ]);
      // K5 has no entry of its own: its only content is the puzzle.
      expect(c.closeUps.map((k) => k.id), ['K1', 'K2', 'K3', 'K4']);
      expect(c.items.map((i) => i.id), ['I1', 'I2', 'I3', 'I4']);
      expect(c.cards, hasLength(13));
      expect(designCards(c), hasLength(12));
      expect(c.puzzles, hasLength(2));
      expect(c.findings, hasLength(3));
      expect(c.panes, hasLength(3));
      expect(c.farewell!.beliefs, hasLength(2));
      expect(c.farewell!.choices, isEmpty);
      expect(c.goals, hasLength(17));
    });

    test('the places of the hotspots are those of 06, in percent', () {
      final c = readCase(name);
      const places = {
        'H1': [40, 52],
        'H2': [22, 45],
        'H3': [52, 70],
        'H4': [68, 38],
        'H5': [80, 55],
        'H6': [54, 22],
        'H7': [30, 28],
        'H8': [90, 45],
        'H9': [45, 68],
        'H10': [62, 62],
        'H11': [24, 40],
        'H12': [36, 24],
        'H13': [30, 80],
        'H14': [72, 80],
        'H15': [82, 35],
        'H16': [92, 50],
        'H17': [48, 62],
        'H18': [32, 45],
        'H19': [20, 60],
        'H20': [60, 25],
        'H21': [76, 35],
      };
      for (final room in c.rooms) {
        for (final h in room.hotspots) {
          final middle = [
            ((h.area.x + h.area.w / 2) * 100 / 2400).round(),
            ((h.area.y + h.area.h / 2) * 100 / 1080).round(),
          ];
          expect(middle, places[h.id], reason: h.id);
          expect(h.area.w >= 150 && h.area.h >= 150, isTrue, reason: h.id);
        }
      }
    });

    test('card groups of 2, 5, 2, 2 and 1 (CR11)', () {
      final c = readCase(name);
      expect(
        [
          for (var group = 1; group <= 5; group++)
            designCards(c).where((card) => card.group == group).length,
        ],
        [2, 5, 2, 2, 1],
      );
    });

    test('the rooms open as 06, 1.4 says', () {
      final c = readCase(name);
      expect(c.startRoom, 'R1');
      expect(c.rooms[0].opensWhen, const Always());
      expect(c.rooms[1].opensWhen, const CardStamped('M1'));
      expect(c.rooms[2].opensWhen, const PaneLit('P2'));
    });

    test('the meter sources of 06, 1.8', () {
      final c = readCase(name);
      expect(
        {
          for (final s in c.emf)
            s.card: [s.height, s.humHeight, s.feeling?.name, s.humCircuit],
        },
        {
          'M1': [3, 5, 'longing', 'front'],
          'M3': [4, null, 'longing', null],
          'M2': [0, null, null, null],
          'M4': [0, 1, null, 'front'],
        },
      );
      expect(c.ghosts.single.beats, 2);
      expect(stripTruth(c, 'M1')!.beats, 2);
      expect(stripTruth(c, 'M1h')!.hum, isTrue);
      expect(stripTruth(c, 'M2')!.feeling, isNull);
    });

    test('the radio: two pieces, and only the sign gives a card', () {
      final c = readCase(name);
      final voice = c.voices.single;
      expect(voice.rooms, ['R2']);
      expect(voice.pieces.map((p) => p.dial), [34, 71]);
      expect(voice.order, [1, 2]);
      expect(c.ghosts.single.falseBeliefCard, voice.card);
      expect(c.answers.every((a) => a.question == Question.whose), isTrue);
      expect(c.answers.where((a) => a.card != null).single.about, 'M3');
      expect(c.answers, hasLength(12));
      // It answers 3 questions, then it needs a rest (06, 1.10).
      expect(voice.askLimit, 3);
      expect(
        readText(name)['voices.W1v.rest'],
        '...enough... I am not used to this...',
      );
    });

    test('the letter C0 names two times (06, 1.7)', () {
      final c = readCase(name);
      expect(c.cards.first.when, const [When('2005-10-03'), When('1968-06')]);
      expect(c.cards.where((card) => card.when.length > 1), hasLength(1));
    });

    test('7 handbook pages, two of them open later (06, 1.21)', () {
      final c = readCase(name);
      final text = readText(name);
      expect(c.handbookPages.map((p) => p.id), [
        'house_hum',
        'longing',
        'beats',
        'silence',
        'fresh_and_old',
        'voice',
        'table',
      ]);
      expect(
        {
          for (final page in c.handbookPages)
            if (page.opensWhen is! Always) page.id: page.opensWhen,
        },
        {
          'house_hum': const HasCard('M1h'),
          'silence': const AnyOf([HasCard('M2'), HasCard('M4')]),
        },
      );
      // The triggers open the journal at these two pages at the same time.
      for (final page in ['house_hum', 'silence']) {
        final trigger = c.triggers.singleWhere(
          (t) => t.effects.contains(OpenHandbook(page)),
        );
        expect(
          trigger.when,
          c.handbookPages.singleWhere((p) => p.id == page).opensWhen,
        );
      }
      expect(text['handbook.silence.body'], contains('\n'));
    });

    test('the free lines, and the line of the folded pair', () {
      final c = readCase(name);
      final text = readText(name);
      expect(
        {
          for (final t in c.triggers)
            for (final e in t.effects)
              if (e is Say) e.line: t.when,
        },
        {
          'silence_answers': const FarewellDone(),
          'alma_note': const FarewellDone(),
        },
      );
      expect(text['lines.silence_answers'], 'Silence is also an answer.');
      // W1 + V1 fold into F3 in pane 2 (06, 1.17).
      expect(pairLineKey(c, 'P2', 'W1', 'V1'), 'panes.P2.pairs.V1_W1');
      expect(text['panes.P2.pairs.V1_W1'], startsWith('They did not forget.'));
    });

    test('the two puzzles and what they give', () {
      final c = readCase(name);
      final bill = c.puzzles[0], cupboard = c.puzzles[1];
      expect(bill.type, PuzzleType.tornThing);
      expect(bill.gives.single.id, 'C3');
      expect(c.items.singleWhere((i) => i.opensPuzzle == bill.id).id, 'I2');
      expect(cupboard.type, PuzzleType.numberLock);
      expect(cupboard.solutions, [
        [4, 9, 2],
      ]);
      expect(cupboard.clueHotspots, ['H6']);
      expect(cupboard.gives.single.equipment, Equipment.radio);
    });

    test('3 findings, and the table replies of 06, 1.13', () {
      final c = readCase(name);
      expect(c.findings.map((f) => f.stamp), [
        StampRule.match,
        StampRule.match,
        StampRule.conflict,
      ]);
      expect(c.findings[2].pairs, hasLength(2));
      expect(c.findings[2].mainConflict, isTrue);
      expect(c.pairNotes, hasLength(46));
      // 9 go to the lantern, 11 are known, 1 seems to fit, 25 say a line
      // of their own.
      expect(
        [
          for (final result in PairResult.values)
            c.pairNotes.where((n) => n.result == result).length,
        ],
        [11, 1, 9, 25],
      );
      // No pair is listed twice, and no finding pair has a note.
      final seen = <String>{};
      for (final note in c.pairNotes) {
        expect(seen.add(pairName(note.pair.a, note.pair.b)), isTrue);
      }
      for (final finding in c.findings) {
        for (final pair in finding.pairs) {
          expect(seen.contains(pairName(pair.a, pair.b)), isFalse);
        }
      }
      // All valid pairs of all panes get "Take these two to the lantern".
      final toLantern = {
        for (final note in c.pairNotes)
          if (note.result == PairResult.toLantern)
            pairName(note.pair.a, note.pair.b),
      };
      expect(toLantern, {
        for (final pane in c.panes) ...writtenValidPairs(pane),
      });
    });

    test('3 panes with 3 valid pairs each', () {
      final c = readCase(name);
      expect(c.panes.map((p) => p.right), ['ambrose', 'c', 'a']);
      expect(c.panes[0].firstProof, 'M2');
      expect(writtenValidPairs(c.panes[0]), {'C2+M2', 'M2+V1', 'F2+M2'});
      expect(writtenValidPairs(c.panes[1]), {'V1+W2', 'F2+W2', 'F3+W2'});
      expect(writtenValidPairs(c.panes[2]), {'V2+W1', 'V2+W2', 'F3+V2'});
      // The natural pairs of 06, 1.17 that are refused.
      expect(kindsOf(c, 'M2').union(kindsOf(c, 'M4')), {ProofKind.meter});
      expect(openAnswers(c.panes[1], 'F2', 'F3'), {'b', 'c'});
      expect(openAnswers(c.panes[1], 'F3', 'C3'), {'b', 'c'});
      expect(openAnswers(c.panes[2], 'V2', 'M3'), {'a', 'c'});
      expect(openAnswers(c.panes[2], 'V2', 'F2'), {'a', 'c'});
    });

    test('17 goals: a line of at most 45 signs, hints of at most 90', () {
      final c = readCase(name);
      final text = readText(name);
      expect(c.goals.map((g) => g.id), [
        for (var n = 1; n <= 7; n++) 'G$n',
        'G7b',
        for (var n = 8; n <= 16; n++) 'G$n',
      ]);
      for (final goal in c.goals) {
        expect(text['goals.${goal.id}.line']!.length, lessThanOrEqualTo(45));
      }
      // G7b is an open question, not a must. The goal line shows G8.
      expect(c.goals.where((g) => g.optional).single.id, 'G7b');
      expect(c.goals[7].activeWhen, c.goals[8].activeWhen);
      // G16 is about the whole Farewell, so both beliefs give their hints.
      final last = c.goals.last;
      expect(last.about, GoalFor.farewell);
      expect(last.aboutId, isNull);
      expect(last.doneWhen, const FarewellDone());
      expect(text.keys.where((k) => k.startsWith('goals.G16.')), [
        'goals.G16.line',
      ]);
      for (final entry in text.entries) {
        if (RegExp(r'\.hint[123]$').hasMatch(entry.key)) {
          expect(entry.value.length, lessThanOrEqualTo(90), reason: entry.key);
        }
      }
    });

    test('the Farewell: 3 things to set, 2 beliefs, the candle', () {
      final c = readCase(name);
      final farewell = c.farewell!;
      expect(farewell.room, 'R2');
      expect(farewell.setup.map((s) => s.right), [
        'on_table',
        'taken_down',
        'open',
      ]);
      expect(farewell.beliefs[0].rightCards, ['V1', 'F2', 'F3']);
      expect(farewell.beliefs[1].rightCards, ['V2']);
      expect(farewell.items, ['I4']);
      expect(c.items.singleWhere((i) => i.id == 'I4').usedAt, isEmpty);
      expect(c.ending.keepsake, isNotNull);
      expect(c.ending.hasKindTruth, isFalse);
    });

    test('the cards have the exact text of 06 where a rule counts words', () {
      final text = readText(name);
      // CR12: a card has 30 words or less. The letter may have 60.
      for (final entry in text.entries) {
        if (!RegExp(r'^cards\.\w+\.body$').hasMatch(entry.key)) continue;
        if (entry.value.startsWith('TODO:')) continue;
        final words = entry.value.split(RegExp(r'\s+')).length;
        final limit = entry.key == 'cards.C0.body' ? 60 : 30;
        expect(words, lessThanOrEqualTo(limit), reason: entry.key);
      }
    });
  });
}
