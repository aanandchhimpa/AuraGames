/// The keys of the text file of a case (03, section 8.4).
///
/// The case file has no words for the player. A text is found by its key,
/// and the key follows from the ids of the case. This file is the master
/// of that naming rule.
library;

import '../condition/condition.dart';
import '../json/json_reader.dart';
import 'basics.dart';
import 'case_file.dart';
import 'goals.dart';
import 'places.dart';

/// The text keys that follow from the ids of one case.
class TextKeys {
  TextKeys._(Set<String> required, Set<String> optional)
    : required = Set.unmodifiable(required),
      optional = Set.unmodifiable(optional);

  /// These must be in the text file.
  final Set<String> required;

  /// These may be in the text file. If one is missing, the game uses the
  /// next key of the rule, and at last a standard line.
  final Set<String> optional;

  /// Whether the text file may hold [key].
  bool allows(String key) => required.contains(key) || optional.contains(key);
}

/// The call of a client has at most this many screens.
const int maxCallScreens = 6;

/// The three hint texts of the thing at [at].
void _hints(Set<String> into, String at) {
  for (var level = 1; level <= 3; level++) {
    into.add('$at.hint$level');
  }
}

/// The text keys of [c]: which must exist and which may exist.
///
/// It lists every text of a case: the keys that follow from an id, and the
/// texts that a case has once, such as its title and its last words.
TextKeys expectedTextKeys(CaseFile c) {
  final required = <String>{};
  final optional = <String>{};

  // What a case has once.
  required.add('case.title');
  for (var screen = 1; screen <= maxCallScreens; screen++) {
    optional.add('case.call.$screen');
  }
  // The line on the desk or on the parcel table.
  optional.add('case.deskLine');
  if (c.kind == CaseKind.parcel) {
    // A parcel has no client and no results page, only a closing line.
    required.add('ending.closing');
  } else {
    // The tutorial starts with a call and may have no letter.
    (c.kind == CaseKind.tutorial ? optional : required).add('case.letter');
    required.add('ending.results');
  }
  if (c.kind == CaseKind.story) optional.add('ending.hook');
  if (c.ending.keepsake != null) required.add('ending.keepsake');
  if (c.ending.housePage != null) required.add('ending.housePage');
  if (c.ending.registerLine != null) required.add('ending.registerLine');
  if (c.ending.hasKindTruth) {
    required
      ..add('ending.kindTruth.letter')
      ..add('ending.kindTruth.missing');
  }

  final hotspots = [
    for (final room in c.rooms) ...room.hotspots,
    for (final closeUp in c.closeUps) ...closeUp.hotspots,
  ];
  final proofs = [
    for (final card in c.cards) card.id,
    for (final finding in c.findings) finding.id,
  ];

  for (final person in c.people) {
    required.add('people.${person.id}.name');
    optional.add('people.${person.id}.role');
    for (final fact in person.facts) {
      required.add('people.${person.id}.facts.${fact.id}');
    }
  }

  for (final room in c.rooms) {
    required.add('rooms.${room.id}.name');
    // The way to a room that is still closed. A door with its own "not
    // yet" text says that text, so the room needs none.
    if (room.opensWhen is! Always) {
      final doorSpeaks = hotspots.any(
        (h) =>
            h.kind == HotspotKind.door &&
            h.target == room.id &&
            (h.needs is! Always || h.needsItem != null),
      );
      (doorSpeaks ? optional : required).add('rooms.${room.id}.notYet');
    }
    // The meter finds nothing in this room.
    optional.add('rooms.${room.id}.silent');
  }
  optional.add('emf.silent');
  for (final closeUp in c.closeUps) {
    optional.add('closeUps.${closeUp.id}.name');
  }

  for (final hotspot in hotspots) {
    final at = 'hotspots.${hotspot.id}';
    final mustSpeak =
        hotspot.kind == HotspotKind.story || hotspot.kind == HotspotKind.item;
    (mustSpeak ? required : optional).add('$at.tap');
    optional.add('$at.again');
    if (hotspot.needs is! Always || hotspot.needsItem != null) {
      required.add('$at.notYet');
    }
    if (hotspot.kind == HotspotKind.switchKind) {
      required
        ..add('$at.on')
        ..add('$at.off');
    }
  }

  for (final item in c.items) {
    final at = 'items.${item.id}';
    required
      ..add('$at.name')
      ..add('$at.examine');
    optional
      ..add('$at.turned')
      ..add('$at.wrong');
    for (final hotspot in hotspots) {
      if (!item.usedAt.contains(hotspot.id)) {
        optional.add('$at.wrongAt.${hotspot.id}');
      }
    }
  }

  for (final card in c.cards) {
    final at = 'cards.${card.id}';
    required
      ..add('$at.title')
      ..add('$at.body');
    if (card.nameChange != null) {
      required
        ..add('$at.titleBefore')
        ..add('$at.bodyBefore');
    }
  }
  for (final finding in c.findings) {
    required.add('findings.${finding.id}.body');
    _hints(optional, 'findings.${finding.id}');
  }

  for (final source in c.emf) {
    if (source.card == null) required.add('emf.${source.id}.noCard');
    if (source.humCircuit != null && source.humCard == null) {
      required.add('emf.${source.id}.hum');
    }
  }
  for (final trace in c.uv) {
    optional
      ..add('uv.${trace.id}.fresh')
      ..add('uv.${trace.id}.cut');
  }
  for (final voice in c.voices) {
    for (final piece in voice.pieces) {
      required.add('voices.${voice.id}.pieces.${piece.id}');
    }
    // What the voice says when it answers no more questions for now.
    if (voice.askLimit != null) required.add('voices.${voice.id}.rest');
  }
  for (final answer in c.answers) {
    required.add(
      'answers.${answer.ghost}.${answer.about}.${answer.question.name}',
    );
  }

  for (final puzzle in c.puzzles) {
    required.add('puzzles.${puzzle.id}.how');
    optional.add('puzzles.${puzzle.id}.name');
    _hints(optional, 'puzzles.${puzzle.id}');
  }
  for (final note in c.pairNotes) {
    if (note.line != null) required.add('pairs.${note.line}');
  }

  for (final pane in c.panes) {
    final at = 'panes.${pane.id}';
    required.add('$at.question');
    optional.add('$at.lit');
    for (final answer in pane.answers) {
      required.add('$at.answers.${answer.id}');
      if (answer.id == pane.right) continue;
      required
        ..add('$at.against.${answer.id}')
        ..add('$at.open.${answer.id}');
      if (answer.needsWitness) required.add('$at.witness.${answer.id}');
    }
    for (final proof in proofs) {
      optional.add('$at.notes.$proof');
    }
    optional.add('$at.note');
    // The line of the detective for two proofs together.
    for (var i = 0; i < proofs.length; i++) {
      for (var j = i + 1; j < proofs.length; j++) {
        optional.add('$at.pairs.${proofs[i]}_${proofs[j]}');
      }
    }
  }

  for (final goal in c.goals) {
    required.add('goals.${goal.id}.line');
    switch (goal.about) {
      // The hints of a goal about a belief are those of the belief.
      case GoalFor.belief:
        break;
      // In the Farewell the belief that is open gives the hints. The goal
      // may have its own for the time before the first belief.
      case GoalFor.farewell:
        _hints(optional, 'goals.${goal.id}');
      default:
        _hints(required, 'goals.${goal.id}');
    }
  }
  for (final trigger in c.triggers) {
    for (final effect in trigger.effects) {
      if (effect is ShowDialogue) required.add('dialogue.${effect.id}');
      // A free line exists only if an effect says it.
      if (effect is Say) required.add('lines.${effect.line}');
    }
  }
  for (final page in c.handbookPages) {
    required
      ..add('handbook.${page.id}.title')
      ..add('handbook.${page.id}.body');
  }

  final farewell = c.farewell;
  if (farewell != null) {
    required
      ..add('ending.lastWords')
      ..add('ending.letter');
    optional.add('farewell.scene');
    for (final step in farewell.setup) {
      final at = 'farewell.setup.${step.id}';
      required.add('$at.wrong');
      for (final option in step.options) {
        required.add('$at.options.$option');
      }
    }
    for (final belief in farewell.beliefs) {
      final at = 'farewell.beliefs.${belief.id}';
      required
        ..add('$at.says')
        ..add('$at.answer')
        ..add('$at.wrong');
      optional.add('$at.after');
      _hints(required, at);
      for (final proof in proofs) {
        if (!belief.rightCards.contains(proof)) {
          optional.add('$at.wrongFor.$proof');
        }
      }
    }
    for (final choice in farewell.choices) {
      required
        ..add('farewell.choices.${choice.id}.label')
        ..add('farewell.choices.${choice.id}.reply')
        ..add('farewell.choices.${choice.id}.letter')
        ..add('farewell.choices.${choice.id}.diary');
      if (c.ending.hasKindTruth) {
        optional.add('farewell.choices.${choice.id}.kindTruth');
      }
    }
  }

  return TextKeys._(required, optional);
}

/// The text key of the lantern line for the two proofs [a] and [b] in the
/// pane [pane]: `panes.<p>.pairs.<a>_<b>`. The two ids stand in the order
/// of the file: cards before findings, each in the order of its list.
/// Null if one of them is not a card or finding of [c], or if both are the
/// same.
String? pairLineKey(CaseFile c, String pane, String a, String b) {
  final proofs = [
    for (final card in c.cards) card.id,
    for (final finding in c.findings) finding.id,
  ];
  final i = proofs.indexOf(a), j = proofs.indexOf(b);
  if (i < 0 || j < 0 || i == j) return null;
  return i < j ? 'panes.$pane.pairs.${a}_$b' : 'panes.$pane.pairs.${b}_$a';
}

/// All problems of the keys of a text file of [c]: a required key that is
/// missing, and a key that the case does not have. [textKeys] are the keys
/// of the text file, [file] is its name. Nothing is thrown. Each entry has
/// file and place, like a link problem (03, section 5.16), and the place is
/// the key.
List<JsonDataException> findTextProblems(
  CaseFile c,
  Iterable<String> textKeys, {
  required String file,
}) {
  final keys = expectedTextKeys(c);
  final given = textKeys.toSet();
  final problems = <JsonDataException>[];
  void problem(String key, String text) =>
      problems.add(JsonDataException(file, key, text));

  for (final key in keys.required) {
    if (given.contains(key)) continue;
    final part = key.split('.');
    problem(key, switch (part.first) {
      'lines' => 'is missing: a say effect names the line "${part[1]}"',
      'handbook' => 'is missing: the case has the handbook page "${part[1]}"',
      _ => 'is missing',
    });
  }
  final panes = {for (final pane in c.panes) pane.id};
  for (final key in given) {
    if (keys.allows(key)) continue;
    final part = key.split('.');
    if (part.first == 'lines') {
      problem(key, 'is a free line, but no say effect names it');
    } else if (part.length == 4 && part[0] == 'panes' && part[2] == 'pairs') {
      problem(
        key,
        panes.contains(part[1])
            ? 'is not the line of a pair: the name must be two different '
                  'card or finding ids of the case, joined by _, in the '
                  'order of the file'
            : 'names "${part[1]}", but there is no such pane',
      );
    } else {
      problem(key, 'is not a text key of this case');
    }
  }
  return problems;
}
