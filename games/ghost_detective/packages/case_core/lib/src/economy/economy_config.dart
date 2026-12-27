/// The numbers of the economy (07, section 10). This is `economy.json`.
///
/// Every amount comes from the file. No amount is written in Dart code. The
/// keys are those of 07, with `_` between the words, and every key must be
/// in the file. So a number can never be missing without an error.
library;

import '../json/json_reader.dart';
import '../model/basics.dart';
import '../model/data.dart';
import '../model/puzzle.dart';

/// A seal on the results page of a file.
enum Seal {
  sharpEye('sharp_eye'),
  clearMind('clear_mind'),
  kindHeart('kind_heart');

  const Seal(this.key);

  /// The name in the file.
  final String key;
}

/// A whole number that is not below zero.
int _amount(JsonReader r, String key) {
  final node = r.node(key);
  if (node.integer < _none) {
    node.fail('is ${node.integer}, but an amount must not be below $_none');
  }
  return node.integer;
}

const int _none = 0;

/// All numbers of the economy.
class EconomyConfig extends ModelData {
  const EconomyConfig({
    required this.version,
    required this.earnFile,
    required this.earnPart,
    required this.earnSmall,
    required this.hintFile,
    required this.hintSmall,
    required this.patienceLong,
    required this.patienceShort,
    required this.ads,
    required this.afterAll,
  });

  /// Reads the text of the whole file.
  factory EconomyConfig.parse(String source, {required String file}) =>
      read(JsonNode.parse(source, file: file));

  static EconomyConfig read(JsonNode node) => node.object((r) {
    final earnFile = r.node('earn_file');
    final (hintFile, hintSmall) = r
        .node('hint_price')
        .object(
          (h) =>
              (HintPrice.read(h.node('file')), HintPrice.read(h.node('small'))),
        );
    final (patienceLong, patienceShort) = r
        .node('patience')
        .object(
          (p) =>
              (Patience.read(p.node('long')), Patience.read(p.node('short'))),
        );
    return EconomyConfig(
      version: r.integer('economy_version'),
      earnFile: earnFile.object(
        (f) => Map.unmodifiable({
          for (final kind in fileKinds)
            kind: FileEarning.read(f.node(kind.name)),
        }),
      ),
      earnPart: PartPoints.read(r.node('earn_part')),
      earnSmall: SmallPoints.read(r.node('earn_small')),
      hintFile: hintFile,
      hintSmall: hintSmall,
      patienceLong: patienceLong,
      patienceShort: patienceShort,
      ads: AdRules.read(r.node('ads')),
      afterAll: AfterAll.read(r.node('after_all')),
    );
  });

  /// The kinds of file that have a total of their own. A parcel is small
  /// content: its points are in [earnSmall].
  static const List<CaseKind> fileKinds = [
    CaseKind.tutorial,
    CaseKind.story,
    CaseKind.house,
    CaseKind.cold,
    CaseKind.odd,
  ];

  /// The version of the numbers.
  final int version;

  /// What a file of each kind pays. It has every kind of [fileKinds].
  final Map<CaseKind, FileEarning> earnFile;

  /// What one part of a file pays.
  final PartPoints earnPart;

  /// What small content pays, as one sum.
  final SmallPoints earnSmall;

  /// The prices of hints in story, cold, odd and house files.
  final HintPrice hintFile;

  /// The prices of hints in small content.
  final HintPrice hintSmall;

  /// When help becomes free in long files, and in short content.
  final Patience patienceLong, patienceShort;
  final AdRules ads;
  final AfterAll afterAll;

  @override
  Map<String, Object?> toJson() => {
    'economy_version': version,
    'earn_file': {
      for (final e in earnFile.entries) e.key.name: e.value.toJson(),
    },
    'earn_part': earnPart.toJson(),
    'earn_small': earnSmall.toJson(),
    'hint_price': {'file': hintFile.toJson(), 'small': hintSmall.toJson()},
    'patience': {
      'long': patienceLong.toJson(),
      'short': patienceShort.toJson(),
    },
    'ads': ads.toJson(),
    'after_all': afterAll.toJson(),
  };
}

/// What a file of one kind pays.
class FileEarning extends ModelData {
  const FileEarning({required this.total, required this.seals});

  static FileEarning read(JsonNode node) => node.object((r) {
    final seals = <Seal>[];
    // The list must be in the file, also if it is empty.
    for (final item in r.node('seals').list) {
      final name = item.string;
      final seal = Seal.values.where((s) => s.key == name).firstOrNull;
      if (seal == null) {
        item.fail(
          'is "$name", but must be one of: '
          '${Seal.values.map((s) => s.key).join(', ')}',
        );
      }
      if (seals.contains(seal)) item.fail('is listed twice: "$name"');
      seals.add(seal);
    }
    return FileEarning(
      total: _amount(r, 'total'),
      seals: List.unmodifiable(seals),
    );
  });

  /// All points of the file without seals.
  final int total;

  /// The seals that a file of this kind can get.
  final List<Seal> seals;

  @override
  Map<String, Object?> toJson() => {
    'total': total,
    'seals': [for (final seal in seals) seal.key],
  };
}

/// The points for one part of a file.
class PartPoints extends ModelData {
  const PartPoints({
    required this.card,
    required this.finding,
    required this.pane,
    required this.puzzle,
    required this.seal,
  });

  static PartPoints read(JsonNode node) => node.object(
    (r) => PartPoints(
      card: _amount(r, 'card'),
      finding: _amount(r, 'finding'),
      pane: _amount(r, 'pane'),
      puzzle: _amount(r, 'puzzle'),
      seal: _amount(r, 'seal'),
    ),
  );

  final int card, finding, pane, puzzle, seal;

  @override
  Map<String, Object?> toJson() => {
    'card': card,
    'finding': finding,
    'pane': pane,
    'puzzle': puzzle,
    'seal': seal,
  };
}

/// The points for small content. Each pays one sum.
class SmallPoints extends ModelData {
  const SmallPoints({
    required this.parcel,
    required this.cabinetEasy,
    required this.cabinetMedium,
    required this.cabinetHard,
    required this.secondHand,
    required this.boardStep,
    required this.letter,
  });

  static SmallPoints read(JsonNode node) => node.object(
    (r) => SmallPoints(
      parcel: _amount(r, 'parcel'),
      cabinetEasy: _amount(r, 'cabinet_easy'),
      cabinetMedium: _amount(r, 'cabinet_medium'),
      cabinetHard: _amount(r, 'cabinet_hard'),
      secondHand: _amount(r, 'second_hand'),
      boardStep: _amount(r, 'board_step'),
      letter: _amount(r, 'letter'),
    ),
  );

  final int parcel, cabinetEasy, cabinetMedium, cabinetHard;
  final int secondHand, boardStep, letter;

  /// The points of a cabinet puzzle of this [level].
  int cabinet(PuzzleLevel level) => switch (level) {
    PuzzleLevel.easy => cabinetEasy,
    PuzzleLevel.medium => cabinetMedium,
    PuzzleLevel.hard => cabinetHard,
  };

  @override
  Map<String, Object?> toJson() => {
    'parcel': parcel,
    'cabinet_easy': cabinetEasy,
    'cabinet_medium': cabinetMedium,
    'cabinet_hard': cabinetHard,
    'second_hand': secondHand,
    'board_step': boardStep,
    'letter': letter,
  };
}

/// The prices of the second and third hint, and of a skip.
class HintPrice extends ModelData {
  const HintPrice({
    required this.level2,
    required this.level3,
    required this.skip,
  });

  static HintPrice read(JsonNode node) => node.object(
    (r) => HintPrice(
      level2: _amount(r, 'l2'),
      level3: _amount(r, 'l3'),
      skip: _amount(r, 'skip'),
    ),
  );

  final int level2, level3, skip;

  @override
  Map<String, Object?> toJson() => {'l2': level2, 'l3': level3, 'skip': skip};
}

/// When a hint becomes free: after active minutes, or after honest tries.
class Patience extends ModelData {
  const Patience({
    required this.level2Minutes,
    required this.level2Tries,
    required this.level3Minutes,
    required this.level3Tries,
  });

  static Patience read(JsonNode node) => node.object(
    (r) => Patience(
      level2Minutes: _amount(r, 'l2_min'),
      level2Tries: _amount(r, 'l2_tries'),
      level3Minutes: _amount(r, 'l3_min'),
      level3Tries: _amount(r, 'l3_tries'),
    ),
  );

  final int level2Minutes, level2Tries, level3Minutes, level3Tries;

  @override
  Map<String, Object?> toJson() => {
    'l2_min': level2Minutes,
    'l2_tries': level2Tries,
    'l3_min': level3Minutes,
    'l3_tries': level3Tries,
  };
}

/// The four ad places of 07, section 5: A1, A2, A3 and I1.
class AdRules extends ModelData {
  const AdRules({
    required this.hintReward,
    required this.hintPerLevel,
    required this.resultPoints,
    required this.resultPerFile,
    required this.resultPerDay,
    required this.letterBoxPoints,
    required this.letterBoxPerDay,
    required this.forcedKinds,
    required this.forcedGapActiveMinutes,
  });

  static AdRules read(JsonNode node) => node.object((r) {
    final (hintReward, hintPerLevel) = r
        .node('A1')
        .object((a) => (a.string('reward'), _amount(a, 'per_level')));
    final (resultPoints, resultPerFile, resultPerDay) = r
        .node('A2')
        .object(
          (a) => (
            Map<CaseKind, int>.unmodifiable({
              for (final kind in resultKinds) kind: _amount(a, kind.name),
            }),
            _amount(a, 'per_file'),
            _amount(a, 'per_day'),
          ),
        );
    final (letterBoxPoints, letterBoxPerDay) = r
        .node('A3')
        .object((a) => (_amount(a, 'points'), _amount(a, 'per_day')));
    final (forcedKinds, forcedGap) = r.node('I1').object((a) {
      final kinds = <CaseKind>[];
      for (final item in a.node('kinds').list) {
        final kind = item.oneOf(CaseKind.values);
        if (kinds.contains(kind)) item.fail('is listed twice: "${kind.name}"');
        kinds.add(kind);
      }
      return (List<CaseKind>.unmodifiable(kinds), _amount(a, 'gap_active_min'));
    });
    return AdRules(
      hintReward: hintReward,
      hintPerLevel: hintPerLevel,
      resultPoints: resultPoints,
      resultPerFile: resultPerFile,
      resultPerDay: resultPerDay,
      letterBoxPoints: letterBoxPoints,
      letterBoxPerDay: letterBoxPerDay,
      forcedKinds: forcedKinds,
      forcedGapActiveMinutes: forcedGap,
    );
  });

  /// The kinds of file whose results page has the ad A2.
  static const List<CaseKind> resultKinds = [
    CaseKind.story,
    CaseKind.cold,
    CaseKind.odd,
    CaseKind.house,
  ];

  /// A1: what the ad in the hint window gives. It is `hint_level`.
  final String hintReward;

  /// A1: how many ads open one hint level.
  final int hintPerLevel;

  /// A2: the points on the results page, for each kind of [resultKinds].
  final Map<CaseKind, int> resultPoints;

  /// A2: how often for one file, and how often on one day.
  final int resultPerFile, resultPerDay;

  /// A3: the points in the letter box, and how often on one day.
  final int letterBoxPoints, letterBoxPerDay;

  /// I1: after which kinds of file a full-screen ad may come.
  final List<CaseKind> forcedKinds;

  /// I1: the active minutes that must lie between two full-screen ads.
  final int forcedGapActiveMinutes;

  @override
  Map<String, Object?> toJson() => {
    'A1': {'reward': hintReward, 'per_level': hintPerLevel},
    'A2': {
      for (final e in resultPoints.entries) e.key.name: e.value,
      'per_file': resultPerFile,
      'per_day': resultPerDay,
    },
    'A3': {'points': letterBoxPoints, 'per_day': letterBoxPerDay},
    'I1': {
      'kinds': [for (final kind in forcedKinds) kind.name],
      'gap_active_min': forcedGapActiveMinutes,
    },
  };
}

/// The rules for a player who owns everything in the catalogue.
class AfterAll extends ModelData {
  const AfterAll({required this.colourSet, required this.hidePointAdsAbove});

  static AfterAll read(JsonNode node) => node.object(
    (r) => AfterAll(
      colourSet: _amount(r, 'colour_set'),
      hidePointAdsAbove: _amount(r, 'hide_point_ads_above'),
    ),
  );

  /// The price of one more colour set.
  final int colourSet;

  /// With this many points or more, the point ads A2 and A3 are hidden.
  final int hidePointAdsAbove;

  @override
  Map<String, Object?> toJson() => {
    'colour_set': colourSet,
    'hide_point_ads_above': hidePointAdsAbove,
  };
}
