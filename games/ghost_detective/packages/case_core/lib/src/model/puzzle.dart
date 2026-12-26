/// The shell of a puzzle (03, section 5.7). The rules of each type come
/// later, each in its own folder.
library;

import '../condition/condition.dart';
import '../json/json_reader.dart';
import 'data.dart';
import 'places.dart';

/// Any JSON value: null, true or false, a number, a string, a list or an
/// object.
typedef Json = Object?;

enum PuzzleType {
  numberLock,
  symbolLock,
  putInOrder,
  tornThing,
  circuit,
  scales,
  overlay,
  code,
  compareShapes,
  whoWhere,
  levers,
  planRings,
  humHunt,
  layers,
  waveEnds,
  tableLogic,
}

enum PuzzleLevel { easy, medium, hard }

/// One puzzle of a case. The model does not know what is inside [layout]
/// and [solutions]. The class of the type reads them.
class Puzzle extends ModelData {
  const Puzzle({
    required this.id,
    required this.type,
    this.twist,
    required this.level,
    required this.layout,
    this.solutions = const [],
    this.clueCards = const [],
    this.opensWhen = const Always(),
    this.gives = const [],
  });

  static Puzzle read(JsonNode node) => node.object((r) {
    final layout = r.node('layout');
    // Only checks that it is an object.
    layout.map;
    return Puzzle(
      id: r.id('id'),
      type: r.oneOf('type', PuzzleType.values),
      twist: r.maybe('twist')?.id,
      level: r.oneOf('level', PuzzleLevel.values),
      layout: _frozen(layout.value) as Map<String, Json>,
      solutions: r.list('solutions', (item) => _frozen(item.value)),
      clueCards: r.list('clueCards', (item) => item.id),
      opensWhen: Cond.read(r.node('opensWhen')),
      gives: r.list('gives', Gain.read),
    );
  });

  /// A copy of a JSON value that cannot be changed.
  static Json _frozen(Json value) => switch (value) {
    List<Json>() => List<Json>.unmodifiable(value.map(_frozen)),
    Map<String, Json>() => Map<String, Json>.unmodifiable({
      for (final e in value.entries) e.key: _frozen(e.value),
    }),
    _ => value,
  };

  final String id;
  final PuzzleType type;

  /// A named extra rule of this type.
  final String? twist;
  final PuzzleLevel level;
  final Map<String, Json> layout;

  /// Written and proved by the solver.
  final List<Json> solutions;
  final List<String> clueCards;
  final Cond opensWhen;
  final List<Gain> gives;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'type': type.name,
    'twist': ?twist,
    'level': level.name,
    'layout': layout,
    'solutions': ?unlessEmpty(solutions),
    'clueCards': ?unlessEmpty(clueCards),
    'opensWhen': opensWhen.toJson(),
    'gives': ?jsonOf(gives),
  };
}
