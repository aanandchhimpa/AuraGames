/// Evidence cards (03, section 5.6).
library;

import '../json/json_reader.dart';
import 'basics.dart';
import 'data.dart';

/// One card of the journal. Its name and text are in the text file.
class EvidenceCard extends ModelData {
  const EvidenceCard({
    required this.id,
    required this.kind,
    required this.proof,
    this.picture,
    this.room,
    this.when,
    required this.group,
    this.replaces,
    this.nameChange,
    this.startsKnown = false,
    this.optional = false,
  });

  static EvidenceCard read(JsonNode node) => node.object((r) {
    final when = r.maybe('when');
    return EvidenceCard(
      id: r.id('id'),
      kind: r.oneOf('kind', CardKind.values),
      proof: r.oneOf('proof', ProofKind.values),
      picture: r.maybe('picture')?.string,
      room: r.maybe('room')?.id,
      when: when == null ? null : When.read(when),
      group: r.integer('group'),
      replaces: r.maybe('replaces')?.id,
      nameChange: r.maybe('nameChange')?.id,
      startsKnown: r.flag('startsKnown'),
      optional: r.flag('optional'),
    );
  });

  final String id;
  final CardKind kind;
  final ProofKind proof;
  final String? picture;
  final String? room;
  final When? when;

  /// The group of new cards that this card comes with (CR11).
  final int group;

  /// The card whose older view moves to the back of this card.
  final String? replaces;

  /// The card or finding that changes the name and text of this card. An
  /// apron is "An apron" until the card with its owner's name is read.
  final String? nameChange;

  /// The player has it from the start, such as the call.
  final bool startsKnown;

  /// Only for the kind truth or the seven beats.
  final bool optional;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'kind': kind.name,
    'proof': proof.name,
    'picture': ?picture,
    'room': ?room,
    'when': ?when?.toJson(),
    'group': group,
    'replaces': ?replaces,
    'nameChange': ?nameChange,
    'startsKnown': ?onlyTrue(startsKnown),
    'optional': ?onlyTrue(optional),
  };
}
