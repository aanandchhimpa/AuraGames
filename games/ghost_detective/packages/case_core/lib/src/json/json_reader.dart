/// Hand written reading of the data files (03, section 5.1).
///
/// Every error names the file and the place:
/// `h017.json: panes[1].answers[2].id is missing`.
library;

import 'dart:convert';

/// A data file that does not fit the classes.
class JsonDataException implements Exception {
  JsonDataException(this.file, this.place, this.problem);

  final String file;

  /// Path inside the file, such as `panes[1].id`. Empty for the top level.
  final String place;
  final String problem;

  @override
  String toString() =>
      '$file: ${place.isEmpty ? 'the top level' : place} $problem';
}

/// One value of a data file, together with where it stands.
class JsonNode {
  JsonNode(this.value, {required this.file, this.place = ''});

  /// Decodes the text of a whole file.
  factory JsonNode.parse(String source, {required String file}) {
    try {
      return JsonNode(jsonDecode(source), file: file);
    } on FormatException catch (e) {
      throw JsonDataException(file, '', 'is not valid JSON: ${e.message}');
    }
  }

  final Object? value;
  final String file;
  final String place;

  static final RegExp _idPattern = RegExp(r'^[A-Za-z0-9_]+$');

  Never fail(String problem) => throw JsonDataException(file, place, problem);

  String get string => _as<String>('a string');

  /// A string that can be used as an id: letters, digits and `_`.
  String get id {
    final text = string;
    if (!_idPattern.hasMatch(text)) fail('is not a valid id: "$text"');
    return text;
  }

  int get integer => _as<int>('a whole number');

  double get number => _as<num>('a number').toDouble();

  bool get boolean => _as<bool>('true or false');

  /// The entries of a list, each with its place.
  List<JsonNode> get list {
    final items = _as<List<Object?>>('a list');
    return [
      for (var i = 0; i < items.length; i++)
        JsonNode(items[i], file: file, place: '$place[$i]'),
    ];
  }

  /// The entries of an object whose keys are free, such as a table of ids.
  Map<String, JsonNode> get map {
    final entries = _as<Map<String, Object?>>('an object');
    return {for (final e in entries.entries) e.key: _child(e.key, e.value)};
  }

  /// Reads an object with fixed keys. A key that [read] did not ask for is
  /// an error.
  T object<T>(T Function(JsonReader r) read) {
    final reader = JsonReader._(this, _as<Map<String, Object?>>('an object'));
    final result = read(reader);
    reader._checkUnknownKeys();
    return result;
  }

  /// An enum written as the name of its value.
  E oneOf<E extends Enum>(List<E> values) {
    final name = string;
    for (final v in values) {
      if (v.name == name) return v;
    }
    fail(
      'is "$name", but must be one of: '
      '${values.map((v) => v.name).join(', ')}',
    );
  }

  JsonNode _child(String key, Object? child) =>
      JsonNode(child, file: file, place: place.isEmpty ? key : '$place.$key');

  T _as<T>(String expected) {
    final v = value;
    if (v is T) return v;
    fail('must be $expected, but is ${_kindOf(v)}');
  }

  static String _kindOf(Object? v) => switch (v) {
    null => 'null',
    bool() => 'true or false',
    int() => 'a whole number',
    num() => 'a number with a fraction',
    String() => 'a string',
    List() => 'a list',
    _ => 'an object',
  };
}

/// An object with fixed keys. Made by [JsonNode.object].
///
/// For an optional field use `maybe`: `r.maybe('left')?.id`.
class JsonReader {
  JsonReader._(this._node, this._entries);

  final JsonNode _node;
  final Map<String, Object?> _entries;
  final Set<String> _asked = {};

  /// All keys that the file has here.
  Iterable<String> get keys => _entries.keys;

  /// A required field.
  JsonNode node(String key) {
    _asked.add(key);
    final child = _node._child(key, _entries[key]);
    if (!_entries.containsKey(key)) child.fail('is missing');
    return child;
  }

  /// An optional field. Null if it is missing or `null`.
  JsonNode? maybe(String key) {
    _asked.add(key);
    final value = _entries[key];
    return value == null ? null : _node._child(key, value);
  }

  String string(String key) => node(key).string;
  String id(String key) => node(key).id;
  int integer(String key) => node(key).integer;
  double number(String key) => node(key).number;
  bool boolean(String key) => node(key).boolean;

  /// A true-or-false field. A field that is false may be missing in the file.
  /// A `null` is an error.
  bool flag(String key) => _entries.containsKey(key) && node(key).boolean;

  /// The entries of a list, each with its place. An empty list may be
  /// missing in the file. A `null` is an error.
  List<JsonNode> nodes(String key) =>
      _entries.containsKey(key) ? node(key).list : const [];
  T object<T>(String key, T Function(JsonReader r) read) =>
      node(key).object(read);
  E oneOf<E extends Enum>(String key, List<E> values) =>
      node(key).oneOf(values);

  /// A list. An empty list may be missing in the file. A `null` is an error.
  /// The result cannot be changed.
  List<T> list<T>(String key, T Function(JsonNode item) read) =>
      List.unmodifiable([for (final item in nodes(key)) read(item)]);

  /// A map with free keys. An empty map may be missing in the file. A `null`
  /// is an error. The result cannot be changed.
  Map<String, T> map<T>(String key, T Function(JsonNode value) read) =>
      Map.unmodifiable({
        if (_entries.containsKey(key))
          for (final e in node(key).map.entries) e.key: read(e.value),
      });

  /// An error about this object as a whole.
  Never fail(String problem) => _node.fail(problem);

  void _checkUnknownKeys() {
    for (final key in _entries.keys) {
      if (!_asked.contains(key)) {
        _node._child(key, null).fail('is an unknown key');
      }
    }
  }
}
