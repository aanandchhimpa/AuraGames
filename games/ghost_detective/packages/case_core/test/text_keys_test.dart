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
      expect(keys.required, contains('rooms.study.notYet'));
      expect(keys.allows('rooms.hall.notYet'), isFalse);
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
}
