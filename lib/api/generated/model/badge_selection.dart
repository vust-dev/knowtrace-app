//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class BadgeSelection {
  /// Returns a new [BadgeSelection] instance.
  BadgeSelection({
    this.badges = const {},
  });

  Set<String> badges;

  @override
  bool operator ==(Object other) => identical(this, other) || other is BadgeSelection &&
    _deepEquality.equals(other.badges, badges);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (badges.hashCode);

  @override
  String toString() => 'BadgeSelection[badges=$badges]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'badges'] = this.badges.toList(growable: false);
    return json;
  }

  /// Returns a new [BadgeSelection] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BadgeSelection? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'badges'), 'Required key "BadgeSelection[badges]" is missing from JSON.');
        assert(json[r'badges'] != null, 'Required key "BadgeSelection[badges]" has a null value in JSON.');
        return true;
      }());

      return BadgeSelection(
        badges: json[r'badges'] is Iterable
            ? (json[r'badges'] as Iterable).cast<String>().toSet()
            : const {},
      );
    }
    return null;
  }

  static List<BadgeSelection> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BadgeSelection>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BadgeSelection.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BadgeSelection> mapFromJson(dynamic json) {
    final map = <String, BadgeSelection>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BadgeSelection.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BadgeSelection-objects as value to a dart map
  static Map<String, List<BadgeSelection>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<BadgeSelection>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BadgeSelection.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'badges',
  };
}

