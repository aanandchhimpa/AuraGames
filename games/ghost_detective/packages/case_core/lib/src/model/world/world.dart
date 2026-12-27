/// The town and its chapters (03, section 5.13). This is `world.json`.
library;

import '../../json/json_reader.dart';
import '../basics.dart';
import '../data.dart';
import '../ids.dart';

/// One chapter: what it holds and what it gives.
class Chapter extends ModelData {
  const Chapter({
    required this.number,
    required this.storyCase,
    this.houseFiles = const [],
    this.coldFiles = const [],
    this.oddFiles = const [],
    this.parcels = const [],
    this.cabinet = const [],
    this.addresses = const [],
    this.otherAges = const [],
    this.gives = const [],
  });

  static Chapter read(JsonNode node) => node.object((r) {
    List<String> ids(String key) => r.list(key, (item) => item.id);
    final gives = <Equipment>[];
    for (final item in r.nodes('gives')) {
      final tool = item.oneOf(Equipment.values);
      if (gives.contains(tool)) item.fail('is listed twice: "${tool.name}"');
      gives.add(tool);
    }
    return Chapter(
      number: r.integer('number'),
      storyCase: r.id('storyCase'),
      houseFiles: ids('houseFiles'),
      coldFiles: ids('coldFiles'),
      oddFiles: ids('oddFiles'),
      parcels: ids('parcels'),
      cabinet: ids('cabinet'),
      addresses: ids('addresses'),
      otherAges: r.list('otherAges', AgedAddress.read),
      gives: List.unmodifiable(gives),
    );
  });

  final int number;

  /// The story case that opens the chapter.
  final String storyCase;

  /// In the order in which they come to the desk.
  final List<String> houseFiles;
  final List<String> coldFiles, oddFiles, parcels;

  /// The cabinet puzzles of this chapter.
  final List<String> cabinet;

  /// The addresses that are new in this chapter.
  final List<String> addresses;

  /// Addresses of an earlier chapter that come back here in another age.
  final List<AgedAddress> otherAges;

  /// The equipment that the player gets in this chapter. A set: each tool
  /// once. It is written in the order of the enum.
  final List<Equipment> gives;

  @override
  Map<String, Object?> toJson() {
    final tools = gives.toList()..sort((a, b) => a.index - b.index);
    return {
      'number': number,
      'storyCase': storyCase,
      'houseFiles': ?unlessEmpty(houseFiles),
      'coldFiles': ?unlessEmpty(coldFiles),
      'oddFiles': ?unlessEmpty(oddFiles),
      'parcels': ?unlessEmpty(parcels),
      'cabinet': ?unlessEmpty(cabinet),
      'addresses': ?unlessEmpty(addresses),
      'otherAges': ?jsonOf(otherAges),
      'gives': ?unlessEmpty([for (final tool in tools) tool.name]),
    };
  }
}

/// An address in one of its other ages.
class AgedAddress extends ModelData {
  const AgedAddress({required this.address, required this.age});

  static AgedAddress read(JsonNode node) => node.object(
    (r) => AgedAddress(address: r.id('address'), age: r.integer('age')),
  );

  final String address;

  /// A key of `Address.otherAges`.
  final int age;

  @override
  Map<String, Object?> toJson() => {'address': address, 'age': age};
}

/// One house of the town.
class Address extends ModelData {
  const Address({
    required this.id,
    required this.street,
    required this.number,
    required this.built,
    required this.electricSince,
    this.rooms = const [],
    this.otherAges = const {},
    required this.plannedFiles,
    this.houseFiles = const [],
    this.coldFile,
  });

  static Address read(JsonNode node) => node.object((r) {
    List<String> ids(JsonNode list) =>
        List.unmodifiable([for (final item in list.list) item.id]);
    final ages = <int, List<String>>{};
    for (final e in r.map('otherAges', (v) => v).entries) {
      final age = int.tryParse(e.key);
      if (age == null || !roomAges.contains(age)) {
        e.value.fail(
          'is not an age. The key must be one of: ${roomAges.join(', ')}',
        );
      }
      ages[age] = ids(e.value);
    }
    return Address(
      id: r.id('id'),
      street: r.id('street'),
      number: r.integer('number'),
      built: r.integer('built'),
      electricSince: r.integer('electricSince'),
      rooms: r.list('rooms', (item) => item.id),
      otherAges: Map.unmodifiable(ages),
      plannedFiles: r.integer('plannedFiles'),
      houseFiles: r.list('houseFiles', (item) => item.id),
      coldFile: r.maybe('coldFile')?.id,
    );
  });

  /// Such as `kl2`.
  final String id;

  /// The id of the street. Its name is text.
  final String street;

  /// The number of the house in its street.
  final int number;

  /// The years when the house was built and when it got electricity.
  final int built, electricSince;

  /// The room pictures of this house, such as `r_kl2_parlour_a`.
  final List<String> rooms;

  /// The room pictures of the house in another age. The key is the age.
  final Map<int, List<String>> otherAges;

  /// How many house files this house has when it is complete. The house
  /// history never says "complete" before so many are finished, also if
  /// fewer are built yet (10, rule BR4).
  final int plannedFiles;

  /// The house files of this address that exist.
  final List<String> houseFiles;

  /// The cold file that opens when all house files here are finished.
  final String? coldFile;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'street': street,
    'number': number,
    'built': built,
    'electricSince': electricSince,
    'rooms': ?unlessEmpty(rooms),
    if (otherAges.isNotEmpty)
      'otherAges': {for (final e in otherAges.entries) '${e.key}': e.value},
    'plannedFiles': plannedFiles,
    'houseFiles': ?unlessEmpty(houseFiles),
    'coldFile': ?coldFile,
  };
}

/// All chapters and addresses.
class World extends ModelData {
  const World({
    this.format = currentFormat,
    this.chapters = const [],
    this.addresses = const [],
    this.sharedRooms = const [],
  });

  /// Reads the text of the whole file.
  factory World.parse(String source, {required String file}) =>
      read(JsonNode.parse(source, file: file));

  static World read(JsonNode node) => node.object((r) {
    final format = r.node('format');
    if (format.integer != currentFormat) {
      format.fail(
        'is ${format.integer}, but this version reads only format '
        '$currentFormat',
      );
    }
    return World(
      format: format.integer,
      chapters: r.list('chapters', Chapter.read),
      addresses: r.list('addresses', Address.read),
      sharedRooms: r.list('sharedRooms', (item) => item.id),
    );
  });

  /// The file layout that this code reads and writes.
  static const int currentFormat = 1;

  final int format;
  final List<Chapter> chapters;
  final List<Address> addresses;

  /// The room pictures that belong to no address: shared places of the
  /// town, special rooms of story cases, the office. Such as
  /// `r_town_records_a`.
  final List<String> sharedRooms;

  @override
  Map<String, Object?> toJson() => {
    'format': format,
    'chapters': ?jsonOf(chapters),
    'addresses': ?jsonOf(addresses),
    'sharedRooms': ?unlessEmpty(sharedRooms),
  };
}

/// All problems of the ids of [world]. Empty if there is none. Nothing is
/// thrown, so one run shows all problems. Each problem names [file] and
/// the place, like an error of reading.
///
/// Not checked here: that the files, puzzles and room pictures exist. They
/// are in other files.
List<JsonDataException> findWorldProblems(
  World world, {
  required String file,
}) => (_WorldLinks(world, file)..check()).problems;

class _WorldLinks {
  _WorldLinks(this.w, this.file);

  final World w;
  final String file;
  final List<JsonDataException> problems = [];

  void problem(String place, String text) =>
      problems.add(JsonDataException(file, place, text));

  /// Notes the id at [place]. Ids that share [seen] must all differ.
  bool define(String place, Object id, Map<Object, String> seen) {
    final first = seen[id];
    if (first != null) {
      final shown = id is String ? '"$id"' : '$id';
      problem(place, 'is $shown, but this is already used at $first');
      return false;
    }
    seen[id] = place;
    return true;
  }

  void kind(String place, String id, ContentIdKind wanted, String what) {
    if (ContentIdKind.of(id) != wanted) {
      problem(
        place,
        'is "$id", but the id of $what looks like ${wanted.format(1)}',
      );
    }
  }

  void check() {
    final numbers = <Object, String>{};
    // Every file, parcel and puzzle is in one chapter, once.
    final content = <Object, String>{};
    final inChapter = <Object, String>{};
    for (var i = 0; i < w.chapters.length; i++) {
      final chapter = w.chapters[i];
      final at = 'chapters[$i]';
      define('$at.number', chapter.number, numbers);
      if (chapter.number < 1) {
        problem('$at.number', 'is ${chapter.number}, but chapters start at 1');
      }
      void listed(String key, List<String> ids, ContentIdKind k, String what) {
        for (var j = 0; j < ids.length; j++) {
          kind('$at.$key[$j]', ids[j], k, what);
          define('$at.$key[$j]', ids[j], content);
        }
      }

      kind('$at.storyCase', chapter.storyCase, ContentIdKind.story, 'a story');
      define('$at.storyCase', chapter.storyCase, content);
      listed(
        'houseFiles',
        chapter.houseFiles,
        ContentIdKind.house,
        'a house '
            'file',
      );
      listed('coldFiles', chapter.coldFiles, ContentIdKind.cold, 'a cold file');
      listed('oddFiles', chapter.oddFiles, ContentIdKind.odd, 'an odd file');
      listed('parcels', chapter.parcels, ContentIdKind.parcel, 'a parcel');
      listed(
        'cabinet',
        chapter.cabinet,
        ContentIdKind.cabinet,
        'a cabinet '
            'puzzle',
      );
      for (var j = 0; j < chapter.addresses.length; j++) {
        define('$at.addresses[$j]', chapter.addresses[j], inChapter);
      }
    }

    final addresses = <Object, String>{};
    final atAddress = <Object, String>{};
    for (var i = 0; i < w.addresses.length; i++) {
      final address = w.addresses[i];
      final at = 'addresses[$i]';
      define('$at.id', address.id, addresses);
      if (!isAddressId(address.id)) {
        problem(
          '$at.id',
          'is "${address.id}", but the id of an address looks like kl2',
        );
      } else if (!inChapter.containsKey(address.id)) {
        problem('$at.id', 'is "${address.id}", but no chapter lists it');
      }
      void rooms(String place, List<String> ids) {
        for (var j = 0; j < ids.length; j++) {
          if (!isRoomPictureId(ids[j]) ||
              !ids[j].startsWith('r_${address.id}_')) {
            problem(
              '$place[$j]',
              'is "${ids[j]}", but a room picture of this address looks '
                  'like r_${address.id}_parlour_a',
            );
          }
        }
      }

      if (address.houseFiles.length > address.plannedFiles) {
        problem(
          '$at.plannedFiles',
          'is ${address.plannedFiles}, but the address has '
              '${address.houseFiles.length} house files',
        );
      }
      rooms('$at.rooms', address.rooms);
      for (final e in address.otherAges.entries) {
        rooms('$at.otherAges.${e.key}', e.value);
      }
      void owned(String place, String id, String what) {
        if (!content.containsKey(id)) {
          problem(place, 'names "$id", but no chapter lists such a $what');
        }
        define(place, id, atAddress);
      }

      for (var j = 0; j < address.houseFiles.length; j++) {
        final id = address.houseFiles[j];
        kind('$at.houseFiles[$j]', id, ContentIdKind.house, 'a house file');
        owned('$at.houseFiles[$j]', id, 'house file');
      }
      final cold = address.coldFile;
      if (cold != null) {
        kind('$at.coldFile', cold, ContentIdKind.cold, 'a cold file');
        owned('$at.coldFile', cold, 'cold file');
      }
    }

    for (final e in inChapter.entries) {
      if (!addresses.containsKey(e.key)) {
        problem(e.value, 'names "${e.key}", but there is no such address');
      }
    }
    final shared = <Object, String>{};
    for (var i = 0; i < w.sharedRooms.length; i++) {
      final id = w.sharedRooms[i];
      define('sharedRooms[$i]', id, shared);
      if (!isSharedRoomPictureId(id)) {
        problem(
          'sharedRooms[$i]',
          'is "$id", but a room picture without an address looks like '
              'r_town_records_a',
        );
      }
    }
    // An old address comes back in an age that it has, in a later chapter.
    final aged = <Object, String>{};
    for (var i = 0; i < w.chapters.length; i++) {
      final list = w.chapters[i].otherAges;
      for (var j = 0; j < list.length; j++) {
        final at = 'chapters[$i].otherAges[$j]';
        final id = list[j].address;
        define(at, '$id in ${list[j].age}', aged);
        final address = w.addresses.where((a) => a.id == id).firstOrNull;
        if (address == null) {
          problem('$at.address', 'names "$id", but there is no such address');
          continue;
        }
        if (!address.otherAges.containsKey(list[j].age)) {
          problem(
            '$at.age',
            'is ${list[j].age}, but address "$id" has no rooms of this age',
          );
        }
        final newIn = w.chapters.where((c) => c.addresses.contains(id));
        final here = w.chapters[i];
        if (newIn.any((c) => identical(c, here) || c.number > here.number)) {
          problem(
            '$at.address',
            'is "$id", but this address is not from an earlier chapter',
          );
        }
      }
    }
    // A house file and a cold file belong to one house.
    for (var i = 0; i < w.chapters.length; i++) {
      final chapter = w.chapters[i];
      void housed(String key, List<String> ids) {
        for (var j = 0; j < ids.length; j++) {
          if (!atAddress.containsKey(ids[j])) {
            problem(
              'chapters[$i].$key[$j]',
              'is "${ids[j]}", but no address has this file',
            );
          }
        }
      }

      housed('houseFiles', chapter.houseFiles);
      housed('coldFiles', chapter.coldFiles);
    }
  }
}
