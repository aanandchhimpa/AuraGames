/// Checks that every class of the case data must pass. Used by the model
/// tests.
library;

import 'dart:convert';

import 'package:case_core/case_core.dart';
import 'package:test/test.dart';

const file = 'f.json';

/// [value] as a node, after a trip through JSON text.
JsonNode node(Object? value) => JsonNode.parse(jsonEncode(value), file: file);

/// The message of the error that [run] throws.
String errorOf(void Function() run) {
  try {
    run();
  } on JsonDataException catch (e) {
    return e.toString();
  }
  fail('no JsonDataException was thrown');
}

/// A value of another type than [value].
Object _wrongFor(Object? value) => value is int || value is double ? 'x' : 7;

/// Tests one class that is written as an object with fixed keys.
///
/// [full] has every field, each with a value that is not left out when
/// written. [required] names the fields that must be in the file.
void checkClass<T extends Object>(
  String name, {
  required Map<String, Object?> full,
  required Set<String> required,
  required T Function(JsonNode node) read,
  required Object? Function(T value) write,
}) {
  group(name, () {
    test('the example has every required field', () {
      expect(full.keys, containsAll(required));
    });

    test('JSON there and back', () {
      final value = read(node(full));
      expect(write(value), full);
      expect(read(node(write(value))), value);
      expect(read(node(write(value))).hashCode, value.hashCode);
    });

    test('a missing field gives file and place, if it is required', () {
      for (final key in full.keys) {
        final less = {...full}..remove(key);
        if (required.contains(key)) {
          expect(
            errorOf(() => read(node(less))),
            '$file: $key is missing',
            reason: key,
          );
        } else {
          // What is left out when read is left out when written.
          expect(write(read(node(less))), less, reason: key);
          expect(read(node(less)), isNot(read(node(full))), reason: key);
        }
      }
    });

    test('a wrong type gives file and place', () {
      for (final key in full.keys) {
        final wrong = {...full, key: _wrongFor(full[key])};
        expect(
          errorOf(() => read(node(wrong))),
          allOf(startsWith('$file: $key '), contains(' must be ')),
          reason: key,
        );
      }
    });

    test('an unknown key gives file and place', () {
      expect(
        errorOf(() => read(node({...full, 'zzz': 1}))),
        '$file: zzz is an unknown key',
      );
    });

    test('an error deep in a file names the whole place', () {
      final broken = {...full}..remove(required.first);
      List<T> readAll(Object? json) =>
          node(json).object((r) => r.list('items', read));
      expect(
        readAll({
          'items': [full, full],
        }),
        hasLength(2),
      );
      expect(
        errorOf(
          () => readAll({
            'items': [full, broken],
          }),
        ),
        '$file: items[1].${required.first} is missing',
      );
    });
  });
}

/// [checkClass] for a class of the model.
void checkModel<T extends ModelData>(
  String name, {
  required Map<String, Object?> full,
  required Set<String> required,
  required T Function(JsonNode node) read,
}) => checkClass<T>(
  name,
  full: full,
  required: required,
  read: read,
  write: (value) => value.toJson(),
);
