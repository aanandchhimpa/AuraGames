import 'dart:convert';
import 'dart:io';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

import 'model_check.dart';

const economyFile = 'economy.json';

String economyText() => File('test/fixtures/$economyFile').readAsStringSync();

Map<String, Object?> economyJson() =>
    jsonDecode(economyText()) as Map<String, Object?>;

EconomyConfig readEconomy(Object? json) =>
    EconomyConfig.parse(jsonEncode(json), file: economyFile);

/// Every place of a value that is not an object, such as
/// `hint_price.file.l2` or `ads.I1.kinds`.
List<List<String>> leaves(Map<String, Object?> json, [List<String>? at]) => [
  for (final e in json.entries)
    if (e.value case final Map<String, Object?> inner)
      ...leaves(inner, [...?at, e.key])
    else
      [...?at, e.key],
];

/// The object that holds the last step of [path].
Map<String, Object?> parentOf(Map<String, Object?> json, List<String> path) {
  var parent = json;
  for (final step in path.take(path.length - 1)) {
    parent = parent[step] as Map<String, Object?>;
  }
  return parent;
}

void main() {
  test('the fixture is the JSON of 07, section 10, sign for sign', () {
    final doc = File('../../docs/07_ECONOMY.md')
        .readAsStringSync()
        .replaceAll('\r\n', '\n');
    final section = doc.substring(doc.indexOf('## 10. Data for the engineer'));
    final start = section.indexOf('```json\n') + '```json\n'.length;
    final block = section.substring(start, section.indexOf('\n```', start));
    expect(economyText().replaceAll('\r\n', '\n'), '$block\n');
  });

  test('the JSON of 07 loads, and is written back the same', () {
    final config = EconomyConfig.parse(economyText(), file: economyFile);
    expect(config.toJson(), economyJson());
    final again = readEconomy(config.toJson());
    expect(again, config);
    expect(jsonEncode(again.toJson()), jsonEncode(config.toJson()));
  });

  group('the fields hold what the file says:', () {
    final config = EconomyConfig.parse(economyText(), file: economyFile);
    final json = economyJson();
    Object? at(String path) => path
        .split('.')
        .fold<Object?>(json, (v, k) => (v as Map<String, Object?>)[k]);

    test('version', () {
      expect(config.version, at('economy_version'));
    });

    test('what a file pays', () {
      expect(config.earnFile.keys, EconomyConfig.fileKinds);
      for (final kind in EconomyConfig.fileKinds) {
        expect(
          config.earnFile[kind]!.total,
          at('earn_file.${kind.name}.total'),
        );
      }
      expect(config.earnFile[CaseKind.tutorial]!.seals, isEmpty);
      expect(config.earnFile[CaseKind.story]!.seals, Seal.values);
      expect(config.earnFile[CaseKind.cold]!.seals, Seal.values);
      expect(config.earnFile[CaseKind.house]!.seals, [Seal.clearMind]);
      expect(config.earnFile[CaseKind.odd]!.seals, [Seal.clearMind]);
      // A parcel is small content.
      expect(config.earnFile.containsKey(CaseKind.parcel), isFalse);
      expect(config.earnSmall.parcel, at('earn_small.parcel'));
    });

    test('what a part pays', () {
      expect(config.earnPart.card, at('earn_part.card'));
      expect(config.earnPart.finding, at('earn_part.finding'));
      expect(config.earnPart.pane, at('earn_part.pane'));
      expect(config.earnPart.puzzle, at('earn_part.puzzle'));
      expect(config.earnPart.seal, at('earn_part.seal'));
    });

    test('what small content pays', () {
      final small = config.earnSmall;
      expect(small.cabinet(PuzzleLevel.easy), at('earn_small.cabinet_easy'));
      expect(
        small.cabinet(PuzzleLevel.medium),
        at('earn_small.cabinet_medium'),
      );
      expect(small.cabinet(PuzzleLevel.hard), at('earn_small.cabinet_hard'));
      expect(small.secondHand, at('earn_small.second_hand'));
      expect(small.boardStep, at('earn_small.board_step'));
      expect(small.letter, at('earn_small.letter'));
    });

    test('hint prices', () {
      expect(config.hintFile.level2, at('hint_price.file.l2'));
      expect(config.hintFile.level3, at('hint_price.file.l3'));
      expect(config.hintFile.skip, at('hint_price.file.skip'));
      expect(config.hintSmall.level2, at('hint_price.small.l2'));
      expect(config.hintSmall.level3, at('hint_price.small.l3'));
      expect(config.hintSmall.skip, at('hint_price.small.skip'));
    });

    test('patience', () {
      expect(config.patienceLong.level2Minutes, at('patience.long.l2_min'));
      expect(config.patienceLong.level2Tries, at('patience.long.l2_tries'));
      expect(config.patienceLong.level3Minutes, at('patience.long.l3_min'));
      expect(config.patienceLong.level3Tries, at('patience.long.l3_tries'));
      expect(config.patienceShort.level2Minutes, at('patience.short.l2_min'));
      expect(config.patienceShort.level3Minutes, at('patience.short.l3_min'));
    });

    test('ads', () {
      final ads = config.ads;
      expect(ads.hintReward, 'hint_level');
      expect(ads.hintPerLevel, at('ads.A1.per_level'));
      expect(ads.resultPoints.keys, AdRules.resultKinds);
      for (final kind in AdRules.resultKinds) {
        expect(ads.resultPoints[kind], at('ads.A2.${kind.name}'));
      }
      expect(ads.resultPerFile, at('ads.A2.per_file'));
      expect(ads.resultPerDay, at('ads.A2.per_day'));
      expect(ads.letterBoxPoints, at('ads.A3.points'));
      expect(ads.letterBoxPerDay, at('ads.A3.per_day'));
      expect(ads.forcedKinds, AdRules.resultKinds);
      expect(ads.forcedPerFile, at('ads.I1.per_file'));
      expect(ads.forcedGapActiveMinutes, at('ads.I1.gap_active_min'));
    });

    test('the clock of patience, and the letter box', () {
      expect(config.activeTimeoutSeconds, at('patience.active_timeout_s'));
      expect(config.movesPerTry, at('patience.moves_per_try'));
      expect(config.maxWaitingLetters, at('letters.max_waiting'));
    });

    test('the groups of kinds come from the file', () {
      final prices = at('hint_price.kinds') as Map<String, Object?>;
      final times = at('patience.kinds') as Map<String, Object?>;
      for (final kind in ContentKind.values) {
        final price = config.priceGroups[kind]!;
        final time = config.timeGroups[kind]!;
        expect(prices[price.name], contains(kind.key), reason: kind.key);
        expect(times[time.name], contains(kind.key), reason: kind.key);
        expect(config.hintPriceOf(kind), switch (price) {
          PriceGroup.file => config.hintFile,
          PriceGroup.small => config.hintSmall,
          PriceGroup.free => isNull,
        }, reason: kind.key);
        expect(config.patienceOf(kind), switch (time) {
          TimeGroup.long => config.patienceLong,
          TimeGroup.short => config.patienceShort,
          TimeGroup.free => isNull,
        }, reason: kind.key);
      }
      // As 07 has them today.
      expect(config.hintPriceOf(ContentKind.house), config.hintFile);
      expect(config.patienceOf(ContentKind.house), config.patienceShort);
      expect(config.hintPriceOf(ContentKind.tutorial), isNull);
      expect(config.patienceOf(ContentKind.tutorial), isNull);
      expect(config.patienceOf(ContentKind.cold), config.patienceLong);
    });

    test('another file moves a kind to another group', () {
      final json = economyJson();
      parentOf(json, ['patience', 'kinds', 'long'])
        ..['long'] = ['story', 'cold', 'house']
        ..['short'] = ['odd', 'parcel', 'cabinet', 'second_hand', 'board_step'];
      final other = readEconomy(json);
      expect(other.patienceOf(ContentKind.house), other.patienceLong);
      expect(other.toJson(), json);
    });

    test('no skip for a second-hand object and a board step', () {
      for (final kind in ContentKind.values) {
        final none = EconomyConfig.noSkipKinds.contains(kind);
        expect(config.hasSkip(kind), !none, reason: kind.key);
        if (none) expect(config.skipPriceOf(kind), isNull, reason: kind.key);
      }
      expect(EconomyConfig.noSkipKinds, {
        ContentKind.secondHand,
        ContentKind.boardStep,
      });
      expect(
        config.skipPriceOf(ContentKind.parcel),
        at('hint_price.small.skip'),
      );
      expect(
        config.skipPriceOf(ContentKind.cabinet),
        at('hint_price.small.skip'),
      );
      expect(config.skipPriceOf(ContentKind.story), at('hint_price.file.skip'));
      // Free help has no price.
      expect(config.skipPriceOf(ContentKind.tutorial), isNull);
      expect(config.hasSkip(ContentKind.tutorial), isTrue);
    });

    test('every kind of case file is a kind of content', () {
      for (final kind in CaseKind.values) {
        expect(ContentKind.ofCase(kind).key, kind.name);
      }
    });

    test('after everything is bought', () {
      expect(config.afterAll.colourSet, at('after_all.colour_set'));
      expect(
        config.afterAll.hidePointAdsAbove,
        at('after_all.hide_point_ads_above'),
      );
    });

    test('a few numbers of 07, written out', () {
      // 07, section 2.2 and 3.1.
      expect(config.earnFile[CaseKind.story]!.total, 340);
      expect(config.hintFile.level2 + config.hintFile.level3, 110);
      expect(config.hintSmall.skip, 50);
      expect(config.patienceLong.level3Minutes, 10);
      expect(config.ads.forcedGapActiveMinutes, 20);
    });
  });

  test('no amount is written in Dart', () {
    final files = Directory('lib/src/economy')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .toList();
    expect(files, isNotEmpty);
    final comment = RegExp(r'//[^\n]*');
    final string = RegExp(r"'(?:[^'\\]|\\.)*'");
    final number = RegExp(r'(?<![A-Za-z_0-9.])[0-9][0-9.]*');
    for (final file in files) {
      final code = file
          .readAsStringSync()
          .replaceAll(comment, '')
          .replaceAll(string, "''");
      final numbers = [for (final m in number.allMatches(code)) m.group(0)];
      // The only number is the zero that no amount may be below.
      expect(numbers, ['0'], reason: file.path);
    }
  });

  group('a file that does not fit is refused:', () {
    test('every key must be in the file', () {
      final paths = leaves(economyJson());
      expect(paths.length, greaterThan(40));
      for (final path in paths) {
        final json = economyJson();
        parentOf(json, path).remove(path.last);
        expect(
          errorOf(() => readEconomy(json)),
          '$economyFile: ${path.join('.')} is missing',
          reason: path.join('.'),
        );
      }
    });

    test('every value has its type', () {
      for (final path in leaves(economyJson())) {
        final json = economyJson();
        final parent = parentOf(json, path);
        parent[path.last] = parent[path.last] is String ? 7 : 'x';
        expect(
          errorOf(() => readEconomy(json)),
          allOf(
            startsWith('$economyFile: ${path.join('.')} '),
            contains(' must be '),
          ),
          reason: path.join('.'),
        );
      }
    });

    test('an amount is a whole number', () {
      final json = economyJson();
      parentOf(json, ['earn_part', 'card'])['card'] = 2.5;
      expect(
        errorOf(() => readEconomy(json)),
        '$economyFile: earn_part.card must be a whole number, but is a '
        'number with a fraction',
      );
    });

    test('an amount is not below zero', () {
      final json = economyJson();
      parentOf(json, ['hint_price', 'small', 'skip'])['skip'] = -1;
      expect(
        errorOf(() => readEconomy(json)),
        '$economyFile: hint_price.small.skip is -1, but an amount must not '
        'be below 0',
      );
    });

    test('an unknown key at every level', () {
      const objects = [
        <String>[],
        ['earn_file'],
        ['earn_file', 'story'],
        ['earn_part'],
        ['earn_small'],
        ['hint_price'],
        ['hint_price', 'file'],
        ['patience'],
        ['patience', 'short'],
        ['patience', 'kinds'],
        ['hint_price', 'kinds'],
        ['letters'],
        ['ads'],
        ['ads', 'A1'],
        ['ads', 'A2'],
        ['ads', 'A3'],
        ['ads', 'I1'],
        ['after_all'],
      ];
      for (final path in objects) {
        final json = economyJson();
        parentOf(json, [...path, 'zzz'])['zzz'] = 1;
        expect(
          errorOf(() => readEconomy(json)),
          '$economyFile: ${[...path, 'zzz'].join('.')} is an unknown key',
        );
      }
    });

    test('a parcel has no total of its own, and no ad on a results page', () {
      for (final path in [
        ['earn_file', 'parcel'],
        ['ads', 'A2', 'parcel'],
        ['ads', 'A2', 'tutorial'],
      ]) {
        final json = economyJson();
        parentOf(json, path)[path.last] = path.first == 'ads'
            ? 5
            : {'total': 60, 'seals': <Object?>[]};
        expect(
          errorOf(() => readEconomy(json)),
          '$economyFile: ${path.join('.')} is an unknown key',
        );
      }
    });

    test('a seal must be known, and listed once', () {
      final json = economyJson();
      final story = parentOf(json, ['earn_file', 'story', 'seals']);
      story['seals'] = ['sharp_eye', 'lucky'];
      expect(
        errorOf(() => readEconomy(json)),
        '$economyFile: earn_file.story.seals[1] is "lucky", but must be one '
        'of: sharp_eye, clear_mind, kind_heart',
      );
      story['seals'] = ['sharp_eye', 'sharp_eye'];
      expect(
        errorOf(() => readEconomy(json)),
        '$economyFile: earn_file.story.seals[1] is listed twice: "sharp_eye"',
      );
    });

    test('a kind of file for the forced ad must be known, and listed once', () {
      final json = economyJson();
      final forced = parentOf(json, ['ads', 'I1', 'kinds']);
      forced['kinds'] = ['story', 'letter'];
      expect(
        errorOf(() => readEconomy(json)),
        startsWith('$economyFile: ads.I1.kinds[1] is "letter", but must be '),
      );
      forced['kinds'] = ['story', 'story'];
      expect(
        errorOf(() => readEconomy(json)),
        '$economyFile: ads.I1.kinds[1] is listed twice: "story"',
      );
    });

    test('a full-screen ad never comes after a tutorial or a parcel', () {
      for (final kind in ['tutorial', 'parcel']) {
        final json = economyJson();
        parentOf(json, ['ads', 'I1', 'kinds'])['kinds'] = ['story', kind];
        expect(
          errorOf(() => readEconomy(json)),
          '$economyFile: ads.I1.kinds[1] is "$kind", but a full-screen ad '
          'never comes after this kind',
        );
      }
    });

    test('the second hint is free before the third', () {
      final json = economyJson();
      final short = parentOf(json, ['patience', 'short', 'l2_min']);
      short['l2_min'] = (short['l3_min'] as int) + 1;
      expect(
        errorOf(() => readEconomy(json)),
        '$economyFile: patience.short.l2_min is 6, but l3_min is 5: the '
        'second hint is free first',
      );
      // The same minutes are allowed.
      short['l2_min'] = short['l3_min'];
      expect(readEconomy(json).patienceShort.level2Minutes, 5);
    });

    test('every kind of content is in exactly one group', () {
      for (final table in ['hint_price', 'patience']) {
        final json = economyJson();
        final kinds = parentOf(json, [table, 'kinds', 'free']);
        kinds['free'] = ['tutorial', 'story'];
        expect(
          errorOf(() => readEconomy(json)),
          '$economyFile: $table.kinds.free[1] is "story", but this kind is '
          'already in a group',
        );
        kinds['free'] = <Object?>[];
        expect(
          errorOf(() => readEconomy(json)),
          '$economyFile: $table.kinds does not hold the kind "tutorial" in '
          'any group',
        );
        kinds['free'] = ['tutorial', 'letter'];
        expect(
          errorOf(() => readEconomy(json)),
          startsWith(
            '$economyFile: $table.kinds.free[1] is "letter", but must be '
            'one of: tutorial, story, ',
          ),
        );
      }
    });

    test('text that is not JSON', () {
      expect(
        errorOf(() => EconomyConfig.parse('{', file: economyFile)),
        startsWith('$economyFile: the top level is not valid JSON'),
      );
    });
  });

  test('nothing that was read can be changed', () {
    final config = EconomyConfig.parse(economyText(), file: economyFile);
    expect(
      () => config.earnFile.remove(CaseKind.story),
      throwsUnsupportedError,
    );
    expect(
      () => config.earnFile[CaseKind.story]!.seals.clear(),
      throwsUnsupportedError,
    );
    expect(
      () => config.ads.resultPoints[CaseKind.story] = 1,
      throwsUnsupportedError,
    );
    expect(() => config.ads.forcedKinds.clear(), throwsUnsupportedError);
    expect(() => config.priceGroups.clear(), throwsUnsupportedError);
    expect(() => config.timeGroups.clear(), throwsUnsupportedError);
  });
}
