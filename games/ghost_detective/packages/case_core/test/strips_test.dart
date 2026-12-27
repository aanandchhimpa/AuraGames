import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

import 'small_case.dart';

void main() {
  final c = CaseFile.parse(smallCaseText(), file: smallCaseFile);

  group('what a right stamp of a strip says', () {
    test('a source of a ghost has the beats of the ghost', () {
      expect(
        stripTruth(c, 'M2'),
        const StripTruth(feeling: Feeling.promise, beats: 3),
      );
    });

    test('a source with its own beats keeps them', () {
      expect(
        stripTruth(c, 'M3'),
        const StripTruth(feeling: Feeling.longing, beats: 7),
      );
    });

    test('the strip with hum shows no feeling and no beats', () {
      final truth = stripTruth(c, 'M1')!;
      expect(truth.hum, isTrue);
      expect(truth.feeling, isNull);
      expect(truth.beats, isNull);
    });

    test('a silent thing has no feeling', () {
      final silent = CaseFile.parse(
        smallCaseText().replaceFirst(
          '"height": 2,\n     "activeWhen": {"cardStamped": "M2"}}',
          '"height": 0, "card": "C4", "activeWhen": {"cardStamped": "M2"}}',
        ),
        file: smallCaseFile,
      );
      expect(silent.emf[2].height, 0);
      expect(findLinkProblems(silent, file: smallCaseFile), isEmpty);
      expect(stripTruth(silent, 'C4'), const StripTruth());
      expect(stripTruth(silent, 'C4')!.hum, isFalse);
    });

    test('a card that no source gives is not a strip', () {
      expect(stripTruth(c, 'C2'), isNull);
      expect(stripTruth(c, 'nothing'), isNull);
    });
  });

  group('is the stamp of the player right', () {
    final truth = stripTruth(c, 'M2')!;

    test('the feeling must fit', () {
      expect(
        truth.isRight(feeling: Feeling.promise, beats: 3, withBeats: true),
        isTrue,
      );
      expect(
        truth.isRight(feeling: Feeling.fear, beats: 3, withBeats: true),
        isFalse,
      );
      expect(truth.isRight(beats: 3, withBeats: true), isFalse);
    });

    test('the beats count only if the case asks for them', () {
      expect(
        truth.isRight(feeling: Feeling.promise, beats: 5, withBeats: true),
        isFalse,
      );
      expect(
        truth.isRight(feeling: Feeling.promise, beats: 5, withBeats: false),
        isTrue,
      );
      expect(truth.isRight(feeling: Feeling.promise, withBeats: false), isTrue);
    });

    test('a strip without a feeling is right with no feeling', () {
      const silent = StripTruth();
      expect(silent.isRight(withBeats: true), isTrue);
      expect(
        silent.isRight(feeling: Feeling.longing, withBeats: false),
        isFalse,
      );
    });
  });

  test('two sources of one card: the truth is that of both', () {
    final c = CaseFile.parse(smallCaseText(), file: smallCaseFile);
    expect(c.emf[1].card, c.emf[3].card);
    expect(
      sourceTruth(c, c.emf[1], hum: false),
      sourceTruth(c, c.emf[3], hum: false),
    );
    expect(
      stripTruth(c, 'M3'),
      const StripTruth(feeling: Feeling.longing, beats: 7),
    );
    expect(sourceTruth(c, c.emf[0], hum: true), const StripTruth(hum: true));
  });
}
