import 'dart:convert';
import 'dart:math';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

/// Facts as sets and numbers. Everything but [switches] is only added to.
class Facts implements CondFacts {
  final Set<String> items = {};
  final Set<String> cards = {};
  final Set<String> findings = {};
  final Set<String> panes = {};
  final Set<String> puzzles = {};
  final Set<String> switches = {};
  final Set<String> rooms = {};
  final Set<String> triggers = {};
  final Set<String> files = {};
  final Set<int> chapters = {};
  final Map<String, int> atAddress = {};
  final Set<Equipment> equipment = {};
  final Set<String> stamped = {};
  final Set<String> tapped = {};

  @override
  int farewellStep = 0;

  @override
  bool farewellDone = false;

  @override
  int findingsCount = 0;

  @override
  bool hasItem(String id) => items.contains(id);
  @override
  bool hasCard(String id) => cards.contains(id);
  @override
  bool hasFinding(String id) => findings.contains(id);
  @override
  bool paneLit(String id) => panes.contains(id);
  @override
  bool puzzleDone(String id) => puzzles.contains(id);
  @override
  bool switchOn(String id) => switches.contains(id);
  @override
  bool roomVisited(String id) => rooms.contains(id);
  @override
  bool triggerFired(String id) => triggers.contains(id);
  @override
  bool fileFinished(String id) => files.contains(id);
  @override
  bool chapterOpen(int number) => chapters.contains(number);
  @override
  int finishedAtAddress(String address) => atAddress[address] ?? 0;
  @override
  bool hasEquipment(Equipment id) => equipment.contains(id);
  @override
  bool cardStamped(String id) => stamped.contains(id);
  @override
  bool hotspotTapped(String id) => tapped.contains(id);
}

Cond read(Object? json) =>
    Cond.read(JsonNode.parse(jsonEncode(json), file: 'f.json'));

String errorOf(Object? json) {
  try {
    read(json);
  } on JsonDataException catch (e) {
    return e.toString();
  }
  fail('no JsonDataException was thrown');
}

/// Each kind except switches: its JSON, the object, and how it comes true.
final growing = <(Map<String, Object?>, Cond, void Function(Facts))>[
  ({'hasItem': 'key'}, const HasItem('key'), (f) => f.items.add('key')),
  ({'hasCard': 'W2'}, const HasCard('W2'), (f) => f.cards.add('W2')),
  ({'hasFinding': 'F4'}, const HasFinding('F4'), (f) => f.findings.add('F4')),
  ({'paneLit': 'P1'}, const PaneLit('P1'), (f) => f.panes.add('P1')),
  ({'puzzleDone': 'Z1'}, const PuzzleDone('Z1'), (f) => f.puzzles.add('Z1')),
  (
    {'roomVisited': 'hall'},
    const RoomVisited('hall'),
    (f) => f.rooms.add('hall'),
  ),
  (
    {'triggerFired': 't1'},
    const TriggerFired('t1'),
    (f) => f.triggers.add('t1'),
  ),
  (
    {'farewellStep': 2},
    const FarewellStep(2),
    (f) => f.farewellStep = max(f.farewellStep, 2),
  ),
  ({'farewellDone': true}, const FarewellDone(), (f) => f.farewellDone = true),
  (
    {'findingsAtLeast': 2},
    const FindingsAtLeast(2),
    (f) => f.findingsCount = max(f.findingsCount, 2),
  ),
  (
    {'fileFinished': 'h017'},
    const FileFinished('h017'),
    (f) => f.files.add('h017'),
  ),
  ({'chapterOpen': 2}, const ChapterOpen(2), (f) => f.chapters.add(2)),
  (
    {
      'finishedAtAddress': ['kl2', 3],
    },
    const FinishedAtAddress('kl2', 3),
    (f) => f.atAddress['kl2'] = max(f.finishedAtAddress('kl2'), 3),
  ),
  (
    {'hasEquipment': 'uv'},
    const HasEquipment(Equipment.uv),
    (f) => f.equipment.add(Equipment.uv),
  ),
  ({'cardStamped': 'M1'}, const CardStamped('M1'), (f) => f.stamped.add('M1')),
  (
    {'hotspotTapped': 'lamp'},
    const HotspotTapped('lamp'),
    (f) => f.tapped.add('lamp'),
  ),
];

Cond randomCond(Random random, List<Cond> leaves, int depth) {
  if (depth == 0 || random.nextInt(3) == 0) {
    return leaves[random.nextInt(leaves.length)];
  }
  final parts = [
    for (var i = random.nextInt(4); i > 0; i--)
      randomCond(random, leaves, depth - 1),
  ];
  return random.nextBool() ? AllOf(parts) : AnyOf(parts);
}

void main() {
  const yes = HasCard('a');
  const no = HasCard('b');
  final facts = Facts()..cards.add('a');

  group('every kind', () {
    for (final (json, cond, happen) in growing) {
      test('${json.keys.single}: false, then true', () {
        final facts = Facts();
        expect(cond.holds(facts), isFalse);
        happen(facts);
        expect(cond.holds(facts), isTrue);
      });

      test('${json.keys.single}: JSON there and back', () {
        expect(read(json), cond);
        expect(read(json).runtimeType, cond.runtimeType);
        expect(cond.toJson(), json);
      });
    }

    test('numbers are "at least"', () {
      final f = Facts()
        ..farewellStep = 3
        ..atAddress['kl2'] = 4;
      expect(const FarewellStep(2).holds(f), isTrue);
      expect(const FarewellStep(4).holds(f), isFalse);
      expect(const FinishedAtAddress('kl2', 3).holds(f), isTrue);
      expect(const FinishedAtAddress('kl2', 5).holds(f), isFalse);
    });

    test('switchIs: both positions, and JSON there and back', () {
      final f = Facts();
      const off = SwitchIs('wall_light', false);
      const on = SwitchIs('wall_light', true);
      expect(off.holds(f), isTrue);
      expect(on.holds(f), isFalse);
      f.switches.add('wall_light');
      expect(off.holds(f), isFalse);
      expect(on.holds(f), isTrue);
      for (final cond in [off, on]) {
        expect(read(cond.toJson()), cond);
      }
      expect(off.toJson(), {
        'switchIs': ['wall_light', false],
      });
    });
  });

  test('AND needs every part', () {
    expect(const AllOf([yes, yes]).holds(facts), isTrue);
    expect(const AllOf([yes, no]).holds(facts), isFalse);
  });

  test('OR needs one part', () {
    expect(const AnyOf([no, yes]).holds(facts), isTrue);
    expect(const AnyOf([no, no]).holds(facts), isFalse);
  });

  test('empty: {} is always; an empty AND holds, an empty OR does not', () {
    expect(read(<String, Object?>{}), const Always());
    expect(const Always().toJson(), isEmpty);
    expect(const Always().holds(Facts()), isTrue);
    // The parts of a condition that was read cannot be changed.
    final all = read({
      'all': [
        {'hasCard': 'a'},
      ],
    }) as AllOf;
    final any = read({
      'any': [
        {'hasCard': 'a'},
      ],
    }) as AnyOf;
    expect(() => all.of.add(const Always()), throwsUnsupportedError);
    expect(() => any.of.clear(), throwsUnsupportedError);
    expect(const AllOf([]).holds(Facts()), isTrue);
    expect(const AnyOf([]).holds(Facts()), isFalse);
    expect(read({'all': <Object>[]}), const AllOf([]));
    expect(read({'any': <Object>[]}), const AnyOf([]));
  });

  test('nested AND and OR there and back', () {
    final json = {
      'all': [
        {'paneLit': 'P1'},
        {
          'any': [
            {
              'switchIs': ['wall_light', false],
            },
            {'puzzleDone': 'Z1'},
          ],
        },
        <String, Object?>{},
      ],
    };
    final cond = read(json);
    expect(
      cond,
      const AllOf([
        PaneLit('P1'),
        AnyOf([SwitchIs('wall_light', false), PuzzleDone('Z1')]),
        Always(),
      ]),
    );
    expect(cond.toJson(), json);
    expect(cond.hashCode, read(json).hashCode);
    expect(cond, isNot(const AllOf([PaneLit('P1')])));
  });

  test('there is no NOT', () {
    expect(
      errorOf({
        'not': {'hasCard': 'a'},
      }),
      'f.json: not is an unknown key',
    );
  });

  test('errors name file and place', () {
    expect(
      errorOf({
        'all': [
          {'hasCard': 'a'},
          {'hasCards': 'b'},
        ],
      }),
      'f.json: all[1].hasCards is an unknown key',
    );
    expect(
      errorOf({'hasCard': 'a', 'hasItem': 'b'}),
      'f.json: the top level must have one condition, '
      'but has: hasCard, hasItem',
    );
    expect(
      errorOf({'hasCard': 3}),
      'f.json: hasCard must be a string, but is a whole number',
    );
    expect(
      errorOf({
        'switchIs': ['wall_light'],
      }),
      'f.json: switchIs must be a list of two values',
    );
    expect(
      errorOf({
        'switchIs': ['wall_light', 'on'],
      }),
      'f.json: switchIs[1] must be true or false, but is a string',
    );
    expect(errorOf({'all': null}), 'f.json: all must be a list, but is null');
    expect(
      errorOf({'hasEquipment': 'torch'}),
      startsWith('f.json: hasEquipment is "torch", but must be one of: '),
    );
  });

  group('only switches can turn from true to false', () {
    test('a switch can', () {
      final f = Facts();
      const cond = AllOf([SwitchIs('lamp', false)]);
      expect(cond.holds(f), isTrue);
      f.switches.add('lamp');
      expect(cond.holds(f), isFalse);
    });

    test('nothing else can, in random trees of all other kinds', () {
      final leaves = [const Always(), for (final (_, cond, _) in growing) cond];
      final random = Random(1);
      var turnedTrue = 0;
      for (var run = 0; run < 2000; run++) {
        final cond = randomCond(random, leaves, 3);
        final f = Facts();
        final steps = [for (final (_, _, happen) in growing) happen]
          ..shuffle(random);
        var held = cond.holds(f);
        for (final step in steps) {
          step(f);
          // Switches may move as they like: no leaf here asks about them.
          if (random.nextBool()) {
            f.switches.add('lamp');
          } else {
            f.switches.remove('lamp');
          }
          final now = cond.holds(f);
          expect(held && !now, isFalse, reason: '$cond turned false');
          if (!held && now) turnedTrue++;
          held = now;
        }
      }
      expect(turnedTrue, greaterThan(500), reason: 'the test must do work');
    });
  });

  group('a condition that needs another:', () {
    const done = PuzzleDone('Z1');
    Cond read(Object? json) =>
        Cond.read(JsonNode.parse(jsonEncode(json), file: 'f.json'));

    test('the condition itself', () {
      expect(done.requires(done), isTrue);
      expect(read({'puzzleDone': 'Z1'}).requires(done), isTrue);
      expect(read({'puzzleDone': 'Z2'}).requires(done), isFalse);
      expect(read({'hasCard': 'Z1'}).requires(done), isFalse);
      expect(const Always().requires(done), isFalse);
    });

    test('an "all" with such a part', () {
      expect(
        read({
          'all': [
            {'hasCard': 'C1'},
            {'puzzleDone': 'Z1'},
          ],
        }).requires(done),
        isTrue,
      );
      expect(
        read({
          'all': [
            {'hasCard': 'C1'},
            {'hasCard': 'C2'},
          ],
        }).requires(done),
        isFalse,
      );
    });

    test('an "any" only if every part needs it', () {
      expect(
        read({
          'any': [
            {'puzzleDone': 'Z1'},
            {
              'all': [
                {'puzzleDone': 'Z1'},
                {'hasCard': 'C1'},
              ],
            },
          ],
        }).requires(done),
        isTrue,
      );
      expect(
        read({
          'any': [
            {'puzzleDone': 'Z1'},
            {'hasCard': 'C1'},
          ],
        }).requires(done),
        isFalse,
      );
    });
  });

  group('a lock or machine whose puzzle is done takes no more taps:', () {
    Hotspot hotspot(String kind, {String? target}) => Hotspot.read(
      JsonNode.parse(
        jsonEncode({
          'id': 'h',
          'area': {'x': 0, 'y': 0, 'w': 10, 'h': 10},
          'kind': kind,
          'target': ?target,
          'activeWhen': <String, Object?>{},
          'needs': <String, Object?>{},
        }),
        file: 'f.json',
      ),
    );

    test('a lock and a machine with a puzzle', () {
      for (final kind in ['lock', 'machine']) {
        final h = hotspot(kind, target: 'Z1');
        final facts = Facts();
        expect(h.closedByPuzzle, 'Z1');
        expect(h.takesTaps(facts), isTrue, reason: kind);
        facts.puzzles.add('Z2');
        expect(h.takesTaps(facts), isTrue, reason: kind);
        facts.puzzles.add('Z1');
        expect(h.takesTaps(facts), isFalse, reason: kind);
      }
    });

    test('a lock without a puzzle, and every other kind', () {
      final facts = Facts()..puzzles.add('Z1');
      expect(hotspot('lock').takesTaps(facts), isTrue);
      expect(hotspot('lock').closedByPuzzle, isNull);
      // The target of a container is a close-up, not a puzzle.
      final box = hotspot('container', target: 'Z1');
      expect(box.closedByPuzzle, isNull);
      expect(box.takesTaps(facts), isTrue);
    });
  });
}
