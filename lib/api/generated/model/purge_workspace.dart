//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PurgeWorkspace {
  /// Returns a new [PurgeWorkspace] instance.
  PurgeWorkspace({
    required this.confirmName,
  });

  String confirmName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PurgeWorkspace &&
    other.confirmName == confirmName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (confirmName.hashCode);

  @override
  String toString() => 'PurgeWorkspace[confirmName=$confirmName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'confirm_name'] = this.confirmName;
    return json;
  }

  /// Returns a new [PurgeWorkspace] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PurgeWorkspace? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'confirm_name'), 'Required key "PurgeWorkspace[confirm_name]" is missing from JSON.');
        assert(json[r'confirm_name'] != null, 'Required key "PurgeWorkspace[confirm_name]" has a null value in JSON.');
        return true;
      }());

      return PurgeWorkspace(
        confirmName: mapValueOfType<String>(json, r'confirm_name')!,
      );
    }
    return null;
  }

  static List<PurgeWorkspace> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PurgeWorkspace>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PurgeWorkspace.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PurgeWorkspace> mapFromJson(dynamic json) {
    final map = <String, PurgeWorkspace>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PurgeWorkspace.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PurgeWorkspace-objects as value to a dart map
  static Map<String, List<PurgeWorkspace>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PurgeWorkspace>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PurgeWorkspace.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'confirm_name',
  };
}

