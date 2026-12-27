/// The base of the classes of the case data (03, section 5.1).
library;

import 'dart:convert';

/// One part of a data file. It never changes after it is made.
abstract class ModelData {
  const ModelData();

  /// The value as it stands in the file. An empty list, an empty map, a
  /// missing optional field and a `false` are left out.
  Object? toJson();

  /// Two parts are equal if they are of the same class and written the same.
  ///
  /// This writes both parts as text, so it is slow for a large part. It is
  /// for tests and tools. The engine compares ids, never whole parts.
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ModelData &&
          other.runtimeType == runtimeType &&
          jsonEncode(other.toJson()) == jsonEncode(toJson());

  @override
  int get hashCode => jsonEncode(toJson()).hashCode;

  @override
  String toString() => '$runtimeType(${jsonEncode(toJson())})';
}

/// [list] for the file, or null if it is empty and so left out.
List<T>? unlessEmpty<T>(List<T> list) => list.isEmpty ? null : list;

/// The JSON of [items], or null if there are none.
List<Object?>? jsonOf(Iterable<ModelData> items) =>
    items.isEmpty ? null : [for (final item in items) item.toJson()];

/// `true` for the file, or null for a `false` that is left out.
bool? onlyTrue(bool flag) => flag ? true : null;
