import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

/// The message of the error that [run] throws.
String errorOf(void Function() run) {
  try {
    run();
  } on JsonDataException catch (e) {
    return e.toString();
  }
  fail('no JsonDataException was thrown');
}

/// Reads a small file shaped like a case: panes with answers.
List<List<String>> readPanes(String source) =>
    JsonNode.parse(source, file: 'h017.json').object(
      (r) => r.list(
        'panes',
        (pane) => pane.object(
          (p) =>
              p.list('answers', (answer) => answer.object((a) => a.id('id'))),
        ),
      ),
    );

const _ok = '{"answers": [{"id": "a"}]}';

void main() {
  test('reads nested objects and lists', () {
    expect(readPanes('{"panes": [$_ok, $_ok]}'), [
      ['a'],
      ['a'],
    ]);
  });

  test('a missing field names file and place', () {
    final source =
        '{"panes": [$_ok, {"answers": [{"id": "a"}, {"id": "b"}, {}]}]}';
    expect(
      errorOf(() => readPanes(source)),
      'h017.json: panes[1].answers[2].id is missing',
    );
  });

  test('a wrong type names file and place', () {
    expect(
      errorOf(() => readPanes('{"panes": [{"answers": [{"id": 7}]}]}')),
      'h017.json: panes[0].answers[0].id must be a string, but is a whole number',
    );
    expect(
      errorOf(() => readPanes('{"panes": {}}')),
      'h017.json: panes must be a list, but is an object',
    );
    expect(
      errorOf(() => readPanes('{"panes": [3]}')),
      'h017.json: panes[0] must be an object, but is a whole number',
    );
    expect(
      errorOf(() => readPanes('[]')),
      'h017.json: the top level must be an object, but is a list',
    );
  });

  test('an unknown key names file and place', () {
    expect(
      errorOf(
        () => readPanes(
          '{"panes": [{"answers": [{"id": "a", "colour": "red"}]}]}',
        ),
      ),
      'h017.json: panes[0].answers[0].colour is an unknown key',
    );
    expect(
      errorOf(() => readPanes('{"pane": []}')),
      'h017.json: pane is an unknown key',
    );
  });

  test('text that is not JSON names the file', () {
    expect(
      errorOf(() => readPanes('{')),
      startsWith('h017.json: the top level is not valid JSON'),
    );
  });

  test('an empty list or map may be missing, but not null', () {
    expect(readPanes('{}'), isEmpty);
    expect(readPanes('{"panes": []}'), isEmpty);
    expect(
      errorOf(() => readPanes('{"panes": null}')),
      'h017.json: panes must be a list, but is null',
    );
    expect(
      errorOf(
        () => JsonNode.parse(
          '{"m": null}',
          file: 'f.json',
        ).object((r) => r.map('m', (v) => v.integer)),
      ),
      'f.json: m must be an object, but is null',
    );
    final map = JsonNode.parse(
      '{}',
      file: 'f.json',
    ).object((r) => r.map('m', (v) => v.integer));
    expect(map, isEmpty);
  });

  test('a map with free keys keeps the place of each value', () {
    Map<String, int> read(String s) => JsonNode.parse(
      s,
      file: 'f.json',
    ).object((r) => r.map('m', (v) => v.integer));
    expect(read('{"m": {"a": 1, "b": 2}}'), {'a': 1, 'b': 2});
    expect(
      errorOf(() => read('{"m": {"a": "x"}}')),
      'f.json: m.a must be a whole number, but is a string',
    );
  });

  test('optional fields: missing and null give null', () {
    String? read(String s) => JsonNode.parse(
      s,
      file: 'f.json',
    ).object((r) => r.maybe('left')?.string);
    expect(read('{}'), isNull);
    expect(read('{"left": null}'), isNull);
    expect(read('{"left": "hall"}'), 'hall');
  });

  test('a required field that is null is an error', () {
    expect(
      errorOf(
        () => JsonNode.parse(
          '{"a": null}',
          file: 'f.json',
        ).object((r) => r.string('a')),
      ),
      'f.json: a must be a string, but is null',
    );
  });

  test('numbers and truth values', () {
    final values =
        JsonNode.parse(
          '{"i": 3, "d": 1.5, "w": 2, "b": true}',
          file: 'f.json',
        ).object(
          (r) => [r.integer('i'), r.number('d'), r.number('w'), r.boolean('b')],
        );
    expect(values, [3, 1.5, 2.0, true]);
    expect(
      errorOf(
        () => JsonNode.parse(
          '{"i": 1.5}',
          file: 'f.json',
        ).object((r) => r.integer('i')),
      ),
      'f.json: i must be a whole number, but is a number with a fraction',
    );
  });

  test('a true-or-false field that is false may be missing', () {
    bool read(String s) =>
        JsonNode.parse(s, file: 'f.json').object((r) => r.flag('optional'));
    expect(read('{}'), isFalse);
    expect(read('{"optional": false}'), isFalse);
    expect(read('{"optional": true}'), isTrue);
    expect(
      errorOf(() => read('{"optional": null}')),
      'f.json: optional must be true or false, but is null',
    );
    expect(
      errorOf(() => read('{"optional": "yes"}')),
      'f.json: optional must be true or false, but is a string',
    );
  });

  test('a list or map that was read cannot be changed', () {
    final values = JsonNode.parse('{"l": [1], "m": {"a": 1}}', file: 'f.json')
        .object(
          (r) => (r.list('l', (v) => v.integer), r.map('m', (v) => v.integer)),
        );
    expect(() => values.$1.add(2), throwsUnsupportedError);
    expect(() => values.$2['b'] = 2, throwsUnsupportedError);
  });

  test('enums are read by name', () {
    Feeling read(String s) => JsonNode.parse(
      s,
      file: 'f.json',
    ).object((r) => r.oneOf('f', Feeling.values));
    expect(read('{"f": "guilt"}'), Feeling.guilt);
    expect(
      errorOf(() => read('{"f": "joy"}')),
      'f.json: f is "joy", but must be one of: '
      'longing, promise, fear, guilt',
    );
  });
}
