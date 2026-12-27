/// What a right stamp of a strip says (03, section 5.6).
library;

import 'basics.dart';
import 'case_file.dart';
import 'data.dart';
import 'readings.dart';

/// The truth about one strip card. The case file holds it. The stamp of
/// the player is in the state of the game. If the stamp is right is never
/// stored: it is asked here each time.
class StripTruth extends ModelData {
  const StripTruth({this.feeling, this.beats, this.hum = false});

  /// Null: the strip shows no feeling. It is silent, or the hum covers it.
  final Feeling? feeling;

  /// The beats of one group. Null if the strip shows no feeling.
  final int? beats;

  /// The strip was printed while the hum circuit was on.
  final bool hum;

  /// Whether a stamp with [feeling] and [beats] is right. The beats count
  /// only if [withBeats]. The engine says if the player stamps beats in
  /// this case.
  bool isRight({Feeling? feeling, int? beats, required bool withBeats}) =>
      feeling == this.feeling && (!withBeats || beats == this.beats);

  @override
  Map<String, Object?> toJson() => {
    'feeling': ?feeling?.name,
    'beats': ?beats,
    'hum': ?onlyTrue(hum),
  };
}

/// What a right stamp of the strip [card] says. Null if no EMF source of
/// [c] gives this card.
///
/// The beats are those of the source, or those of its ghost. A strip with
/// hum shows only square teeth, so it has no feeling and no beats.
///
/// Two sources may give the same card, if their truth is the same. The
/// link check holds this.
StripTruth? stripTruth(CaseFile c, String card) {
  for (final source in c.emf) {
    if (source.humCard == card) return sourceTruth(c, source, hum: true);
    if (source.card == card) return sourceTruth(c, source, hum: false);
  }
  return null;
}

/// What a right stamp says of a strip that [source] prints, with the [hum]
/// on or off.
StripTruth sourceTruth(CaseFile c, EmfSource source, {required bool hum}) {
  if (hum) return const StripTruth(hum: true);
  if (source.feeling == null) return const StripTruth();
  var beats = source.beats;
  if (beats == null) {
    for (final ghost in c.ghosts) {
      if (ghost.id == source.ghost) beats = ghost.beats;
    }
  }
  return StripTruth(feeling: source.feeling, beats: beats);
}
