import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

import 'model_check.dart';

const frame = {'x': 900, 'y': 380, 'w': 420, 'h': 360};
const paneLit = {'paneLit': 'P1'};

const card = {
  'id': 'V1',
  'kind': 'uvPhoto',
  'proof': 'light',
  'picture': 'uv_lamp_key',
  'room': 'waiting',
  'when': {'day': '1934-11-08', 'hour': 22},
  'group': 1,
  'replaces': 'C2',
  'nameChange': 'F3',
  'startsKnown': true,
  'optional': true,
};

const emfSource = {
  'id': 'E1',
  'place': 'waiting',
  'x': 1200,
  'y': 500,
  'reach': 600,
  'height': 4,
  'feeling': 'longing',
  'ghost': 'g1',
  'humCircuit': 'wall_light',
  'card': 'M2',
  'humCard': 'M1',
  'activeWhen': paneLit,
};

const uvLayer = {
  'form': 'print',
  'old': true,
  'person': 'nell',
  'file': 'print_small',
  'stuff': 'hand',
};

const uvTrace = {
  'id': 'V1t',
  'place': 'closeup_lamp_key',
  'layers': [
    uvLayer,
    {'form': 'smoke', 'file': 'lamp_smoke', 'stuff': 'dust'},
  ],
  'frame': frame,
  'card': 'V1',
  'activeWhen': paneLit,
};

const voicePiece = {'id': 1, 'dial': 340, 'leftEnd': 5, 'rightEnd': 2};

const soundSign = {'sound': 'bells', 'times': 7};

const radioMessage = {
  'id': 'R1',
  'ghost': 'g1',
  'rooms': ['waiting', 'pier'],
  'isStation': true,
  'pieces': [
    voicePiece,
    {'id': 2, 'dial': 610, 'leftEnd': 2, 'rightEnd': 9},
  ],
  'order': [2, 1],
  'behind': [
    soundSign,
    {'sound': 'rain'},
  ],
  'card': 'W1',
  'activeWhen': paneLit,
};

const radioAnswer = {
  'ghost': 'g1',
  'about': 'C5',
  'question': 'whose',
  'card': 'W2',
  'isTheFalseBelief': true,
  'activeWhen': paneLit,
};

const glassView = {
  'id': 'G1',
  'place': 'waiting',
  'picture': 'r_kl2_parlour_a__1900',
  'frame': frame,
  'card': 'L1',
  'activeWhen': paneLit,
};

void main() {
  checkModel(
    'EvidenceCard',
    full: card,
    required: {'id', 'kind', 'proof', 'group'},
    read: EvidenceCard.read,
  );
  checkModel(
    'EmfSource',
    full: emfSource,
    required: {
      'id',
      'place',
      'x',
      'y',
      'reach',
      'height',
      'card',
      'activeWhen',
    },
    read: EmfSource.read,
  );
  checkModel(
    'UvTrace',
    full: uvTrace,
    required: {'id', 'place', 'frame', 'card', 'activeWhen'},
    read: UvTrace.read,
  );
  checkModel(
    'UvLayer',
    full: uvLayer,
    required: {'form', 'file', 'stuff'},
    read: UvLayer.read,
  );
  checkModel(
    'RadioMessage',
    full: radioMessage,
    required: {'id', 'ghost', 'card', 'activeWhen'},
    read: RadioMessage.read,
  );
  checkModel(
    'VoicePiece',
    full: voicePiece,
    required: {'id', 'dial', 'leftEnd', 'rightEnd'},
    read: VoicePiece.read,
  );
  checkModel(
    'SoundSign',
    full: soundSign,
    required: {'sound'},
    read: SoundSign.read,
  );
  checkModel(
    'RadioAnswer',
    full: radioAnswer,
    required: {'ghost', 'about', 'question', 'activeWhen'},
    read: RadioAnswer.read,
  );
  checkModel(
    'GlassView',
    full: glassView,
    required: {'id', 'place', 'picture', 'frame', 'card', 'activeWhen'},
    read: GlassView.read,
  );

  test('the fields hold what the file says', () {
    final c = EvidenceCard.read(node(card));
    expect(c.kind, CardKind.uvPhoto);
    expect(c.proof, ProofKind.light);
    expect(c.when, const When('1934-11-08', hour: 22));
    expect(c.replaces, 'C2');
    expect(c.startsKnown, isTrue);

    final e = EmfSource.read(node(emfSource));
    expect(e.feeling, Feeling.longing);
    expect(e.height, 4);
    expect(e.humCircuit, 'wall_light');
    expect(e.activeWhen, const PaneLit('P1'));

    final t = UvTrace.read(node(uvTrace));
    expect(t.frame, const Area(900, 380, 420, 360));
    expect(t.layers.map((l) => l.form), [UvForm.print, UvForm.smoke]);
    expect(t.layers.map((l) => l.old), [true, false]);
    expect(t.layers.last.person, isNull);
    expect(t.layers.last.stuff, UvStuff.dust);

    final m = RadioMessage.read(node(radioMessage));
    expect(m.order, [2, 1]);
    expect(m.pieces.last.rightEnd, 9);
    expect(m.behind.first, const SoundSign('bells', times: 7));
    expect(m.behind.last.times, isNull);

    final a = RadioAnswer.read(node(radioAnswer));
    expect(a.question, Question.whose);
    expect(a.isTheFalseBelief, isTrue);

    expect(GlassView.read(node(glassView)).picture, 'r_kl2_parlour_a__1900');
  });

  test('the example of 03, section 5.6 loads and comes back the same', () {
    const cardV1 = {
      'id': 'V1',
      'kind': 'uvPhoto',
      'proof': 'light',
      'room': 'waiting',
      'picture': 'uv_lamp_key',
      'group': 1,
    };
    const traceV1 = {
      'id': 'V1t',
      'place': 'closeup_lamp_key',
      'frame': {'x': 900, 'y': 380, 'w': 420, 'h': 360},
      'layers': [
        {
          'form': 'print',
          'old': true,
          'person': 'nell',
          'file': 'print_small',
          'stuff': 'hand',
        },
        {
          'form': 'print',
          'old': false,
          'person': 'ivo',
          'file': 'print_patch',
          'stuff': 'hand',
        },
        {'form': 'smoke', 'old': false, 'file': 'lamp_smoke', 'stuff': 'dust'},
      ],
      'card': 'V1',
      'activeWhen': <String, Object?>{},
    };
    final c = EvidenceCard.read(node(cardV1));
    expect(c.toJson(), cardV1);
    expect(c.startsKnown, isFalse);
    expect(c.optional, isFalse);
    final t = UvTrace.read(node(traceV1));
    expect(t.layers, hasLength(3));
    expect(t.activeWhen, const Always());
    // A written `false` is read. It is left out when written again.
    expect(UvTrace.read(node(t.toJson())), t);
    expect((t.toJson()['layers'] as List<Object?>)[1], {
      'form': 'print',
      'person': 'ivo',
      'file': 'print_patch',
      'stuff': 'hand',
    });
  });

  test('errors inside lists name the whole place', () {
    final badLayer = {
      ...uvTrace,
      'layers': [
        uvLayer,
        {...uvLayer, 'stuff': 'jam'},
      ],
    };
    expect(
      errorOf(() => UvTrace.read(node(badLayer))),
      'f.json: layers[1].stuff is "jam", but must be one of: '
      'hand, ink, glue, soap, dust',
    );
    final badOrder = {
      ...radioMessage,
      'order': [2, 'first'],
    };
    expect(
      errorOf(() => RadioMessage.read(node(badOrder))),
      'f.json: order[1] must be a whole number, but is a string',
    );
    final badWhen = {
      ...card,
      'when': {'hour': 22},
    };
    expect(
      errorOf(() => EvidenceCard.read(node(badWhen))),
      'f.json: when.day is missing',
    );
    final badFrame = {
      ...glassView,
      'frame': {...frame, 'depth': 3},
    };
    expect(
      errorOf(() => GlassView.read(node(badFrame))),
      'f.json: frame.depth is an unknown key',
    );
  });
}
