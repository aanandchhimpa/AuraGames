/// The keys of the text file of a case (03, section 8.4).
///
/// The case file has no words for the player. A text is found by its key,
/// and the key follows from the ids of the case. This file is the master
/// of that naming rule.
library;

import '../condition/condition.dart';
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

/// The text keys of [c]: which must exist and which may exist.
///
/// It lists only keys that follow from an id of the case. Texts that every
/// case has once, such as its title, are not listed.
TextKeys expectedTextKeys(CaseFile c) {
  final required = <String>{};
  final optional = <String>{};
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
    for (final fact in person.facts) {
      required.add('people.${person.id}.facts.${fact.id}');
    }
  }

  for (final room in c.rooms) {
    required.add('rooms.${room.id}.name');
    // The way to a room that is still closed.
    if (room.opensWhen is! Always) required.add('rooms.${room.id}.notYet');
    // The meter finds nothing in this room.
    optional.add('rooms.${room.id}.silent');
  }
  optional.add('emf.silent');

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
  }
  for (final answer in c.answers) {
    required.add(
      'answers.${answer.ghost}.${answer.about}.${answer.question.name}',
    );
  }

  for (final puzzle in c.puzzles) {
    required.add('puzzles.${puzzle.id}.how');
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
  }

  for (final goal in c.goals) {
    required.add('goals.${goal.id}.line');
    // The hints of a goal about a belief are those of the belief.
    if (goal.about != GoalFor.belief) {
      for (var level = 1; level <= 3; level++) {
        required.add('goals.${goal.id}.hint$level');
      }
    }
  }
  for (final trigger in c.triggers) {
    for (final effect in trigger.effects) {
      if (effect is ShowDialogue) required.add('dialogue.${effect.id}');
    }
  }

  final farewell = c.farewell;
  if (farewell != null) {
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
      for (var level = 1; level <= 3; level++) {
        required.add('$at.hint$level');
      }
      for (final proof in proofs) {
        if (!belief.rightCards.contains(proof)) {
          optional.add('$at.wrongFor.$proof');
        }
      }
    }
    for (final choice in farewell.choices) {
      required
        ..add('farewell.choices.${choice.id}.label')
        ..add('farewell.choices.${choice.id}.reply');
    }
  }

  return TextKeys._(required, optional);
}
