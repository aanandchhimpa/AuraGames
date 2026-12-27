/// Room pictures, rooms, close-ups, hotspots and items (03, section 5.5).
library;

import '../condition/condition.dart';
import '../json/json_reader.dart';
import 'basics.dart';
import 'data.dart';

enum SlotSize { small, medium, large }

enum HotspotKind {
  story,
  item,
  container,
  lock,
  machine,
  switchKind,
  door,
  screen,
}

enum GainKind { item, card, equipment }

/// A dressed room as one picture with its parts. It is in the world data and
/// is used by many cases.
class RoomPicture extends ModelData {
  const RoomPicture({
    required this.id,
    required this.shell,
    required this.age,
    this.mirrored = false,
    required this.base,
    this.swaps = const [],
    this.states = const [],
    this.slots = const [],
    this.moods = const {},
  });

  static RoomPicture read(JsonNode node) => node.object(
    (r) => RoomPicture(
      id: r.id('id'),
      shell: r.id('shell'),
      age: r.integer('age'),
      mirrored: r.flag('mirrored'),
      base: r.string('base'),
      swaps: r.list('swaps', Patch.read),
      states: r.list('states', Patch.read),
      slots: r.list('slots', Slot.read),
      moods: Map.unmodifiable({
        for (final e in r.map('moods', (v) => v).entries)
          _mood(e.key, e.value): MoodLight.read(e.value),
      }),
    ),
  );

  /// The mood that the key of [value] names. An error names the key.
  static Mood _mood(String key, JsonNode value) {
    for (final mood in Mood.values) {
      if (mood.name == key) return mood;
    }
    value.fail(
      'is not a mood. The key must be one of: '
      '${Mood.values.map((m) => m.name).join(', ')}',
    );
  }

  /// Such as `r_kl2_parlour_a`.
  final String id;

  /// The kit room.
  final String shell;

  /// 1900, 1930, 1960 or 2005.
  final int age;
  final bool mirrored;

  /// The picture file.
  final String base;

  /// The furniture groups.
  final List<Patch> swaps;

  /// Such as `drawer_open`, `snow`, `covered_mirror`.
  final List<Patch> states;

  /// The places for objects.
  final List<Slot> slots;
  final Map<Mood, MoodLight> moods;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'shell': shell,
    'age': age,
    'mirrored': ?onlyTrue(mirrored),
    'base': base,
    'swaps': ?jsonOf(swaps),
    'states': ?jsonOf(states),
    'slots': ?jsonOf(slots),
    if (moods.isNotEmpty)
      'moods': {for (final e in moods.entries) e.key.name: e.value.toJson()},
  };
}

/// A rectangle of picture that lies on the base picture.
class Patch extends ModelData {
  const Patch({
    required this.id,
    required this.group,
    required this.file,
    required this.x,
    required this.y,
  });

  static Patch read(JsonNode node) => node.object(
    (r) => Patch(
      id: r.id('id'),
      group: r.id('group'),
      file: r.string('file'),
      x: r.integer('x'),
      y: r.integer('y'),
    ),
  );

  final String id;
  final String group;
  final String file;
  final int x, y;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'group': group,
    'file': file,
    'x': x,
    'y': y,
  };
}

/// A place in a room picture where a case can put an object.
class Slot extends ModelData {
  const Slot({
    required this.id,
    required this.area,
    required this.size,
    required this.tapArea,
  });

  static Slot read(JsonNode node) => node.object(
    (r) => Slot(
      id: r.id('id'),
      area: Area.read(r.node('area')),
      size: r.oneOf('size', SlotSize.values),
      tapArea: Area.read(r.node('tapArea')),
    ),
  );

  final String id;
  final Area area;
  final SlotSize size;
  final Area tapArea;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'area': area.toJson(),
    'size': size.name,
    'tapArea': tapArea.toJson(),
  };
}

/// The light of one mood: numbers, not a second picture (03, section 3.3).
class MoodLight extends ModelData {
  const MoodLight({
    required this.matrix,
    this.lights = const [],
    required this.glow,
  });

  static MoodLight read(JsonNode node) => node.object((r) {
    final matrix = r.node('matrix');
    final numbers = List<double>.unmodifiable([
      for (final item in matrix.list) item.number,
    ]);
    if (numbers.length != matrixLength) {
      matrix.fail('must have $matrixLength numbers, but has ${numbers.length}');
    }
    return MoodLight(
      matrix: numbers,
      lights: r.list('lights', SoftLight.read),
      glow: r.number('glow'),
    );
  });

  /// A colour matrix has 4 rows of 5 numbers.
  static const int matrixLength = 20;

  final List<double> matrix;
  final List<SoftLight> lights;

  /// Strength of the glow of the lamps.
  final double glow;

  @override
  Map<String, Object?> toJson() => {
    'matrix': matrix,
    'lights': ?jsonOf(lights),
    'glow': glow,
  };
}

/// One soft light of a mood, in stage pixels.
class SoftLight extends ModelData {
  const SoftLight({
    required this.x,
    required this.y,
    required this.radius,
    required this.colour,
    required this.strength,
  });

  static SoftLight read(JsonNode node) => node.object(
    (r) => SoftLight(
      x: r.integer('x'),
      y: r.integer('y'),
      radius: r.integer('radius'),
      colour: _colour(r.node('colour')),
      strength: r.number('strength'),
    ),
  );

  static final RegExp _hex = RegExp(r'^[0-9a-fA-F]{6}$');

  static String _colour(JsonNode node) {
    final text = node.string;
    if (!_hex.hasMatch(text)) {
      node.fail('must be 6 hex digits such as ffd9a0, but is "$text"');
    }
    return text;
  }

  final int x, y, radius;

  /// 6 hex digits: red, green, blue. Such as `ffd9a0`.
  final String colour;
  final double strength;

  @override
  Map<String, Object?> toJson() => {
    'x': x,
    'y': y,
    'radius': radius,
    'colour': colour,
    'strength': strength,
  };
}

/// A room of one case.
class Room extends ModelData {
  const Room({
    required this.id,
    required this.picture,
    required this.mapX,
    required this.mapY,
    this.left,
    this.right,
    this.opensWhen = const Always(),
    this.mood,
    this.swapsOn = const [],
    this.statesOn = const [],
    this.objects = const [],
    this.hotspots = const [],
  });

  static Room read(JsonNode node) => node.object(
    (r) => Room(
      id: r.id('id'),
      picture: r.id('picture'),
      mapX: r.integer('mapX'),
      mapY: r.integer('mapY'),
      left: r.maybe('left')?.id,
      right: r.maybe('right')?.id,
      opensWhen: Cond.read(r.node('opensWhen')),
      mood: r.maybe('mood')?.oneOf(Mood.values),
      swapsOn: r.list('swapsOn', (item) => item.id),
      statesOn: r.list('statesOn', StateRule.read),
      objects: r.list('objects', PlacedObject.read),
      hotspots: r.list('hotspots', Hotspot.read),
    ),
  );

  final String id;

  /// The id of a [RoomPicture].
  final String picture;
  final int mapX, mapY;

  /// The rooms for the side arrows.
  final String? left, right;
  final Cond opensWhen;

  /// The light of this room. Null: the mood of the case.
  final Mood? mood;

  /// Ids of the swap patches that are on.
  final List<String> swapsOn;
  final List<StateRule> statesOn;
  final List<PlacedObject> objects;

  /// At most 8. The studio tool checks the number.
  final List<Hotspot> hotspots;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'picture': picture,
    'mapX': mapX,
    'mapY': mapY,
    'left': ?left,
    'right': ?right,
    'opensWhen': opensWhen.toJson(),
    'mood': ?mood?.name,
    'swapsOn': ?unlessEmpty(swapsOn),
    'statesOn': ?jsonOf(statesOn),
    'objects': ?jsonOf(objects),
    'hotspots': ?jsonOf(hotspots),
  };
}

/// A state patch that is on while a condition holds.
class StateRule extends ModelData {
  const StateRule({required this.patch, required this.when});

  static StateRule read(JsonNode node) => node.object(
    (r) => StateRule(patch: r.id('patch'), when: Cond.read(r.node('when'))),
  );

  /// The id of a state patch of the room picture.
  final String patch;
  final Cond when;

  @override
  Map<String, Object?> toJson() => {'patch': patch, 'when': when.toJson()};
}

/// The picture of an object in a slot of the room.
class PlacedObject extends ModelData {
  const PlacedObject({
    required this.object,
    required this.slot,
    this.state,
    required this.when,
  });

  static PlacedObject read(JsonNode node) => node.object(
    (r) => PlacedObject(
      object: r.string('object'),
      slot: r.id('slot'),
      state: r.maybe('state')?.string,
      when: Cond.read(r.node('when')),
    ),
  );

  /// The picture of the object.
  final String object;

  /// The id of a slot of the room picture.
  final String slot;

  /// Which form of the object is shown, such as `open`.
  final String? state;

  /// The object is seen while this holds.
  final Cond when;

  @override
  Map<String, Object?> toJson() => {
    'object': object,
    'slot': slot,
    'state': ?state,
    'when': when.toJson(),
  };
}

/// A view of one thing from near. It has its own picture.
class CloseUp extends ModelData {
  const CloseUp({
    required this.id,
    required this.picture,
    required this.parentRoom,
    this.states = const [],
    this.statesOn = const [],
    this.hotspots = const [],
  });

  static CloseUp read(JsonNode node) => node.object(
    (r) => CloseUp(
      id: r.id('id'),
      picture: r.string('picture'),
      parentRoom: r.id('parentRoom'),
      states: r.list('states', Patch.read),
      statesOn: r.list('statesOn', StateRule.read),
      hotspots: r.list('hotspots', Hotspot.read),
    ),
  );

  final String id;
  final String picture;
  final String parentRoom;

  /// The state patches of this picture, such as `drawer_open` or
  /// `key_gone`. A close-up has no room picture, so they are here.
  final List<Patch> states;

  /// Which of [states] are on, and when.
  final List<StateRule> statesOn;
  final List<Hotspot> hotspots;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'picture': picture,
    'parentRoom': parentRoom,
    'states': ?jsonOf(states),
    'statesOn': ?jsonOf(statesOn),
    'hotspots': ?jsonOf(hotspots),
  };
}

/// A thing that can be tapped.
class Hotspot extends ModelData {
  const Hotspot({
    required this.id,
    required this.area,
    required this.kind,
    this.target,
    this.activeWhen = const Always(),
    this.needs = const Always(),
    this.needsItem,
    this.gives = const [],
  });

  static Hotspot read(JsonNode node) => node.object(
    (r) => Hotspot(
      id: r.id('id'),
      area: Area.read(r.node('area')),
      kind: r.oneOf('kind', HotspotKind.values),
      target: r.maybe('target')?.id,
      activeWhen: Cond.read(r.node('activeWhen')),
      needs: Cond.read(r.node('needs')),
      needsItem: r.maybe('needsItem')?.id,
      gives: r.list('gives', Gain.read),
    ),
  );

  final String id;

  /// At least 150 x 150 stage pixels. The studio tool checks the size.
  final Area area;
  final HotspotKind kind;

  /// A close-up (container), a puzzle (lock, machine), a room (door), a
  /// circuit (switchKind) or an office screen (screen). A lock that opens
  /// with a key has no puzzle: it has [needsItem] or [needs] instead.
  final String? target;
  final Cond activeWhen;

  /// While this does not hold, the tap gives the text for "not yet".
  final Cond needs;
  final String? needsItem;
  final List<Gain> gives;

  /// The puzzle whose end closes this hotspot: the target of a lock or a
  /// machine. Null for every other hotspot.
  String? get closedByPuzzle =>
      kind == HotspotKind.lock || kind == HotspotKind.machine ? target : null;

  /// Whether a tap can still reach this hotspot. A lock or machine whose
  /// puzzle is solved or skipped takes no more taps. So a thing behind it,
  /// on the same area, gets them.
  bool takesTaps(CondFacts facts) {
    final puzzle = closedByPuzzle;
    return puzzle == null || !facts.puzzleDone(puzzle);
  }

  /// Whether this hotspot is the thing behind [other]: it is active only
  /// when the puzzle of that lock or machine is done.
  bool isBehind(Hotspot other) {
    final puzzle = other.closedByPuzzle;
    return puzzle != null && activeWhen.requires(PuzzleDone(puzzle));
  }

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'area': area.toJson(),
    'kind': kind.name,
    'target': ?target,
    'activeWhen': activeWhen.toJson(),
    'needs': needs.toJson(),
    'needsItem': ?needsItem,
    'gives': ?jsonOf(gives),
  };
}

/// An item, a card or a tool that the player gets.
class Gain extends ModelData {
  const Gain(this.kind, this.id);

  static Gain read(JsonNode node) => node.object((r) {
    final kind = r.oneOf('kind', GainKind.values);
    final id = r.node('id');
    // A tool is not a thing of the case. Its id is a name of [Equipment].
    if (kind == GainKind.equipment) id.oneOf(Equipment.values);
    return Gain(kind, id.id);
  });

  final GainKind kind;

  /// An item or a card of the case, or a name of [Equipment].
  final String id;

  /// The tool, if this gain is one.
  Equipment? get equipment =>
      kind == GainKind.equipment ? Equipment.values.byName(id) : null;

  @override
  Map<String, Object?> toJson() => {'kind': kind.name, 'id': id};
}

/// A thing for the bag.
class Item extends ModelData {
  const Item({
    required this.id,
    required this.picture,
    this.usedAt = const [],
    this.opensPuzzle,
    this.combinesWith,
    this.makes,
    this.examineGives = const [],
    this.isEvidence = false,
  });

  static Item read(JsonNode node) => node.object(
    (r) => Item(
      id: r.id('id'),
      picture: r.string('picture'),
      usedAt: r.list('usedAt', (item) => item.id),
      opensPuzzle: r.maybe('opensPuzzle')?.id,
      combinesWith: r.maybe('combinesWith')?.id,
      makes: r.maybe('makes')?.id,
      examineGives: r.list('examineGives', Gain.read),
      isEvidence: r.flag('isEvidence'),
    ),
  );

  final String id;
  final String picture;

  /// Hotspot ids. The item leaves the bag after the last one. An item that
  /// the Farewell uses stays until the Farewell (`Farewell.items`).
  final List<String> usedAt;

  /// A puzzle that the item opens when it is used at one of [usedAt], such
  /// as torn paper on a table. The hotspot keeps its own kind for a tap.
  /// The item leaves the bag when the puzzle is solved or skipped.
  final String? opensPuzzle;

  /// The other item, and the item that the two make.
  final String? combinesWith, makes;
  final List<Gain> examineGives;
  final bool isEvidence;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'picture': picture,
    'usedAt': ?unlessEmpty(usedAt),
    'opensPuzzle': ?opensPuzzle,
    'combinesWith': ?combinesWith,
    'makes': ?makes,
    'examineGives': ?jsonOf(examineGives),
    'isEvidence': ?onlyTrue(isEvidence),
  };
}
