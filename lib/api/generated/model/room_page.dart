//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RoomPage {
  /// Returns a new [RoomPage] instance.
  RoomPage({
    required this.archived,
    required this.hasMore,
    this.items = const [],
    required this.nextCursor,
  });

  bool archived;

  bool hasMore;

  List<RoomMessage> items;

  /// Minimum value: 0
  int nextCursor;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RoomPage &&
    other.archived == archived &&
    other.hasMore == hasMore &&
    _deepEquality.equals(other.items, items) &&
    other.nextCursor == nextCursor;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (archived.hashCode) +
    (hasMore.hashCode) +
    (items.hashCode) +
    (nextCursor.hashCode);

  @override
  String toString() => 'RoomPage[archived=$archived, hasMore=$hasMore, items=$items, nextCursor=$nextCursor]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'archived'] = this.archived;
      json[r'has_more'] = this.hasMore;
      json[r'items'] = this.items;
      json[r'next_cursor'] = this.nextCursor;
    return json;
  }

  /// Returns a new [RoomPage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RoomPage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'archived'), 'Required key "RoomPage[archived]" is missing from JSON.');
        assert(json[r'archived'] != null, 'Required key "RoomPage[archived]" has a null value in JSON.');
        assert(json.containsKey(r'has_more'), 'Required key "RoomPage[has_more]" is missing from JSON.');
        assert(json[r'has_more'] != null, 'Required key "RoomPage[has_more]" has a null value in JSON.');
        assert(json.containsKey(r'items'), 'Required key "RoomPage[items]" is missing from JSON.');
        assert(json[r'items'] != null, 'Required key "RoomPage[items]" has a null value in JSON.');
        assert(json.containsKey(r'next_cursor'), 'Required key "RoomPage[next_cursor]" is missing from JSON.');
        assert(json[r'next_cursor'] != null, 'Required key "RoomPage[next_cursor]" has a null value in JSON.');
        return true;
      }());

      return RoomPage(
        archived: mapValueOfType<bool>(json, r'archived')!,
        hasMore: mapValueOfType<bool>(json, r'has_more')!,
        items: RoomMessage.listFromJson(json[r'items']),
        nextCursor: mapValueOfType<int>(json, r'next_cursor')!,
      );
    }
    return null;
  }

  static List<RoomPage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoomPage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoomPage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RoomPage> mapFromJson(dynamic json) {
    final map = <String, RoomPage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RoomPage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RoomPage-objects as value to a dart map
  static Map<String, List<RoomPage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RoomPage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RoomPage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'archived',
    'has_more',
    'items',
    'next_cursor',
  };
}

