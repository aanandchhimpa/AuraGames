/// Goals and triggers (03, section 5.10).
library;

import '../condition/condition.dart';
import '../json/json_reader.dart';
import 'basics.dart';
import 'data.dart';

enum GoalFor { room, hotspot, card, puzzle, finding, pane, belief, farewell }

/// What the player should do next. The text and the three hints are in the
/// text file.
class Goal extends ModelData {
  const Goal({
    required this.id,
    this.activeWhen = const Always(),
    required this.doneWhen,
    required this.about,
    this.aboutId,
    this.placeRoom,
    this.optional = false,
  });

  static Goal read(JsonNode node) => node.object(
    (r) => Goal(
      id: r.id('id'),
      activeWhen: Cond.read(r.node('activeWhen')),
      doneWhen: Cond.read(r.node('doneWhen')),
      about: r.oneOf('about', GoalFor.values),
      aboutId: r.maybe('aboutId')?.id,
      placeRoom: r.maybe('placeRoom')?.id,
      optional: r.flag('optional'),
    ),
  );

  final String id;
  final Cond activeWhen, doneWhen;
  final GoalFor about;

  /// An id of the kind that [about] says. A goal about the whole Farewell
  /// has none.
  final String? aboutId;

  /// Shown on the map if the player knows the room.
  final String? placeRoom;

  /// An open question, not a must. The goal line shows the first active
  /// goal that is not optional. An optional goal shows only in the journal.
  final bool optional;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'activeWhen': activeWhen.toJson(),
    'doneWhen': doneWhen.toJson(),
    'about': about.name,
    'aboutId': ?aboutId,
    'placeRoom': ?placeRoom,
    'optional': ?onlyTrue(optional),
  };
}

/// A small event. It fires once, when [when] holds for the first time.
class Trigger extends ModelData {
  const Trigger({
    required this.id,
    required this.when,
    this.effects = const [],
  });

  static Trigger read(JsonNode node) => node.object(
    (r) => Trigger(
      id: r.id('id'),
      when: Cond.read(r.node('when')),
      effects: r.list('effects', Effect.read),
    ),
  );

  final String id;
  final Cond when;
  final List<Effect> effects;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'when': when.toJson(),
    'effects': ?jsonOf(effects),
  };
}

/// What a trigger does. A fixed list, no scripts. In JSON it is an object
/// with one key, like a condition: `{"giveCard": "C4"}`.
sealed class Effect extends ModelData {
  const Effect();

  static Effect read(JsonNode node) => node.object((r) {
    final keys = r.keys.toList();
    if (keys.length != 1) {
      r.fail(
        'must have one effect, but has: '
        '${keys.isEmpty ? 'none' : keys.join(', ')}',
      );
    }
    final key = keys.single;
    final value = r.node(key);
    switch (key) {
      case 'giveCard':
        return GiveCard(value.id);
      case 'giveItem':
        return GiveItem(value.id);
      case 'setSwitch':
        final pair = _pair(value);
        return SetSwitch(pair[0].id, pair[1].boolean);
      case 'showDialogue':
        return ShowDialogue(value.id);
      case 'say':
        return Say(value.id);
      case 'showStoryPicture':
        return ShowStoryPicture(value.string);
      case 'openHandbook':
        return OpenHandbook(value.id);
      case 'ghostSign':
        final pair = _pair(value);
        return GhostSign(pair[0].id, pair[1].id);
      case 'openScreen':
        return OpenScreen(value.id);
      case 'giveEquipment':
        return GiveEquipment(value.oneOf(Equipment.values));
      case 'limitTaps':
        return LimitTaps(
          List.unmodifiable([for (final item in value.list) item.id]),
        );
      case 'freeTaps':
        if (!value.boolean) value.fail('must be true');
        return const FreeTaps();
      default:
        value.fail('is an unknown key');
    }
  });

  static List<JsonNode> _pair(JsonNode node) {
    final items = node.list;
    if (items.length != 2) node.fail('must be a list of two values');
    return items;
  }

  @override
  Map<String, Object?> toJson();
}

final class GiveCard extends Effect {
  const GiveCard(this.id);

  final String id;

  @override
  Map<String, Object?> toJson() => {'giveCard': id};
}

final class GiveItem extends Effect {
  const GiveItem(this.id);

  final String id;

  @override
  Map<String, Object?> toJson() => {'giveItem': id};
}

/// Moves a switch, such as a lamp that goes out. The id is a circuit.
final class SetSwitch extends Effect {
  const SetSwitch(this.id, this.on);

  final String id;
  final bool on;

  @override
  Map<String, Object?> toJson() => {
    'setSwitch': [id, on],
  };
}

/// Shows lines of talk. [id] is their key in the text file.
final class ShowDialogue extends Effect {
  const ShowDialogue(this.id);

  final String id;

  @override
  Map<String, Object?> toJson() => {'showDialogue': id};
}

/// Shows one free line of the case. [line] is its id: the text file has it
/// as `lines.<line>`.
final class Say extends Effect {
  const Say(this.line);

  final String line;

  @override
  Map<String, Object?> toJson() => {'say': line};
}

final class ShowStoryPicture extends Effect {
  const ShowStoryPicture(this.picture);

  final String picture;

  @override
  Map<String, Object?> toJson() => {'showStoryPicture': picture};
}

/// Opens the handbook of the journal at one page.
final class OpenHandbook extends Effect {
  const OpenHandbook(this.page);

  final String page;

  @override
  Map<String, Object?> toJson() => {'openHandbook': page};
}

/// The ghost shows itself in a room: a sign from the library of signs.
final class GhostSign extends Effect {
  const GhostSign(this.room, this.sign);

  final String room;
  final String sign;

  @override
  Map<String, Object?> toJson() => {
    'ghostSign': [room, sign],
  };
}

/// Opens a screen of the game, such as the journal.
final class OpenScreen extends Effect {
  const OpenScreen(this.screen);

  final String screen;

  @override
  Map<String, Object?> toJson() => {'openScreen': screen};
}

final class GiveEquipment extends Effect {
  const GiveEquipment(this.id);

  final Equipment id;

  @override
  Map<String, Object?> toJson() => {'giveEquipment': id.name};
}

/// From now on only these hotspots answer a tap. Only in the tutorial.
final class LimitTaps extends Effect {
  const LimitTaps(this.hotspots);

  final List<String> hotspots;

  @override
  Map<String, Object?> toJson() => {'limitTaps': hotspots};
}

/// Ends [LimitTaps].
final class FreeTaps extends Effect {
  const FreeTaps();

  @override
  Map<String, Object?> toJson() => {'freeTaps': true};
}
