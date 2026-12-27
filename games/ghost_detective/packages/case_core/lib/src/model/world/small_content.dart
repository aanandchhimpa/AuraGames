/// The small content around the cases: letters, second-hand objects, steps
/// of the big board, cabinet puzzles and decorations (03, section 5.13).
library;

import '../../condition/condition.dart';
import '../../json/json_reader.dart';
import '../basics.dart';
import '../case_file.dart';
import '../case_links.dart';
import '../data.dart';
import '../ids.dart';
import '../puzzle.dart';
import '../reading_checks.dart';
import '../readings.dart';

/// The letter of a day: one reading, one question, some answers.
class Letter extends ModelData {
  const Letter({
    required this.id,
    this.strip,
    this.trace,
    this.wave,
    this.answers = const [],
    required this.right,
  });

  static Letter read(JsonNode node) => node.object((r) {
    final strip = r.maybe('strip');
    final trace = r.maybe('trace');
    final wave = r.maybe('wave');
    return Letter(
      id: r.id('id'),
      strip: strip == null ? null : EmfSource.read(strip),
      trace: trace == null ? null : UvTrace.read(trace),
      wave: wave == null ? null : RadioMessage.read(wave),
      answers: r.list('answers', (item) => item.id),
      right: r.id('right'),
    );
  });

  /// The place of every reading in a letter: the sheet itself.
  static const String place = 'letter';

  /// Such as `l014`.
  final String id;

  /// The reading in the letter: a strip, a UV trace or a radio wave.
  final EmfSource? strip;
  final UvTrace? trace;
  final RadioMessage? wave;

  /// What the player can answer. The words are in the text file.
  final List<String> answers;

  /// One of [answers].
  final String right;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'strip': ?strip?.toJson(),
    'trace': ?trace?.toJson(),
    'wave': ?wave?.toJson(),
    'answers': ?unlessEmpty(answers),
    'right': right,
  };
}

/// An object from the second-hand shop. It has a small mystery in the form
/// of a parcel.
class SecondHand extends ModelData {
  const SecondHand({
    required this.id,
    required this.chapter,
    required this.price,
    required this.mystery,
  });

  static SecondHand read(JsonNode node) => node.object(
    (r) => SecondHand(
      id: r.id('id'),
      chapter: r.integer('chapter'),
      price: _price(r),
      mystery: CaseFile.read(r.node('mystery')),
    ),
  );

  /// Such as `g03`.
  final String id;
  final int chapter;

  /// In points. The amount is in the catalogue file, never in code.
  final int price;

  /// A case of kind parcel with one pane.
  final CaseFile mystery;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'chapter': chapter,
    'price': price,
    'mystery': mystery.toJson(),
  };
}

/// One step of the big board. It has the form of a parcel. Its pane may
/// take two proofs of one kind (`Pane.onlyKind`).
class BoardStep extends ModelData {
  const BoardStep({
    required this.id,
    required this.storyCase,
    required this.puzzle,
  });

  static BoardStep read(JsonNode node) => node.object(
    (r) => BoardStep(
      id: r.id('id'),
      storyCase: r.id('storyCase'),
      puzzle: CaseFile.read(r.node('puzzle')),
    ),
  );

  /// Such as `b01`.
  final String id;

  /// The step opens when this story case is finished.
  final String storyCase;

  /// A case of kind parcel with one pane.
  final CaseFile puzzle;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'storyCase': storyCase,
    'puzzle': puzzle.toJson(),
  };
}

/// One board of the locked cabinet.
class CabinetPuzzle extends ModelData {
  const CabinetPuzzle({
    required this.id,
    required this.chapter,
    required this.puzzle,
  });

  static CabinetPuzzle read(JsonNode node) => node.object(
    (r) => CabinetPuzzle(
      id: r.id('id'),
      chapter: r.integer('chapter'),
      puzzle: Puzzle.read(r.node('puzzle')),
    ),
  );

  /// Such as `z014`.
  final String id;
  final int chapter;

  /// It stands alone: no clue cards, no clue hotspots, no gains. Its level
  /// decides the points.
  final Puzzle puzzle;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'chapter': chapter,
    'puzzle': puzzle.toJson(),
  };
}

/// The classes of the catalogue (07, section 3.2).
enum DecorationKind { small, lamp, rug, wallpaper }

/// A price in points. It is not below zero.
int _price(JsonReader r) {
  final node = r.node('price');
  if (node.integer.isNegative) {
    node.fail('is ${node.integer}, but a price must not be negative');
  }
  return node.integer;
}

/// A thing for the office from the catalogue.
class Decoration extends ModelData {
  const Decoration({
    required this.id,
    required this.chapter,
    required this.kind,
    required this.place,
    this.colourSets = const [],
    required this.price,
    this.isGift = false,
  });

  static Decoration read(JsonNode node) => node.object(
    (r) => Decoration(
      id: r.id('id'),
      chapter: r.integer('chapter'),
      kind: r.oneOf('kind', DecorationKind.values),
      place: r.id('place'),
      colourSets: r.list('colourSets', (item) => item.id),
      price: _price(r),
      isGift: r.flag('isGift'),
    ),
  );

  final String id;
  final int chapter;

  /// The class of the catalogue.
  final DecorationKind kind;

  /// The place in the office.
  final String place;
  final List<String> colourSets;

  /// In points. The amount is in the catalogue file, never in code.
  final int price;

  /// The player gets it without paying.
  final bool isGift;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'chapter': chapter,
    'kind': kind.name,
    'place': place,
    'colourSets': ?unlessEmpty(colourSets),
    'price': price,
    'isGift': ?onlyTrue(isGift),
  };
}

void _idKind(
  List<JsonDataException> problems,
  String file,
  String place,
  String id,
  ContentIdKind wanted,
  String what,
) {
  if (ContentIdKind.of(id) != wanted) {
    problems.add(
      JsonDataException(
        file,
        place,
        'is "$id", but the id of $what looks like ${wanted.format(1)}',
      ),
    );
  }
}

/// The link problems of the case at [place], which must be a parcel.
void _parcel(
  List<JsonDataException> problems,
  String file,
  String place,
  CaseFile c,
  String what, {
  bool boardStep = false,
}) {
  if (c.kind != CaseKind.parcel) {
    problems.add(
      JsonDataException(
        file,
        '$place.kind',
        'is "${c.kind.name}", but $what has the form of a parcel',
      ),
    );
  }
  for (final p in findLinkProblems(c, file: file, boardStep: boardStep)) {
    final inner = p.place.isEmpty ? place : '$place.${p.place}';
    problems.add(JsonDataException(file, inner, p.problem));
  }
}

/// The problems of [letter]. Empty if there is none.
List<JsonDataException> findLetterProblems(
  Letter letter, {
  required String file,
}) {
  final problems = <JsonDataException>[];
  _idKind(problems, file, 'id', letter.id, ContentIdKind.letter, 'a letter');
  void problem(String place, String text) =>
      problems.add(JsonDataException(file, place, text));
  // A letter is one sheet. It has no rooms, people, ghosts, circuits or
  // cards, and nothing in it waits for a condition.
  void sheet(String at, String place) {
    if (place != Letter.place) {
      problem(
        '$at.place',
        'is "$place", but the place of a reading in a letter is '
            '"${Letter.place}"',
      );
    }
  }

  void own(String at, String? card) {
    if (card != null && card != letter.id) {
      problem(
        '$at.card',
        'is "$card", but in a letter it is the id of the letter, '
            '"${letter.id}"',
      );
    }
  }

  void none(String at, Object? value, String what) {
    if (value != null) problem(at, 'is given, but a letter has no $what');
  }

  void open(String at, Cond when) {
    if (when is! Always) {
      problem(
        '$at.activeWhen',
        'must be {}: nothing in a letter waits for a condition',
      );
    }
  }

  final strip = letter.strip;
  if (strip != null) {
    sheet('strip', strip.place);
    own('strip', strip.card);
    none('strip.ghost', strip.ghost, 'ghost');
    none('strip.humCircuit', strip.humCircuit, 'circuit');
    none('strip.humCard', strip.humCard, 'cards');
    open('strip', strip.activeWhen);
    checkSourceAlone(strip, 'strip', problem);
  }
  final trace = letter.trace;
  if (trace != null) {
    sheet('trace', trace.place);
    own('trace', trace.card);
    for (var i = 0; i < trace.layers.length; i++) {
      none('trace.layers[$i].person', trace.layers[i].person, 'people');
    }
    open('trace', trace.activeWhen);
  }
  final wave = letter.wave;
  if (wave != null) {
    own('wave', wave.card);
    none('wave.ghost', wave.ghost, 'ghost');
    none('wave.rooms', unlessEmpty(wave.rooms), 'rooms');
    none('wave.weakRooms', unlessEmpty(wave.weakRooms), 'rooms');
    none('wave.askLimit', wave.askLimit, 'questions');
    open('wave', wave.activeWhen);
    checkVoiceAlone(wave, 'wave', problem);
  }
  final readings = [letter.strip, letter.trace, letter.wave].nonNulls.length;
  if (readings != 1) {
    problems.add(
      JsonDataException(
        file,
        '',
        'has $readings readings, but a letter has exactly one: a strip, a '
            'trace or a wave',
      ),
    );
  }
  final seen = <String>{};
  for (var i = 0; i < letter.answers.length; i++) {
    if (!seen.add(letter.answers[i])) {
      problems.add(
        JsonDataException(
          file,
          'answers[$i]',
          'is "${letter.answers[i]}", but this answer is already in the list',
        ),
      );
    }
  }
  if (!seen.contains(letter.right)) {
    problems.add(
      JsonDataException(
        file,
        'right',
        'names "${letter.right}", but there is no such answer in this letter',
      ),
    );
  }
  return problems;
}

/// The problems of [object] and of its mystery. Empty if there is none.
List<JsonDataException> findSecondHandProblems(
  SecondHand object, {
  required String file,
}) {
  final problems = <JsonDataException>[];
  _idKind(
    problems,
    file,
    'id',
    object.id,
    ContentIdKind.goods,
    'a second-hand object',
  );
  _parcel(problems, file, 'mystery', object.mystery, 'a second-hand object');
  return problems;
}

/// The problems of [step] and of its puzzle. Empty if there is none.
List<JsonDataException> findBoardStepProblems(
  BoardStep step, {
  required String file,
}) {
  final problems = <JsonDataException>[];
  _idKind(
    problems,
    file,
    'id',
    step.id,
    ContentIdKind.boardStep,
    'a board '
        'step',
  );
  _idKind(
    problems,
    file,
    'storyCase',
    step.storyCase,
    ContentIdKind.story,
    'a story case',
  );
  _parcel(
    problems,
    file,
    'puzzle',
    step.puzzle,
    'a step of the big board',
    boardStep: true,
  );
  return problems;
}

/// The problems of [board]. Empty if there is none.
List<JsonDataException> findCabinetProblems(
  CabinetPuzzle board, {
  required String file,
}) {
  final problems = <JsonDataException>[];
  _idKind(
    problems,
    file,
    'id',
    board.id,
    ContentIdKind.cabinet,
    'a cabinet puzzle',
  );
  void alone(String key, bool empty) {
    if (!empty) {
      problems.add(
        JsonDataException(
          file,
          'puzzle.$key',
          'is given, but a cabinet puzzle stands alone: it has no case',
        ),
      );
    }
  }

  alone('clueCards', board.puzzle.clueCards.isEmpty);
  alone('clueHotspots', board.puzzle.clueHotspots.isEmpty);
  alone('gives', board.puzzle.gives.isEmpty);
  if (board.puzzle.opensWhen is! Always) {
    problems.add(
      JsonDataException(
        file,
        'puzzle.opensWhen',
        'must be {}: a cabinet puzzle of an open chapter is always free',
      ),
    );
  }
  return problems;
}

/// The problems of the decorations of the catalogue. Empty if there is
/// none. An unknown class and a negative price are errors of reading.
List<JsonDataException> findDecorationProblems(
  List<Decoration> decorations, {
  required String file,
}) {
  final problems = <JsonDataException>[];
  final seen = <String, int>{};
  for (var i = 0; i < decorations.length; i++) {
    final id = decorations[i].id;
    final first = seen[id];
    if (first != null) {
      problems.add(
        JsonDataException(
          file,
          '[$i].id',
          'is "$id", but this id is already used at [$first].id',
        ),
      );
    } else {
      seen[id] = i;
    }
  }
  return problems;
}
