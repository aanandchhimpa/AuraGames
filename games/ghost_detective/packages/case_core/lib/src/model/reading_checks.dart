/// Checks of one reading that need no other part of its file. The link
/// check of a case and the check of a letter share them.
library;

import 'readings.dart';

/// Reports a problem at a place of the file.
typedef Report = void Function(String place, String text);

/// The fields of the EMF source at [at] that belong together.
void checkSourceAlone(EmfSource source, String at, Report problem) {
  if (source.humCircuit == null) {
    if (source.humCard != null) {
      problem('$at.humCard', 'is given, but humCircuit is missing');
    }
    if (source.humHeight != null) {
      problem('$at.humHeight', 'is given, but humCircuit is missing');
    }
  }
  final silent = source.height <= _silent;
  if (source.feeling != null) {
    // A feeling needs beats: those of a ghost, or its own.
    if (source.ghost == null && source.beats == null) {
      problem('$at.feeling', 'is given, but both ghost and beats are missing');
    }
    if (silent) {
      problem(
        '$at.feeling',
        'is given, but the height is ${source.height}: a silent thing has '
            'no feeling',
      );
    }
  } else if (source.ghost != null && source.card != null && !silent) {
    problem(
      '$at.feeling',
      'is missing: the strip of a ghost with height ${source.height} shows '
          'a feeling',
    );
  }
}

/// Height 0 is a silent thing.
const int _silent = 0;

/// The pieces and the order of the voice at [at].
void checkVoiceAlone(RadioMessage voice, String at, Report problem) {
  final pieces = <int, String>{};
  for (var j = 0; j < voice.pieces.length; j++) {
    final id = voice.pieces[j].id;
    final first = pieces[id];
    if (first != null) {
      problem(
        '$at.pieces[$j].id',
        'is $id, but this id is already used at $first',
      );
    } else {
      pieces[id] = '$at.pieces[$j].id';
    }
  }
  // The order holds every piece exactly once.
  final ordered = <int, int>{};
  for (var j = 0; j < voice.order.length; j++) {
    final id = voice.order[j];
    final first = ordered[id];
    if (!pieces.containsKey(id)) {
      problem('$at.order[$j]', 'names $id, but there is no such piece');
    } else if (first != null) {
      problem(
        '$at.order[$j]',
        'is $id, but this piece is already at $at.order[$first]',
      );
    } else {
      ordered[id] = j;
    }
  }
  for (final id in pieces.keys) {
    if (!ordered.containsKey(id)) {
      problem('$at.order', 'does not hold piece $id');
    }
  }
}
