import 'dart:convert';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

JsonNode node(Object? value) =>
    JsonNode.parse(jsonEncode(value), file: 'f.json');

void main() {
  test('Area there and back', () {
    const area = Area(10, 20, 150, 160);
    expect(Area.read(node(area.toJson())), area);
    expect(
      () => Area.read(node({'x': 1, 'y': 2, 'w': 3})),
      throwsA(isA<JsonDataException>()),
    );
  });

  test('When there and back, without the missing parts', () {
    const full = When('1934-11-08', hour: 23, minute: 5, toDay: '1934-11-09');
    const day = When('1934-11-08');
    expect(When.read(node(full.toJson())), full);
    expect(When.read(node(day.toJson())), day);
    expect(day.toJson(), {'day': '1934-11-08'});
  });

  test('the names of the enums are the words of the data files', () {
    expect(Equipment.values.map((e) => e.name), contains('memoryGlass'));
    expect(node('uvPhoto').oneOf(CardKind.values), CardKind.uvPhoto);
    expect(node('g8').oneOf(Gap.values), Gap.g8);
  });
}
