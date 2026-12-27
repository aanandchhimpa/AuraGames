/// The small content around the cases: letters, second-hand objects, steps
/// of the big board, cabinet puzzles and decorations (03, section 5.13).
library;

import '../../json/json_reader.dart';
import '../basics.dart';
import '../case_file.dart';
import '../case_links.dart';
import '../data.dart';
import '../ids.dart';
import '../puzzle.dart';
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
      price: r.integer('price'),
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
      kind: r.id('kind'),
      place: r.id('place'),
      colourSets: r.list('colourSets', (item) => item.id),
      price: r.integer('price'),
      isGift: r.flag('isGift'),
    ),
  );

  final String id;
  final int chapter;

  /// The class of the catalogue, such as `lamp`.
  final String kind;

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
    'kind': kind,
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
  return problems;
}
