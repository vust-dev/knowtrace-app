//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RoomReceipt {
  /// Returns a new [RoomReceipt] instance.
  RoomReceipt({
    this.memberId,
    required this.position,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? memberId;

  /// Minimum value: 0
  int position;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RoomReceipt &&
    other.memberId == memberId &&
    other.position == position;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (memberId == null ? 0 : memberId!.hashCode) +
    (position.hashCode);

  @override
  String toString() => 'RoomReceipt[memberId=$memberId, position=$position]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.memberId != null) {
      json[r'member_id'] = this.memberId;
    } else {
      json[r'member_id'] = null;
    }
      json[r'position'] = this.position;
    return json;
  }

  /// Returns a new [RoomReceipt] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RoomReceipt? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'position'), 'Required key "RoomReceipt[position]" is missing from JSON.');
        assert(json[r'position'] != null, 'Required key "RoomReceipt[position]" has a null value in JSON.');
        return true;
      }());

      return RoomReceipt(
        memberId: mapValueOfType<String>(json, r'member_id'),
        position: mapValueOfType<int>(json, r'position')!,
      );
    }
    return null;
  }

  static List<RoomReceipt> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoomReceipt>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoomReceipt.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RoomReceipt> mapFromJson(dynamic json) {
    final map = <String, RoomReceipt>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RoomReceipt.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RoomReceipt-objects as value to a dart map
  static Map<String, List<RoomReceipt>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RoomReceipt>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RoomReceipt.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'position',
  };
}

