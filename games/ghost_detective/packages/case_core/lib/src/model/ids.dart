/// Ids of content (03, section 2.2). They never change after release.
library;

/// A kind of content with a numbered id: a prefix and a fixed count of digits.
enum ContentIdKind {
  tutorial('t', 2),
  story('s', 2),
  house('h', 3),
  cold('c', 3),
  odd('o', 2),
  parcel('p', 3),
  cabinet('z', 3),
  letter('l', 3),
  goods('g', 2),
  boardStep('b', 2);

  const ContentIdKind(this.prefix, this.digits);

  final String prefix;
  final int digits;

  /// The id with this number, such as `h017`.
  String format(int number) {
    final text = number.toString().padLeft(digits, '0');
    if (number < 0 || text.length > digits) {
      throw RangeError('$number does not fit an id of kind $name');
    }
    return '$prefix$text';
  }

  /// The kind of [id], or null if it is not a numbered content id.
  static ContentIdKind? of(String id) {
    for (final kind in values) {
      if (id.length == kind.digits + 1 &&
          id.startsWith(kind.prefix) &&
          _digits.hasMatch(id.substring(1))) {
        return kind;
      }
    }
    return null;
  }
}

final RegExp _digits = RegExp(r'^[0-9]+$');
final RegExp _local = RegExp(r'^[A-Za-z0-9_]+$');
final RegExp _address = RegExp(r'^[a-z]+[0-9]+$');
final RegExp _sharedPicture = RegExp(r'^r_[a-z]+(_[a-z]+)+_[a-z]$');
final RegExp _roomPicture = RegExp(r'^r_[a-z]+[0-9]+(_[a-z]+)+_[a-z]$');

/// A short id inside a case, such as `C4` or `wall_light`.
bool isLocalId(String id) => _local.hasMatch(id);

/// An address, such as `kl2`.
bool isAddressId(String id) => _address.hasMatch(id);

/// A room picture of an address, such as `r_kl2_parlour_a`.
bool isRoomPictureId(String id) => _roomPicture.hasMatch(id);

/// A room picture that belongs to no address, such as `r_town_records_a`:
/// `r_`, a group without digits, one or more words, and one letter. The
/// group is `town` for a shared place, `story` for the special room of a
/// story case and `office` for the office.
bool isSharedRoomPictureId(String id) => _sharedPicture.hasMatch(id);

/// The id of a thing outside its case, such as `h017/C4`.
class FullId {
  FullId(this.caseId, this.localId) {
    if (!isLocalId(caseId) || !isLocalId(localId)) {
      throw FormatException('not a valid full id', '$caseId/$localId');
    }
  }

  factory FullId.parse(String text) {
    final parts = text.split('/');
    if (parts.length != 2) throw FormatException('not a valid full id', text);
    return FullId(parts[0], parts[1]);
  }

  final String caseId;
  final String localId;

  @override
  String toString() => '$caseId/$localId';

  @override
  bool operator ==(Object other) =>
      other is FullId && other.caseId == caseId && other.localId == localId;

  @override
  int get hashCode => Object.hash(caseId, localId);
}
