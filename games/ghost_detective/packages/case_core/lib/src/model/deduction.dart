/// Findings, the table and the lantern (03, sections 5.8 and 5.9).
library;

import '../condition/condition.dart';
import '../json/json_reader.dart';
import 'basics.dart';
import 'data.dart';

/// What the table does with a pair that is not a finding. `ownLine`: it
/// says a line of its own. The pair is not folded away, and nothing opens.
enum PairResult { knownAlready, seemsToFit, toLantern, ownLine }

/// Two cards or findings. In JSON it is a list of two ids: `["M4", "C8"]`.
class Pair extends ModelData {
  const Pair(this.a, this.b);

  static Pair read(JsonNode node) {
    final items = node.list;
    if (items.length != 2) node.fail('must be a list of two ids');
    return Pair(items[0].id, items[1].id);
  }

  final String a, b;

  /// The order does not matter on the table and in the lantern.
  bool sameAs(Pair other) =>
      (a == other.a && b == other.b) || (a == other.b && b == other.a);

  bool has(String id) => a == id || b == id;

  @override
  List<Object?> toJson() => [a, b];
}

/// What the player concludes from two cards on the table.
class Finding extends ModelData {
  const Finding({
    required this.id,
    required this.stamp,
    this.pairs = const [],
    this.mainConflict = false,
    this.optional = false,
  });

  static Finding read(JsonNode node) => node.object(
    (r) => Finding(
      id: r.id('id'),
      stamp: r.oneOf('stamp', StampRule.values),
      pairs: r.list('pairs', Pair.read),
      mainConflict: r.flag('mainConflict'),
      optional: r.flag('optional'),
    ),
  );

  final String id;
  final StampRule stamp;

  /// All accepted pairs. The first is the normal one.
  final List<Pair> pairs;
  final bool mainConflict;
  final bool optional;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'stamp': stamp.name,
    'pairs': ?jsonOf(pairs),
    'mainConflict': ?onlyTrue(mainConflict),
    'optional': ?onlyTrue(optional),
  };
}

/// What the table says to a pair that is not a finding.
class PairNote extends ModelData {
  const PairNote({required this.pair, required this.result, this.line});

  static PairNote read(JsonNode node) => node.object(
    (r) => PairNote(
      pair: Pair.read(r.node('pair')),
      result: r.oneOf('result', PairResult.values),
      line: r.maybe('line')?.id,
    ),
  );

  final Pair pair;
  final PairResult result;

  /// The key of the line in the text file. A note with the result
  /// `ownLine` must have one.
  final String? line;

  @override
  Map<String, Object?> toJson() => {
    'pair': pair.toJson(),
    'result': result.name,
    'line': ?line,
  };
}

/// One pane of the lantern: a question with its answers.
class Pane extends ModelData {
  const Pane({
    required this.id,
    this.opensWhen = const Always(),
    this.answers = const [],
    required this.right,
    this.firstProof,
    this.onlyKind,
    this.crossOuts = const [],
    this.validPairs = const [],
    this.natural = const [],
  });

  static Pane read(JsonNode node) => node.object(
    (r) => Pane(
      id: r.id('id'),
      opensWhen: Cond.read(r.node('opensWhen')),
      answers: r.list('answers', Answer.read),
      right: r.id('right'),
      firstProof: r.maybe('firstProof')?.id,
      onlyKind: r.maybe('onlyKind')?.oneOf(ProofKind.values),
      crossOuts: r.list('crossOuts', CrossOut.read),
      validPairs: r.list('validPairs', Pair.read),
      natural: r.list('natural', NaturalPair.read),
    ),
  );

  final String id;
  final Cond opensWhen;

  /// 3 to 6, in the shown order.
  final List<Answer> answers;

  /// The id of the right answer.
  final String right;

  /// A card or finding that already lies in the first proof place when the
  /// pane opens. The tutorial uses it.
  final String? firstProof;

  /// Both proofs may be of this one kind, against the rule of two kinds.
  /// Only for a step of the big board (02, section 7.4).
  final ProofKind? onlyKind;
  final List<CrossOut> crossOuts;

  /// Written by the solver.
  final List<Pair> validPairs;

  /// The pairs that a player tries first (CR15).
  final List<NaturalPair> natural;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'opensWhen': opensWhen.toJson(),
    'answers': ?jsonOf(answers),
    'right': right,
    'firstProof': ?firstProof,
    'onlyKind': ?onlyKind?.name,
    'crossOuts': ?jsonOf(crossOuts),
    'validPairs': ?jsonOf(validPairs),
    'natural': ?jsonOf(natural),
  };
}

/// One answer of a pane. Its words are in the text file.
class Answer extends ModelData {
  const Answer(this.id, {this.personId, this.needsWitness = false});

  static Answer read(JsonNode node) => node.object(
    (r) => Answer(
      r.id('id'),
      personId: r.maybe('personId')?.id,
      needsWitness: r.flag('needsWitness'),
    ),
  );

  final String id;
  final String? personId;

  /// A wrong answer that only one more witness can cross out. If it is the
  /// only wrong answer left open, the refusal never counts as a try (02,
  /// section 7.5).
  final bool needsWitness;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'personId': ?personId,
    'needsWitness': ?onlyTrue(needsWitness),
  };
}

/// With these proofs in the two places, this answer is impossible.
class CrossOut extends ModelData {
  const CrossOut({required this.answer, required this.needs});

  static CrossOut read(JsonNode node) => node.object((r) {
    final needs = r.node('needs');
    final ids = List<String>.unmodifiable([
      for (final item in needs.list) item.id,
    ]);
    if (ids.isEmpty || ids.length > 2) {
      needs.fail('must have 1 or 2 ids, but has ${ids.length}');
    }
    return CrossOut(answer: r.id('answer'), needs: ids);
  });

  final String answer;

  /// 1 or 2 ids of cards or findings.
  final List<String> needs;

  @override
  Map<String, Object?> toJson() => {'answer': answer, 'needs': needs};
}

/// A pair that players try first, and the answer they mean with it.
class NaturalPair extends ModelData {
  const NaturalPair({required this.pair, required this.forAnswer});

  static NaturalPair read(JsonNode node) => node.object(
    (r) => NaturalPair(
      pair: Pair.read(r.node('pair')),
      forAnswer: r.id('forAnswer'),
    ),
  );

  final Pair pair;
  final String forAnswer;

  @override
  Map<String, Object?> toJson() => {
    'pair': pair.toJson(),
    'forAnswer': forAnswer,
  };
}
