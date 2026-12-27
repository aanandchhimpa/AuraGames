import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

void main() {
  test('every id of the table of 03, 2.2 is known', () {
    const examples = {
      't00': ContentIdKind.tutorial,
      's01': ContentIdKind.story,
      's12': ContentIdKind.story,
      'h001': ContentIdKind.house,
      'h240': ContentIdKind.house,
      'c036': ContentIdKind.cold,
      'o24': ContentIdKind.odd,
      'p300': ContentIdKind.parcel,
      'z320': ContentIdKind.cabinet,
      'l200': ContentIdKind.letter,
      'g12': ContentIdKind.goods,
      'b12': ContentIdKind.boardStep,
    };
    for (final e in examples.entries) {
      expect(ContentIdKind.of(e.key), e.value, reason: e.key);
    }
  });

  test('other text is not a content id', () {
    // A cold file has three digits: 10 plans more than 99.
    for (final text in [
      '',
      'h17',
      'h0017',
      'x01',
      'C4',
      'hab1',
      's1a',
      'c36',
    ]) {
      expect(ContentIdKind.of(text), isNull, reason: text);
    }
  });

  test('format pads with zeros and refuses a number that does not fit', () {
    expect(ContentIdKind.house.format(17), 'h017');
    expect(ContentIdKind.tutorial.format(0), 't00');
    expect(ContentIdKind.cold.format(108), 'c108');
    expect(ContentIdKind.cold.format(7), 'c007');
    expect(() => ContentIdKind.story.format(100), throwsRangeError);
    expect(() => ContentIdKind.story.format(-1), throwsRangeError);
  });

  test('local, address and room picture ids', () {
    expect(isLocalId('C4'), isTrue);
    expect(isLocalId('wall_light'), isTrue);
    expect(isLocalId(''), isFalse);
    expect(isLocalId('h017/C4'), isFalse);
    expect(isAddressId('kl2'), isTrue);
    expect(isAddressId('kl'), isFalse);
    expect(isAddressId('2kl'), isFalse);
    expect(isRoomPictureId('r_kl2_parlour_a'), isTrue);
    expect(isRoomPictureId('r_kl2_back_room_b'), isTrue);
    expect(isRoomPictureId('r_kl2_a'), isFalse);
    expect(isRoomPictureId('kl2_parlour_a'), isFalse);
    // A picture without an address: a shared place, a special room.
    expect(isSharedRoomPictureId('r_town_records_a'), isTrue);
    expect(isSharedRoomPictureId('r_story_light_room_b'), isTrue);
    expect(isSharedRoomPictureId('r_office_bench_a'), isTrue);
    expect(isSharedRoomPictureId('r_kl2_parlour_a'), isFalse);
    expect(isSharedRoomPictureId('r_town_a'), isFalse);
    expect(isSharedRoomPictureId('town_records_a'), isFalse);
    expect(isRoomPictureId('r_town_records_a'), isFalse);
  });

  test('a full id there and back', () {
    final id = FullId.parse('h017/C4');
    expect(id.caseId, 'h017');
    expect(id.localId, 'C4');
    expect(id.toString(), 'h017/C4');
    expect(id, FullId('h017', 'C4'));
    expect(id.hashCode, FullId('h017', 'C4').hashCode);
    expect(FullId.parse('ferry_house/C4').caseId, 'ferry_house');
  });

  test('a bad full id is refused', () {
    for (final text in ['h017', 'h017/', '/C4', 'a/b/c', 'h017/C 4']) {
      expect(() => FullId.parse(text), throwsFormatException, reason: text);
    }
  });

  test('an id in a data file is checked, with its place', () {
    expect(
      () => JsonNode.parse(
        '{"id": "a b"}',
        file: 'f.json',
      ).object((r) => r.id('id')),
      throwsA(
        isA<JsonDataException>().having(
          (e) => e.toString(),
          'message',
          'f.json: id is not a valid id: "a b"',
        ),
      ),
    );
  });
}
