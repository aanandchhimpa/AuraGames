/// A whole case (03, section 5.4).
library;

import '../condition/condition.dart';
import '../json/json_reader.dart';
import 'basics.dart';
import 'cards.dart';
import 'data.dart';
import 'deduction.dart';
import 'farewell.dart';
import 'goals.dart';
import 'places.dart';
import 'puzzle.dart';
import 'readings.dart';

/// How the picture of a person looks in the journal.
enum PortraitKind { photo, silhouette, painting, letter, voice }

/// A switch of an odd file that changes a normal rule (03, section 5.14).
enum OddRule {
  noGhost,
  twoGhosts,
  fewerPanes,
  radioSilent,
  oneToolOnly,
  startsWithAnswer,
  roomsInTwoAges,
  ghostMoves,
  clientIsWrong,
  noNames,
  cardsFromOtherFile,
  goodbyeFirst,
}

/// One case as the app reads it. All text for the player is in the text
/// file.
class CaseFile extends ModelData {
  const CaseFile({
    this.format = currentFormat,
    required this.id,
    required this.rev,
    required this.kind,
    required this.chapter,
    this.address,
    required this.year,
    required this.mood,
    required this.minutes,
    this.opensWhen = const Always(),
    this.mainTools = const [],
    this.showBeats = false,
    this.ghosts = const [],
    this.oddRules = const {},
    this.askingOpens = const Always(),
    required this.startRoom,
    this.people = const [],
    this.rooms = const [],
    this.closeUps = const [],
    this.items = const [],
    this.cards = const [],
    this.circuits = const [],
    this.emf = const [],
    this.uv = const [],
    this.voices = const [],
    this.answers = const [],
    this.glass = const [],
    this.puzzles = const [],
    this.findings = const [],
    this.pairNotes = const [],
    this.panes = const [],
    this.goals = const [],
    this.triggers = const [],
    this.handbookPages = const [],
    this.farewell,
    required this.ending,
    this.closingBonus = 0,
    this.retired = const [],
  });

  /// Reads the text of a whole case file.
  factory CaseFile.parse(String source, {required String file}) =>
      read(JsonNode.parse(source, file: file));

  static CaseFile read(JsonNode node) => node.object((r) {
    final format = r.node('format');
    if (format.integer != currentFormat) {
      format.fail(
        'is ${format.integer}, but this version reads only format '
        '$currentFormat',
      );
    }
    final farewell = r.maybe('farewell');
    final kind = r.oneOf('kind', CaseKind.values);
    // Chapter 0 is "in no chapter". Only the tutorial may say so.
    final chapter = r.node('chapter');
    if (chapter.integer < 0) {
      chapter.fail('is ${chapter.integer}, but must be 0 or more');
    }
    if (chapter.integer == 0 && kind != CaseKind.tutorial) {
      chapter.fail(
        'is 0, but only a case of kind tutorial may be in no chapter',
      );
    }
    return CaseFile(
      format: format.integer,
      id: r.id('id'),
      rev: r.integer('rev'),
      kind: kind,
      chapter: chapter.integer,
      address: r.maybe('address')?.id,
      year: r.integer('year'),
      mood: r.oneOf('mood', Mood.values),
      minutes: r.integer('minutes'),
      opensWhen: Cond.read(r.node('opensWhen')),
      mainTools: _mainTools(r),
      showBeats: r.flag('showBeats'),
      ghosts: r.list('ghosts', GhostInfo.read),
      oddRules: _oddRules(r),
      askingOpens: Cond.read(r.node('askingOpens')),
      startRoom: r.id('startRoom'),
      people: r.list('people', Person.read),
      rooms: r.list('rooms', Room.read),
      closeUps: r.list('closeUps', CloseUp.read),
      items: r.list('items', Item.read),
      cards: r.list('cards', EvidenceCard.read),
      circuits: r.list('circuits', Circuit.read),
      emf: r.list('emf', EmfSource.read),
      uv: r.list('uv', UvTrace.read),
      voices: r.list('voices', RadioMessage.read),
      answers: r.list('answers', RadioAnswer.read),
      glass: r.list('glass', GlassView.read),
      puzzles: r.list('puzzles', Puzzle.read),
      findings: r.list('findings', Finding.read),
      pairNotes: r.list('pairNotes', PairNote.read),
      panes: r.list('panes', Pane.read),
      goals: r.list('goals', Goal.read),
      triggers: r.list('triggers', Trigger.read),
      handbookPages: r.list('handbookPages', HandbookPage.read),
      farewell: farewell == null ? null : Farewell.read(farewell),
      ending: Ending.read(r.node('ending')),
      closingBonus: r.maybe('closingBonus')?.integer ?? 0,
      retired: r.list('retired', Retired.read),
    );
  });

  static Set<OddRule> _oddRules(JsonReader r) {
    final rules = <OddRule>{};
    for (final item in r.nodes('oddRules')) {
      if (!rules.add(item.oneOf(OddRule.values))) {
        item.fail('is listed twice: "${item.string}"');
      }
    }
    return Set.unmodifiable(rules);
  }

  static List<ToolId> _mainTools(JsonReader r) {
    final tools = <ToolId>[];
    for (final item in r.nodes('mainTools')) {
      final tool = item.oneOf(ToolId.values);
      if (tools.contains(tool)) item.fail('is listed twice: "${tool.name}"');
      tools.add(tool);
    }
    return List.unmodifiable(tools);
  }

  /// The names of [values] in the order of their enum, whatever order they
  /// were given in. So the same set is always written the same.
  static List<String>? _inEnumOrder(Iterable<Enum> values) {
    final sorted = values.toList()..sort((a, b) => a.index - b.index);
    return unlessEmpty([for (final value in sorted) value.name]);
  }

  /// The file layout that this code reads and writes.
  static const int currentFormat = 1;

  /// Of the file layout.
  final int format;

  /// Never changes.
  final String id;

  /// Goes up with every content fix.
  final int rev;
  final CaseKind kind;

  /// 0: in no chapter. Only the tutorial.
  final int chapter;

  /// None for a parcel.
  final String? address;

  /// The age of the house.
  final int year;
  final Mood mood;

  /// The length label.
  final int minutes;
  final Cond opensWhen;

  /// For rule CR5. The order has no meaning. Each tool at most once.
  final List<ToolId> mainTools;
  final bool showBeats;

  /// 0, 1 or more.
  final List<GhostInfo> ghosts;
  final Set<OddRule> oddRules;

  /// From the start, or after pane 1.
  final Cond askingOpens;
  final String startRoom;
  final List<Person> people;
  final List<Room> rooms;
  final List<CloseUp> closeUps;
  final List<Item> items;
  final List<EvidenceCard> cards;
  final List<Circuit> circuits;
  final List<EmfSource> emf;
  final List<UvTrace> uv;
  final List<RadioMessage> voices;
  final List<RadioAnswer> answers;
  final List<GlassView> glass;
  final List<Puzzle> puzzles;
  final List<Finding> findings;
  final List<PairNote> pairNotes;
  final List<Pane> panes;
  final List<Goal> goals;
  final List<Trigger> triggers;

  /// The pages that this case adds to the handbook of the journal.
  final List<HandbookPage> handbookPages;

  /// None for a parcel.
  final Farewell? farewell;
  final Ending ending;

  /// Written by the studio tool. 0 until then. A 0 may be missing in the
  /// file, and is left out when written.
  final int closingBonus;

  /// Ids that a content fix removed (03, section 5.12).
  final List<Retired> retired;

  @override
  Map<String, Object?> toJson() => {
    'format': format,
    'id': id,
    'rev': rev,
    'kind': kind.name,
    'chapter': chapter,
    'address': ?address,
    'year': year,
    'mood': mood.name,
    'minutes': minutes,
    'opensWhen': opensWhen.toJson(),
    'mainTools': ?_inEnumOrder(mainTools),
    'showBeats': ?onlyTrue(showBeats),
    'ghosts': ?jsonOf(ghosts),
    'oddRules': ?_inEnumOrder(oddRules),
    'askingOpens': askingOpens.toJson(),
    'startRoom': startRoom,
    'people': ?jsonOf(people),
    'rooms': ?jsonOf(rooms),
    'closeUps': ?jsonOf(closeUps),
    'items': ?jsonOf(items),
    'cards': ?jsonOf(cards),
    'circuits': ?jsonOf(circuits),
    'emf': ?jsonOf(emf),
    'uv': ?jsonOf(uv),
    'voices': ?jsonOf(voices),
    'answers': ?jsonOf(answers),
    'glass': ?jsonOf(glass),
    'puzzles': ?jsonOf(puzzles),
    'findings': ?jsonOf(findings),
    'pairNotes': ?jsonOf(pairNotes),
    'panes': ?jsonOf(panes),
    'goals': ?jsonOf(goals),
    'triggers': ?jsonOf(triggers),
    'handbookPages': ?jsonOf(handbookPages),
    'farewell': ?farewell?.toJson(),
    'ending': ending.toJson(),
    'closingBonus': ?(closingBonus == 0 ? null : closingBonus),
    'retired': ?jsonOf(retired),
  };
}

/// A ghost of the case. "Is this person the ghost" is only here.
class GhostInfo extends ModelData {
  const GhostInfo({
    required this.id,
    required this.personId,
    required this.beats,
    required this.look,
    this.falseBeliefCard,
  });

  static GhostInfo read(JsonNode node) => node.object(
    (r) => GhostInfo(
      id: r.id('id'),
      personId: r.id('personId'),
      beats: _beats(r.node('beats')),
      look: r.string('look'),
      falseBeliefCard: r.maybe('falseBeliefCard')?.id,
    ),
  );

  static int _beats(JsonNode node) {
    if (node.integer < 0) {
      node.fail('is ${node.integer}, but must be 0 or more');
    }
    return node.integer;
  }

  final String id;
  final String personId;

  /// The beats of its strips. 0: the case shows no beats.
  final int beats;

  /// The set of pictures of this ghost.
  final String look;

  /// The radio card with the one thing that this ghost has wrong. A voice
  /// or an answer of this ghost gives it. Null: no radio card of this file
  /// holds a false belief, as in a file without the radio.
  final String? falseBeliefCard;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'personId': personId,
    'beats': beats,
    'look': look,
    'falseBeliefCard': ?falseBeliefCard,
  };
}

/// A page that the case adds to the handbook. Its title and its text are
/// in the text file: `handbook.<id>.title` and `handbook.<id>.body`.
class HandbookPage extends ModelData {
  const HandbookPage(this.id, {this.opensWhen = const Always()});

  static HandbookPage read(JsonNode node) => node.object(
    (r) => HandbookPage(r.id('id'), opensWhen: Cond.read(r.node('opensWhen'))),
  );

  final String id;

  /// The page can be read from then on. `{}`: from the start of the case.
  final Cond opensWhen;

  @override
  Map<String, Object?> toJson() => {'id': id, 'opensWhen': opensWhen.toJson()};
}

/// A person of the case. The name is in the text file.
class Person extends ModelData {
  const Person({
    required this.id,
    required this.portrait,
    this.facts = const [],
  });

  static Person read(JsonNode node) => node.object(
    (r) => Person(
      id: r.id('id'),
      portrait: r.oneOf('portrait', PortraitKind.values),
      facts: r.list('facts', PersonFact.read),
    ),
  );

  final String id;
  final PortraitKind portrait;
  final List<PersonFact> facts;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'portrait': portrait.name,
    'facts': ?jsonOf(facts),
  };
}

/// A fact about a person. The journal shows it when the player has the card
/// or the finding.
class PersonFact extends ModelData {
  const PersonFact(this.id, {required this.shownBy});

  static PersonFact read(JsonNode node) =>
      node.object((r) => PersonFact(r.id('id'), shownBy: r.id('shownBy')));

  final String id;

  /// A card or a finding.
  final String shownBy;

  @override
  Map<String, Object?> toJson() => {'id': id, 'shownBy': shownBy};
}

/// An electric circuit with its switch. A condition asks with `switchIs`.
class Circuit extends ModelData {
  const Circuit(this.id, {this.startsOn = false});

  static Circuit read(JsonNode node) =>
      node.object((r) => Circuit(r.id('id'), startsOn: r.flag('startsOn')));

  final String id;
  final bool startsOn;

  @override
  Map<String, Object?> toJson() => {'id': id, 'startsOn': ?onlyTrue(startsOn)};
}

/// An id of a card, item or finding that a content fix removed. A player
/// who has it then has [becomes], or nothing.
class Retired extends ModelData {
  const Retired(this.id, {this.becomes});

  static Retired read(JsonNode node) =>
      node.object((r) => Retired(r.id('id'), becomes: r.maybe('becomes')?.id));

  final String id;
  final String? becomes;

  @override
  Map<String, Object?> toJson() => {'id': id, 'becomes': ?becomes};
}
