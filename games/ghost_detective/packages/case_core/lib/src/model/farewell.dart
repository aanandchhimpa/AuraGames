/// The Farewell and the ending of a case (03, section 5.11).
library;

import '../condition/condition.dart';
import '../json/json_reader.dart';
import 'data.dart';

/// What the player sets in the first step of the Farewell.
enum SetupKind { place, light, object, window, door }

/// How the player shows a card to the ghost.
enum ShowWith { hand, emf, uv, radio, glass }

/// The goodbye scene of a case.
class Farewell extends ModelData {
  const Farewell({
    required this.room,
    this.livingPerson,
    this.ghost,
    this.items = const [],
    this.setup = const [],
    this.beliefs = const [],
    this.choices = const [],
    required this.gesture,
  });

  static Farewell read(JsonNode node) => node.object(
    (r) => Farewell(
      room: r.id('room'),
      livingPerson: r.maybe('livingPerson')?.id,
      ghost: r.maybe('ghost')?.id,
      items: r.list('items', (item) => item.id),
      setup: r.list('setup', SetupStep.read),
      beliefs: r.list('beliefs', Belief.read),
      choices: r.list('choices', KindChoice.read),
      gesture: r.id('gesture'),
    ),
  );

  final String room;

  /// The person to whom the player says goodbye, if the case has no ghost.
  /// A Farewell is with a ghost or with one living person, never with both.
  final String? livingPerson;

  /// The ghost that speaks, if the case has more than one. A [Belief] may
  /// name another one.
  final String? ghost;

  /// The items that this scene uses: in the set-up, in an answer or in the
  /// gesture. Such an item stays in the bag until the Farewell and leaves it
  /// after the Farewell.
  final List<String> items;

  /// Not in house files.
  final List<SetupStep> setup;

  /// 0 to 3.
  final List<Belief> beliefs;

  /// 0 or 2. Story and cold files only.
  final List<KindChoice> choices;

  /// An id from the gesture library.
  final String gesture;

  @override
  Map<String, Object?> toJson() => {
    'room': room,
    'livingPerson': ?livingPerson,
    'ghost': ?ghost,
    'items': ?unlessEmpty(items),
    'setup': ?jsonOf(setup),
    'beliefs': ?jsonOf(beliefs),
    'choices': ?jsonOf(choices),
    'gesture': gesture,
  };
}

/// One thing to set before the ghost comes: the place, a light, an object.
class SetupStep extends ModelData {
  const SetupStep({
    required this.id,
    required this.kind,
    required this.options,
    required this.right,
  });

  static SetupStep read(JsonNode node) => node.object((r) {
    final options = r.node('options');
    final ids = List<String>.unmodifiable([
      for (final item in options.list) item.id,
    ]);
    if (ids.length < 2) {
      options.fail('must have at least 2 ids, but has ${ids.length}');
    }
    return SetupStep(
      id: r.id('id'),
      kind: r.oneOf('kind', SetupKind.values),
      options: ids,
      right: r.id('right'),
    );
  });

  final String id;
  final SetupKind kind;

  /// What the player can choose. The words are in the text file.
  final List<String> options;

  /// One of [options].
  final String right;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'kind': kind.name,
    'options': options,
    'right': right,
  };
}

/// One painful belief of the ghost, and the cards that answer it.
class Belief extends ModelData {
  const Belief({
    required this.id,
    this.ghost,
    this.rightCards = const [],
    required this.showWith,
  });

  static Belief read(JsonNode node) => node.object(
    (r) => Belief(
      id: r.id('id'),
      ghost: r.maybe('ghost')?.id,
      rightCards: r.list('rightCards', (item) => item.id),
      showWith: r.oneOf('showWith', ShowWith.values),
    ),
  );

  final String id;

  /// The ghost that says this belief, if it is not the one of the Farewell.
  final String? ghost;

  /// Ids of cards or findings. The first is the main one.
  final List<String> rightCards;
  final ShowWith showWith;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'ghost': ?ghost,
    'rightCards': ?unlessEmpty(rightCards),
    'showWith': showWith.name,
  };
}

/// One of the two choices about kindness. Both are right. The words are in
/// the text file.
class KindChoice extends ModelData {
  const KindChoice(this.id);

  static KindChoice read(JsonNode node) =>
      node.object((r) => KindChoice(r.id('id')));

  final String id;

  @override
  Map<String, Object?> toJson() => {'id': id};
}

/// What the player gets at the end of a case.
class Ending extends ModelData {
  const Ending({
    this.keepsake,
    this.hasKindTruth = false,
    this.kindTruthWhen = const Always(),
    this.sevenBeatSource,
    this.housePage,
    this.registerLine,
  });

  static Ending read(JsonNode node) => node.object(
    (r) => Ending(
      keepsake: r.maybe('keepsake')?.id,
      hasKindTruth: r.flag('hasKindTruth'),
      kindTruthWhen: Cond.read(r.node('kindTruthWhen')),
      sevenBeatSource: r.maybe('sevenBeatSource')?.id,
      housePage: r.maybe('housePage')?.id,
      registerLine: r.maybe('registerLine')?.id,
    ),
  );

  final String? keepsake;
  final bool hasKindTruth;

  /// The kind truth is found when this holds.
  final Cond kindTruthWhen;

  /// The EMF source that gives the strip with seven beats.
  final String? sevenBeatSource;

  /// Keys of the text file.
  final String? housePage, registerLine;

  @override
  Map<String, Object?> toJson() => {
    'keepsake': ?keepsake,
    'hasKindTruth': ?onlyTrue(hasKindTruth),
    'kindTruthWhen': kindTruthWhen.toJson(),
    'sevenBeatSource': ?sevenBeatSource,
    'housePage': ?housePage,
    'registerLine': ?registerLine,
  };
}
