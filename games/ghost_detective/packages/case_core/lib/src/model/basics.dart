/// Small types shared by many parts of the data (03, section 5.3).
///
/// An enum is written in JSON as the name of its value.
library;

import '../json/json_reader.dart';

enum CaseKind { tutorial, story, house, cold, odd, parcel }

enum ProofKind { thing, meter, light, radio, glass }

enum CardKind { call, object, paper, strip, uvPhoto, radioLine, glassView }

enum Feeling { longing, promise, fear, guilt }

enum ToolId { emf, uv, radio, glass }

enum Stamp { match, conflict }

enum StampRule { match, conflict, both }

enum Question { whose, whatHappened, when }

enum Equipment {
  emf,
  uv,
  radio,
  memoryGlass,
  lightFilters,
  secondWand,
  longAerial,
  findingSlot,
}

enum Mood { evening, night, morning }

/// The ages in which a room picture can be drawn.
const List<int> roomAges = [1900, 1930, 1960, 2005];

enum Gap { g1, g2, g3, g4, g5, g6, g7, g8 }

enum Knot { wrongBelief, unfinishedWork, hiddenSecret, missedGoodbye, guarding }

/// A rectangle in stage pixels.
class Area {
  const Area(this.x, this.y, this.w, this.h);

  static Area read(JsonNode node) => node.object(
    (r) => Area(r.integer('x'), r.integer('y'), r.integer('w'), r.integer('h')),
  );

  final int x, y, w, h;

  /// Whether this area and [other] share at least one pixel.
  bool overlaps(Area other) =>
      x < other.x + other.w &&
      other.x < x + w &&
      y < other.y + other.h &&
      other.y < y + h;

  Map<String, Object?> toJson() => {'x': x, 'y': y, 'w': w, 'h': h};

  @override
  bool operator ==(Object other) =>
      other is Area &&
      other.x == x &&
      other.y == y &&
      other.w == w &&
      other.h == h;

  @override
  int get hashCode => Object.hash(x, y, w, h);

  @override
  String toString() => 'Area($x, $y, $w, $h)';
}

/// A time in the story. [toDay] is for a night that crosses midnight (CR9).
class When {
  const When(this.day, {this.hour, this.minute, this.toDay});

  static When read(JsonNode node) => node.object(
    (r) => When(
      r.string('day'),
      hour: r.maybe('hour')?.integer,
      minute: r.maybe('minute')?.integer,
      toDay: r.maybe('toDay')?.string,
    ),
  );

  final String day;
  final int? hour;
  final int? minute;
  final String? toDay;

  Map<String, Object?> toJson() => {
    'day': day,
    'hour': ?hour,
    'minute': ?minute,
    'toDay': ?toDay,
  };

  @override
  bool operator ==(Object other) =>
      other is When &&
      other.day == day &&
      other.hour == hour &&
      other.minute == minute &&
      other.toDay == toDay;

  @override
  int get hashCode => Object.hash(day, hour, minute, toDay);

  @override
  String toString() => 'When(${toJson()})';
}
