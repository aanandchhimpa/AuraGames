/// What the tools can find: EMF sources, UV traces, radio messages and
/// answers, and views of the Memory glass (03, section 5.6).
library;

import '../condition/condition.dart';
import '../json/json_reader.dart';
import 'basics.dart';
import 'data.dart';

/// The shape of a UV mark.
enum UvForm {
  print,
  glove,
  wipe,
  cleanShape,
  glue,
  ink,
  footprint,
  smoke,
  ring,
  drops,
  writing,
}

/// What a UV mark is made of. The light filters use it.
enum UvStuff {
  hand,
  ink,
  glue,
  soap,
  dust,
  sugar,
  wax,
  pencil,
  chalk,
  smoke,
  flour,
}

/// A thing that moves the needle of the EMF meter.
class EmfSource extends ModelData {
  const EmfSource({
    required this.id,
    required this.place,
    required this.x,
    required this.y,
    required this.reach,
    required this.height,
    this.feeling,
    this.ghost,
    this.beats,
    this.humCircuit,
    this.humHeight,
    this.card,
    this.humCard,
    this.activeWhen = const Always(),
  });

  static EmfSource read(JsonNode node) => node.object(
    (r) => EmfSource(
      id: r.id('id'),
      place: r.id('place'),
      x: r.integer('x'),
      y: r.integer('y'),
      reach: r.integer('reach'),
      height: r.integer('height'),
      feeling: r.maybe('feeling')?.oneOf(Feeling.values),
      ghost: r.maybe('ghost')?.id,
      beats: r.maybe('beats')?.integer,
      humCircuit: r.maybe('humCircuit')?.id,
      humHeight: r.maybe('humHeight')?.integer,
      card: r.maybe('card')?.id,
      humCard: r.maybe('humCard')?.id,
      activeWhen: Cond.read(r.node('activeWhen')),
    ),
  );

  final String id;

  /// A room or a close-up.
  final String place;
  final int x, y, reach;

  /// 0 to 5. 0 is a silent thing.
  final int height;
  final Feeling? feeling;

  /// The ghost gives the beats.
  final String? ghost;

  /// The beats of this source, if they are not those of [ghost]. The thing
  /// with seven beats has 7 here, and no ghost of the case.
  final int? beats;

  /// The strip has square teeth while this circuit is on.
  final String? humCircuit;

  /// The height of the strip while the hum is on. Null: the same as
  /// [height].
  final int? humHeight;

  /// The card of the clean strip. Null: the needle moves, but no strip
  /// becomes a card.
  final String? card;

  /// The card of the strip with hum.
  final String? humCard;
  final Cond activeWhen;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'place': place,
    'x': x,
    'y': y,
    'reach': reach,
    'height': height,
    'feeling': ?feeling?.name,
    'ghost': ?ghost,
    'beats': ?beats,
    'humCircuit': ?humCircuit,
    'humHeight': ?humHeight,
    'card': ?card,
    'humCard': ?humCard,
    'activeWhen': activeWhen.toJson(),
  };
}

/// Marks that only the UV light shows.
class UvTrace extends ModelData {
  const UvTrace({
    required this.id,
    required this.place,
    this.layers = const [],
    required this.frame,
    required this.card,
    this.activeWhen = const Always(),
  });

  static UvTrace read(JsonNode node) => node.object(
    (r) => UvTrace(
      id: r.id('id'),
      place: r.id('place'),
      layers: r.list('layers', UvLayer.read),
      frame: Area.read(r.node('frame')),
      card: r.id('card'),
      activeWhen: Cond.read(r.node('activeWhen')),
    ),
  );

  final String id;

  /// A room or a close-up.
  final String place;

  /// From bottom to top. The mark on top came last.
  final List<UvLayer> layers;

  /// This area must be inside the photo.
  final Area frame;
  final String card;
  final Cond activeWhen;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'place': place,
    'layers': ?jsonOf(layers),
    'frame': frame.toJson(),
    'card': card,
    'activeWhen': activeWhen.toJson(),
  };
}

/// One mark of a UV trace.
class UvLayer extends ModelData {
  const UvLayer({
    required this.form,
    this.old = false,
    this.person,
    required this.file,
    required this.stuff,
  });

  static UvLayer read(JsonNode node) => node.object(
    (r) => UvLayer(
      form: r.oneOf('form', UvForm.values),
      old: r.flag('old'),
      person: r.maybe('person')?.id,
      file: r.string('file'),
      stuff: r.oneOf('stuff', UvStuff.values),
    ),
  );

  final UvForm form;

  /// An old mark shows only after the light is held still.
  final bool old;
  final String? person;
  final String file;
  final UvStuff stuff;

  @override
  Map<String, Object?> toJson() => {
    'form': form.name,
    'old': ?onlyTrue(old),
    'person': ?person,
    'file': file,
    'stuff': stuff.name,
  };
}

/// A message on the radio, in pieces.
class RadioMessage extends ModelData {
  const RadioMessage({
    required this.id,
    this.ghost,
    this.rooms = const [],
    this.weakRooms = const [],
    this.isStation = false,
    this.pieces = const [],
    this.order = const [],
    this.behind = const [],
    this.card,
    this.askLimit,
    this.activeWhen = const Always(),
  });

  static RadioMessage read(JsonNode node) => node.object(
    (r) => RadioMessage(
      id: r.id('id'),
      ghost: r.maybe('ghost')?.id,
      rooms: r.list('rooms', (item) => item.id),
      weakRooms: r.list('weakRooms', (item) => item.id),
      isStation: r.flag('isStation'),
      pieces: r.list('pieces', VoicePiece.read),
      order: r.list('order', (item) => item.integer),
      behind: r.list('behind', SoundSign.read),
      card: r.maybe('card')?.id,
      askLimit: _askLimit(r.maybe('askLimit')),
      activeWhen: Cond.read(r.node('activeWhen')),
    ),
  );

  static int? _askLimit(JsonNode? node) {
    if (node != null && node.integer < 1) {
      node.fail('is ${node.integer}, but must be at least 1');
    }
    return node?.integer;
  }

  final String id;

  /// The ghost that speaks. None for a station.
  final String? ghost;

  /// The rooms where the message is clear. Only there it becomes a card.
  final List<String> rooms;

  /// The rooms where the voice is weak: the same pieces at the same places
  /// of the dial, but with gaps in the words, and no card. So the player
  /// learns that the voice is nearer to another room. Not for a station.
  final List<String> weakRooms;

  /// A station is the same in every room. It is not a ghost.
  final bool isStation;
  final List<VoicePiece> pieces;

  /// The ids of all pieces in the right order, each once.
  final List<int> order;

  /// Sounds behind the voice.
  final List<SoundSign> behind;

  /// The radio card of the whole message. A voice must have one. A station
  /// may have none.
  final String? card;

  /// How many questions the voice answers in one visit of a room. Then it
  /// needs a rest, and says its `rest` line, until the player has a new
  /// card or comes into the room again. Null: no limit. Not for a station.
  final int? askLimit;
  final Cond activeWhen;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'ghost': ?ghost,
    'rooms': ?unlessEmpty(rooms),
    'weakRooms': ?unlessEmpty(weakRooms),
    'isStation': ?onlyTrue(isStation),
    'pieces': ?jsonOf(pieces),
    'order': ?unlessEmpty(order),
    'behind': ?jsonOf(behind),
    'card': ?card,
    'askLimit': ?askLimit,
    'activeWhen': activeWhen.toJson(),
  };
}

/// One piece of a message at one place on the dial.
class VoicePiece extends ModelData {
  const VoicePiece({
    required this.id,
    required this.dial,
    required this.leftEnd,
    required this.rightEnd,
  });

  static VoicePiece read(JsonNode node) => node.object(
    (r) => VoicePiece(
      id: r.integer('id'),
      dial: _onDial(r.node('dial')),
      leftEnd: _onDial(r.node('leftEnd')),
      rightEnd: _onDial(r.node('rightEnd')),
    ),
  );

  /// The dial and the wave ends have one unit: a whole number from 0 to
  /// [dialMax].
  static int _onDial(JsonNode node) {
    final value = node.integer;
    if (value < 0 || value > dialMax) {
      node.fail('is $value, but must be from 0 to $dialMax');
    }
    return value;
  }

  /// The highest place on the dial, and the highest shape of a wave end.
  static const int dialMax = 100;

  final int id;

  /// The place on the dial, 0 to [dialMax].
  final int dial;

  /// The shapes of the wave ends, 0 to [dialMax]. 0 is flat. An end fits
  /// one partner.
  final int leftEnd, rightEnd;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'dial': dial,
    'leftEnd': leftEnd,
    'rightEnd': rightEnd,
  };
}

/// A sound behind a voice, such as bells that ring 7 times.
class SoundSign extends ModelData {
  const SoundSign(this.sound, {this.times});

  static SoundSign read(JsonNode node) => node.object(
    (r) => SoundSign(r.id('sound'), times: r.maybe('times')?.integer),
  );

  /// Such as `bells`, `train`, `rain`.
  final String sound;

  /// How often it is heard, if this can be counted.
  final int? times;

  @override
  Map<String, Object?> toJson() => {'sound': sound, 'times': ?times};
}

/// What a ghost says when the player asks about a card or a finding.
class RadioAnswer extends ModelData {
  const RadioAnswer({
    required this.ghost,
    required this.about,
    required this.question,
    this.card,
    this.activeWhen = const Always(),
  });

  static RadioAnswer read(JsonNode node) => node.object(
    (r) => RadioAnswer(
      ghost: r.id('ghost'),
      about: r.id('about'),
      question: r.oneOf('question', Question.values),
      card: r.maybe('card')?.id,
      activeWhen: Cond.read(r.node('activeWhen')),
    ),
  );

  final String ghost;

  /// A card or a finding.
  final String about;
  final Question question;

  /// The radio card. Null: only a line of text. Two answers may give the
  /// same card.
  final String? card;
  final Cond activeWhen;

  @override
  Map<String, Object?> toJson() => {
    'ghost': ghost,
    'about': about,
    'question': question.name,
    'card': ?card,
    'activeWhen': activeWhen.toJson(),
  };
}

/// What the Memory glass shows at one place: the same place at a past
/// moment. The tool waits for the owner's yes (03, section 13.2).
class GlassView extends ModelData {
  const GlassView({
    required this.id,
    required this.place,
    required this.picture,
    required this.frame,
    required this.card,
    this.activeWhen = const Always(),
  });

  static GlassView read(JsonNode node) => node.object(
    (r) => GlassView(
      id: r.id('id'),
      place: r.id('place'),
      picture: r.string('picture'),
      frame: Area.read(r.node('frame')),
      card: r.id('card'),
      activeWhen: Cond.read(r.node('activeWhen')),
    ),
  );

  final String id;

  /// A room or a close-up.
  final String place;

  /// The second picture of the place.
  final String picture;

  /// The part that is different. The plate must cover it.
  final Area frame;
  final String card;
  final Cond activeWhen;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'place': place,
    'picture': picture,
    'frame': frame.toJson(),
    'card': card,
    'activeWhen': activeWhen.toJson(),
  };
}
