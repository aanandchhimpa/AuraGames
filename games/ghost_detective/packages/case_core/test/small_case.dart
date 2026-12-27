/// The small hand-written case of `test/fixtures/small_case.json`.
library;

import 'dart:convert';
import 'dart:io';

const smallCaseFile = 'small_case.json';

String smallCaseText() =>
    File('test/fixtures/$smallCaseFile').readAsStringSync();

/// A new copy of the case as JSON. A test may change it.
Map<String, Object?> smallCaseJson() =>
    jsonDecode(smallCaseText()) as Map<String, Object?>;

/// The value at [path] in [json], such as `rooms[1].hotspots[0].target`.
Object? valueAt(Object? json, String path) {
  var value = json;
  for (final step in _steps(path)) {
    value = step is int
        ? (value as List<Object?>)[step]
        : (value as Map<String, Object?>)[step];
  }
  return value;
}

/// Puts [value] at [path] in [json]. Null removes the key.
void setAt(Object? json, String path, Object? value) {
  final steps = _steps(path);
  var parent = json;
  for (final step in steps.take(steps.length - 1)) {
    parent = step is int
        ? (parent as List<Object?>)[step]
        : (parent as Map<String, Object?>)[step];
  }
  final last = steps.last;
  if (last is int) {
    (parent as List<Object?>)[last] = value;
  } else if (value == null) {
    (parent as Map<String, Object?>).remove(last);
  } else {
    (parent as Map<String, Object?>)[last as String] = value;
  }
}

List<Object> _steps(String path) => [
  for (final m in RegExp(r'([A-Za-z_]\w*)|\[(\d+)\]').allMatches(path))
    m.group(1) ?? int.parse(m.group(2)!),
];
