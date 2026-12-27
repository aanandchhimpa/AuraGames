/// Conditions of the case data (03, section 5.2).
///
/// There is no NOT. Everything that a condition asks about only grows, except
/// a switch. So a thing that was open never closes again, unless it hangs on a
/// switch, and a switch can always be moved back.
library;

import 'dart:convert';

import '../json/json_reader.dart';
import '../model/basics.dart';

/// What a condition may ask about. The state of the game answers.
///
/// Implementations must only grow: once an answer is true, or a number has
/// been reached, it stays. Only [switchOn] may change both ways.
abstract interface class CondFacts {
  /// Ever picked up.
  bool hasItem(String id);
  bool hasCard(String id);
  bool hasFinding(String id);
  bool paneLit(String id);

  /// Solved or skipped.
  bool puzzleDone(String id);
  bool switchOn(String id);
  bool roomVisited(String id);
  bool triggerFired(String id);
  int get farewellStep;
  bool fileFinished(String id);
  bool chapterOpen(int number);
  int finishedAtAddress(String address);
  bool hasEquipment(Equipment id);

  /// The player has put a stamp on this card, right or wrong.
  bool cardStamped(String id);

  /// The player has tapped this hotspot at least once while it was active.
  /// For a container, a lock or a door this means: opened.
  bool hotspotTapped(String id);
}

/// A condition. In JSON it is an object with one key, or `{}` for always.
sealed class Cond {
  const Cond();

  static Cond read(JsonNode node) => node.object((r) {
    final keys = r.keys.toList();
    if (keys.isEmpty) return const Always();
    if (keys.length > 1) {
      r.fail('must have one condition, but has: ${keys.join(', ')}');
    }
    final key = keys.single;
    final value = r.node(key);
    switch (key) {
      case 'all':
        return AllOf(
          List.unmodifiable([for (final item in value.list) Cond.read(item)]),
        );
      case 'any':
        return AnyOf(
          List.unmodifiable([for (final item in value.list) Cond.read(item)]),
        );
      case 'hasItem':
        return HasItem(value.id);
      case 'hasCard':
        return HasCard(value.id);
      case 'hasFinding':
        return HasFinding(value.id);
      case 'paneLit':
        return PaneLit(value.id);
      case 'puzzleDone':
        return PuzzleDone(value.id);
      case 'switchIs':
        final pair = _pair(value);
        return SwitchIs(pair[0].id, pair[1].boolean);
      case 'roomVisited':
        return RoomVisited(value.id);
      case 'triggerFired':
        return TriggerFired(value.id);
      case 'farewellStep':
        return FarewellStep(value.integer);
      case 'fileFinished':
        return FileFinished(value.id);
      case 'chapterOpen':
        return ChapterOpen(value.integer);
      case 'finishedAtAddress':
        final pair = _pair(value);
        return FinishedAtAddress(pair[0].id, pair[1].integer);
      case 'hasEquipment':
        return HasEquipment(value.oneOf(Equipment.values));
      case 'cardStamped':
        return CardStamped(value.id);
      case 'hotspotTapped':
        return HotspotTapped(value.id);
      default:
        value.fail('is an unknown key');
    }
  });

  static List<JsonNode> _pair(JsonNode node) {
    final items = node.list;
    if (items.length != 2) node.fail('must be a list of two values');
    return items;
  }

  bool holds(CondFacts facts);

  /// Whether this condition can only hold while [part] holds: it is
  /// [part], or an `all` with such a part, or an `any` whose parts all are.
  bool requires(Cond part) => switch (this) {
    AllOf(:final of) => of.any((c) => c.requires(part)),
    AnyOf(:final of) => of.isNotEmpty && of.every((c) => c.requires(part)),
    _ => this == part,
  };

  Map<String, Object?> toJson();

  /// Two conditions are equal if they are written the same.
  @override
  bool operator ==(Object other) =>
      other is Cond && jsonEncode(other.toJson()) == jsonEncode(toJson());

  @override
  int get hashCode => jsonEncode(toJson()).hashCode;

  @override
  String toString() => 'Cond(${jsonEncode(toJson())})';
}

final class Always extends Cond {
  const Always();

  @override
  bool holds(CondFacts facts) => true;

  @override
  Map<String, Object?> toJson() => {};
}

/// True if every part holds. True if there is no part.
final class AllOf extends Cond {
  const AllOf(this.of);

  final List<Cond> of;

  @override
  bool holds(CondFacts facts) => of.every((c) => c.holds(facts));

  @override
  Map<String, Object?> toJson() => {
    'all': [for (final c in of) c.toJson()],
  };
}

/// True if at least one part holds. False if there is no part.
final class AnyOf extends Cond {
  const AnyOf(this.of);

  final List<Cond> of;

  @override
  bool holds(CondFacts facts) => of.any((c) => c.holds(facts));

  @override
  Map<String, Object?> toJson() => {
    'any': [for (final c in of) c.toJson()],
  };
}

final class HasItem extends Cond {
  const HasItem(this.id);

  final String id;

  @override
  bool holds(CondFacts facts) => facts.hasItem(id);

  @override
  Map<String, Object?> toJson() => {'hasItem': id};
}

final class HasCard extends Cond {
  const HasCard(this.id);

  final String id;

  @override
  bool holds(CondFacts facts) => facts.hasCard(id);

  @override
  Map<String, Object?> toJson() => {'hasCard': id};
}

final class HasFinding extends Cond {
  const HasFinding(this.id);

  final String id;

  @override
  bool holds(CondFacts facts) => facts.hasFinding(id);

  @override
  Map<String, Object?> toJson() => {'hasFinding': id};
}

final class PaneLit extends Cond {
  const PaneLit(this.id);

  final String id;

  @override
  bool holds(CondFacts facts) => facts.paneLit(id);

  @override
  Map<String, Object?> toJson() => {'paneLit': id};
}

final class PuzzleDone extends Cond {
  const PuzzleDone(this.id);

  final String id;

  @override
  bool holds(CondFacts facts) => facts.puzzleDone(id);

  @override
  Map<String, Object?> toJson() => {'puzzleDone': id};
}

final class SwitchIs extends Cond {
  const SwitchIs(this.id, this.on);

  final String id;
  final bool on;

  @override
  bool holds(CondFacts facts) => facts.switchOn(id) == on;

  @override
  Map<String, Object?> toJson() => {
    'switchIs': [id, on],
  };
}

final class RoomVisited extends Cond {
  const RoomVisited(this.id);

  final String id;

  @override
  bool holds(CondFacts facts) => facts.roomVisited(id);

  @override
  Map<String, Object?> toJson() => {'roomVisited': id};
}

final class TriggerFired extends Cond {
  const TriggerFired(this.id);

  final String id;

  @override
  bool holds(CondFacts facts) => facts.triggerFired(id);

  @override
  Map<String, Object?> toJson() => {'triggerFired': id};
}

final class FarewellStep extends Cond {
  const FarewellStep(this.atLeast);

  final int atLeast;

  @override
  bool holds(CondFacts facts) => facts.farewellStep >= atLeast;

  @override
  Map<String, Object?> toJson() => {'farewellStep': atLeast};
}

final class FileFinished extends Cond {
  const FileFinished(this.id);

  final String id;

  @override
  bool holds(CondFacts facts) => facts.fileFinished(id);

  @override
  Map<String, Object?> toJson() => {'fileFinished': id};
}

final class ChapterOpen extends Cond {
  const ChapterOpen(this.number);

  final int number;

  @override
  bool holds(CondFacts facts) => facts.chapterOpen(number);

  @override
  Map<String, Object?> toJson() => {'chapterOpen': number};
}

final class FinishedAtAddress extends Cond {
  const FinishedAtAddress(this.address, this.atLeast);

  final String address;
  final int atLeast;

  @override
  bool holds(CondFacts facts) => facts.finishedAtAddress(address) >= atLeast;

  @override
  Map<String, Object?> toJson() => {
    'finishedAtAddress': [address, atLeast],
  };
}

final class HasEquipment extends Cond {
  const HasEquipment(this.id);

  final Equipment id;

  @override
  bool holds(CondFacts facts) => facts.hasEquipment(id);

  @override
  Map<String, Object?> toJson() => {'hasEquipment': id.name};
}

/// The player has stamped this card. It does not ask if the stamp is right.
final class CardStamped extends Cond {
  const CardStamped(this.id);

  final String id;

  @override
  bool holds(CondFacts facts) => facts.cardStamped(id);

  @override
  Map<String, Object?> toJson() => {'cardStamped': id};
}

/// The player has tapped this hotspot, or opened it.
final class HotspotTapped extends Cond {
  const HotspotTapped(this.id);

  final String id;

  @override
  bool holds(CondFacts facts) => facts.hotspotTapped(id);

  @override
  Map<String, Object?> toJson() => {'hotspotTapped': id};
}
