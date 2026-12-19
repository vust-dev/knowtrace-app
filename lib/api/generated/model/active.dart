//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Active {
  /// Returns a new [Active] instance.
  Active({
    required this.isActive,
  });

  bool isActive;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Active &&
    other.isActive == isActive;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (isActive.hashCode);

  @override
  String toString() => 'Active[isActive=$isActive]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'is_active'] = this.isActive;
    return json;
  }

  /// Returns a new [Active] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Active? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'is_active'), 'Required key "Active[is_active]" is missing from JSON.');
        assert(json[r'is_active'] != null, 'Required key "Active[is_active]" has a null value in JSON.');
        return true;
      }());

      return Active(
        isActive: mapValueOfType<bool>(json, r'is_active')!,
      );
    }
    return null;
  }

  static List<Active> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Active>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Active.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Active> mapFromJson(dynamic json) {
    final map = <String, Active>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Active.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Active-objects as value to a dart map
  static Map<String, List<Active>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Active>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Active.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'is_active',
  };
}

