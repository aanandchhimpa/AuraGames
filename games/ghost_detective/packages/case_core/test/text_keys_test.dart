import 'dart:convert';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

import 'small_case.dart';

TextKeys keysAfter(void Function(Map<String, Object?> json) change) {
  final json = smallCaseJson();
  change(json);
  return expectedTextKeys(
    CaseFile.parse(jsonEncode(json), file: smallCaseFile),
  );
}

void main() {
  final keys = keysAfter((_) {});

  test('no key is both required and optional', () {
    expect(keys.required.intersection(keys.optional), isEmpty);
    expect(keys.required.length, greaterThan(100));
    expect(keys.optional.length, greaterThan(100));
  });

  test('the sets cannot be changed', () {
    expect(() => keys.required.add('x'), throwsUnsupportedError);
    expect(() => keys.optional.clear(), throwsUnsupportedError);
  });

  test('every key is made of ids and fixed words with dots between', () {
    final form = RegExp(r'^[A-Za-z0-9_]+(\.[A-Za-z0-9_]+)+$');
    for (final key in {...keys.required, ...keys.optional}) {
      expect(form.hasMatch(key), isTrue, reason: key);
    }
  });

  test('allows: a key of the rule, and nothing else', () {
    expect(keys.allows('cards.C2.title'), isTrue);
    expect(keys.allows('items.small_key.wrongAt.clock'), isTrue);
    expect(keys.allows('cards.C99.title'), isFalse);
    expect(keys.allows('cards.C2.colour'), isFalse);
  });

  group('text that changes with the state:', () {
    test('a story thing and a thing to take must say something', () {
      expect(
        keys.required,
        containsAll(['hotspots.coat.tap', 'hotspots.key_hook.tap']),
      );
      // A container may be silent. It opens its close-up.
      expect(keys.optional, contains('hotspots.clock.tap'));
      expect(keys.required, isNot(contains('hotspots.clock.tap')));
    });

    test('every hotspot may say something else from the second tap', () {
      expect(
        keys.optional,
        containsAll(['hotspots.coat.again', 'hotspots.clock.again']),
      );
    });

    test('"not yet" is needed where a tap can be refused', () {
      expect(
        keys.required,
        containsAll([
          // needs
          'hotspots.study_door.notYet',
          'hotspots.violet_box.notYet',
          // needsItem
          'hotspots.desk_lock.notYet',
          'hotspots.clock_works.notYet',
        ]),
      );
      expect(keys.allows('hotspots.coat.notYet'), isFalse);
    });

    test('a switch has a text for on and one for off', () {
      expect(
        keys.required,
        containsAll(['hotspots.light_switch.on', 'hotspots.light_switch.off']),
      );
      expect(keys.allows('hotspots.coat.on'), isFalse);
    });

    test('a room that opens later has a text for "not yet"', () {
      // The door to the study has a "not yet" text of its own. That text
      // wins, so the room needs none.
      expect(keys.required, contains('hotspots.study_door.notYet'));
      expect(keys.optional, contains('rooms.study.notYet'));
      expect(keys.allows('rooms.hall.notYet'), isFalse);
      // A door that is always open: the text of the room is needed.
      final json = smallCaseJson();
      setAt(json, 'rooms[0].hotspots[4].needs', <String, Object?>{});
      final open = expectedTextKeys(
        CaseFile.parse(jsonEncode(json), file: 'f.json'),
      );
      expect(open.required, contains('rooms.study.notYet'));
      expect(open.allows('hotspots.study_door.notYet'), isFalse);
    });

    test('a card that changes its name has the texts of before', () {
      expect(
        keys.required,
        containsAll([
          'cards.M1.title',
          'cards.M1.body',
          'cards.M1.titleBefore',
          'cards.M1.bodyBefore',
          'cards.C3.titleBefore',
        ]),
      );
      expect(keys.allows('cards.C2.titleBefore'), isFalse);
    });

    test('the meter: a silent room, a source without a card, a hum', () {
      // The line for a room that the ghost cannot reach.
      expect(
        keys.optional,
        containsAll(['rooms.hall.silent', 'rooms.study.silent', 'emf.silent']),
      );
      // E3 moves the needle, but gives no card.
      expect(keys.required, contains('emf.E3.noCard'));
      expect(keys.allows('emf.E1.noCard'), isFalse);
      // E1 has a hum card, so it needs no line for the hum.
      expect(keys.allows('emf.E1.hum'), isFalse);
      final withoutHumCard = keysAfter((j) => setAt(j, 'emf[0].humCard', null));
      expect(withoutHumCard.required, contains('emf.E1.hum'));
    });
  });

  group('lines for wrong tries:', () {
    test('an item on a wrong hotspot', () {
      expect(
        keys.optional,
        containsAll([
          'items.small_key.wrong',
          'items.small_key.wrongAt.violet_box',
          'items.small_key.wrongAt.clock_works',
          'items.torn_note.wrongAt.coat',
        ]),
      );
      // The right hotspot has no wrong-use line.
      expect(keys.allows('items.small_key.wrongAt.desk_lock'), isFalse);
      expect(keys.allows('items.torn_note.wrongAt.clock'), isFalse);
    });

    test('the lantern: lines of an answer, notes of a card', () {
      expect(
        keys.required,
        containsAll([
          'panes.P1.question',
          'panes.P1.answers.ada',
          'panes.P1.answers.bram',
          'panes.P1.against.bram',
          'panes.P1.open.bram',
          'panes.P1.open.cole',
          'panes.P2.witness.never_touched_it',
        ]),
      );
      // The right answer has no line against it.
      expect(keys.allows('panes.P1.against.ada'), isFalse);
      expect(keys.allows('panes.P1.open.ada'), isFalse);
      expect(keys.allows('panes.P2.witness.stopped_it'), isFalse);
      // Every card and finding may have a note in every pane.
      expect(
        keys.optional,
        containsAll([
          'panes.P1.notes.C2',
          'panes.P1.notes.F1',
          'panes.P2.notes.W1',
          'panes.P1.note',
          'panes.P2.lit',
        ]),
      );
    });

    test('the Farewell: a wrong option, a wrong card', () {
      expect(
        keys.required,
        containsAll([
          'farewell.setup.lamp.options.lamp_on',
          'farewell.setup.lamp.options.lamp_off',
          'farewell.setup.lamp.wrong',
          'farewell.beliefs.B1.says',
          'farewell.beliefs.B1.answer',
          'farewell.beliefs.B1.wrong',
          'farewell.beliefs.B1.hint1',
          'farewell.beliefs.B1.hint3',
          'farewell.choices.tell_all.label',
          'farewell.choices.tell_all.reply',
        ]),
      );
      expect(
        keys.optional,
        containsAll([
          'farewell.beliefs.B1.wrongFor.V1',
          'farewell.beliefs.B1.wrongFor.F2',
          'farewell.beliefs.B2.wrongFor.C3',
        ]),
      );
      // A right card has no wrong-answer line.
      expect(keys.allows('farewell.beliefs.B1.wrongFor.C3'), isFalse);
      expect(keys.allows('farewell.beliefs.B1.wrongFor.F1'), isFalse);
      expect(keys.allows('farewell.beliefs.B2.wrongFor.V1'), isFalse);
    });
  });

  group('the other texts of the ids:', () {
    test('people, rooms, items, findings, voices, answers, puzzles', () {
      expect(
        keys.required,
        containsAll([
          'people.ada.name',
          'people.ada.facts.wound_clock',
          'rooms.hall.name',
          'items.crank.name',
          'items.crank.examine',
          'findings.F1.body',
          'voices.R1.pieces.1',
          'voices.R1.pieces.2',
          'answers.g1.C2.whose',
          'answers.g1.F1.whatHappened',
          'puzzles.Z1.how',
          'pairs.coat_and_prints',
          'dialogue.first_step',
        ]),
      );
      expect(
        keys.optional,
        containsAll(['items.crank.turned', 'uv.U1.fresh', 'uv.U1.cut']),
      );
    });

    test('a goal has a line and three hints', () {
      expect(
        keys.required,
        containsAll([
          'goals.G_lock.line',
          'goals.G_lock.hint1',
          'goals.G_lock.hint2',
          'goals.G_lock.hint3',
          'goals.G_goodbye.line',
        ]),
      );
      // The hints of a goal about a belief are those of the belief.
      expect(keys.allows('goals.G_goodbye.hint1'), isFalse);
    });

    test('a case without a Farewell has no Farewell keys', () {
      final none = keysAfter((j) {
        j.remove('farewell');
        (j['goals'] as List<Object?>).removeAt(4);
      });
      expect(none.required.where((k) => k.startsWith('farewell.')), isEmpty);
      expect(none.optional.where((k) => k.startsWith('farewell.')), isEmpty);
    });
  });

  group('what a case has once:', () {
    test('title, letter, results, and the call screens', () {
      expect(
        keys.required,
        containsAll(['case.title', 'case.letter', 'ending.results']),
      );
      expect(
        keys.optional,
        containsAll([
          'case.deskLine',
          for (var n = 1; n <= maxCallScreens; n++) 'case.call.$n',
        ]),
      );
      expect(keys.allows('case.call.${maxCallScreens + 1}'), isFalse);
      expect(keys.allows('ending.closing'), isFalse);
    });

    test('the tutorial may have no letter', () {
      final tutorial = keysAfter((j) => j['kind'] = 'tutorial');
      expect(tutorial.optional, contains('case.letter'));
      expect(tutorial.allows('ending.hook'), isFalse);
    });

    test('only a story case may have a hook', () {
      expect(keys.optional, contains('ending.hook'));
      expect(
        keysAfter((j) => j['kind'] = 'cold').allows('ending.hook'),
        isFalse,
      );
    });

    test(
      'keepsake, house page and line of the register, if the case has them',
      () {
        expect(
          keys.required,
          containsAll([
            'ending.keepsake',
            'ending.housePage',
            'ending.registerLine',
          ]),
        );
        final none = keysAfter((j) {
          (j['ending'] as Map<String, Object?>)
            ..remove('keepsake')
            ..remove('housePage')
            ..remove('registerLine');
        });
        for (final key in ['keepsake', 'housePage', 'registerLine']) {
          expect(none.allows('ending.$key'), isFalse, reason: key);
        }
      },
    );

    test('the kind truth has a letter, and a line while it is missing', () {
      expect(
        keys.required,
        containsAll(['ending.kindTruth.letter', 'ending.kindTruth.missing']),
      );
      expect(
        keys.optional,
        containsAll([
          'farewell.choices.tell_all.kindTruth',
          'farewell.choices.tell_little.kindTruth',
        ]),
      );
      final none = keysAfter((j) {
        (j['ending'] as Map<String, Object?>)
          ..remove('hasKindTruth')
          ..['kindTruthWhen'] = <String, Object?>{};
      });
      expect(none.allows('ending.kindTruth.letter'), isFalse);
      expect(none.allows('farewell.choices.tell_all.kindTruth'), isFalse);
    });

    test('a Farewell has last words and a letter', () {
      expect(keys.required, containsAll(['ending.lastWords', 'ending.letter']));
      expect(keys.optional, contains('farewell.scene'));
      final none = keysAfter((j) {
        j.remove('farewell');
        (j['goals'] as List<Object?>).removeAt(4);
      });
      expect(none.allows('ending.lastWords'), isFalse);
      expect(none.allows('ending.letter'), isFalse);
    });

    test('every choice changes the letter and the diary', () {
      for (final choice in ['tell_all', 'tell_little']) {
        expect(
          keys.required,
          containsAll([
            'farewell.choices.$choice.label',
            'farewell.choices.$choice.reply',
            'farewell.choices.$choice.letter',
            'farewell.choices.$choice.diary',
          ]),
        );
      }
    });

    test('a parcel has a closing line, and no results page', () {
      final parcel = expectedTextKeys(
        CaseFile.parse(
          jsonEncode({
            'format': 1,
            'id': 'p001',
            'rev': 1,
            'kind': 'parcel',
            'chapter': 1,
            'year': 1930,
            'mood': 'evening',
            'minutes': 6,
            'opensWhen': <String, Object?>{},
            'mainTools': ['emf'],
            'askingOpens': <String, Object?>{},
            'startRoom': 'bench',
            'ending': {'kindTruthWhen': <String, Object?>{}},
            'closingBonus': 0,
          }),
          file: 'p001.json',
        ),
      );
      expect(parcel.required, {'case.title', 'ending.closing'});
      expect(parcel.allows('ending.results'), isFalse);
      expect(parcel.allows('case.letter'), isFalse);
    });
  });

  group('hints that have no goal line:', () {
    test('a puzzle and a finding may have three hints of their own', () {
      expect(
        keys.optional,
        containsAll([
          for (final at in ['puzzles.Z1', 'puzzles.Z3', 'findings.F1'])
            for (var level = 1; level <= 3; level++) '$at.hint$level',
        ]),
      );
      expect(keys.allows('puzzles.Z1.hint4'), isFalse);
      expect(keys.allows('cards.C2.hint1'), isFalse);
    });
  });

  test('a belief may have a line after it, a person a role', () {
    expect(
      keys.optional,
      containsAll([
        'farewell.beliefs.B1.after',
        'people.ada.role',
        'closeUps.closeup_clock.name',
        'puzzles.Z1.name',
      ]),
    );
  });
}
