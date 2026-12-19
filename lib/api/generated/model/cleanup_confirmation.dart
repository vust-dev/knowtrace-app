//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CleanupConfirmation {
  /// Returns a new [CleanupConfirmation] instance.
  CleanupConfirmation({
    required this.confirmation,
  });

  String confirmation;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CleanupConfirmation &&
    other.confirmation == confirmation;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (confirmation.hashCode);

  @override
  String toString() => 'CleanupConfirmation[confirmation=$confirmation]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'confirmation'] = this.confirmation;
    return json;
  }

  /// Returns a new [CleanupConfirmation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CleanupConfirmation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'confirmation'), 'Required key "CleanupConfirmation[confirmation]" is missing from JSON.');
        assert(json[r'confirmation'] != null, 'Required key "CleanupConfirmation[confirmation]" has a null value in JSON.');
        return true;
      }());

      return CleanupConfirmation(
        confirmation: mapValueOfType<String>(json, r'confirmation')!,
      );
    }
    return null;
  }

  static List<CleanupConfirmation> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CleanupConfirmation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CleanupConfirmation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CleanupConfirmation> mapFromJson(dynamic json) {
    final map = <String, CleanupConfirmation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CleanupConfirmation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CleanupConfirmation-objects as value to a dart map
  static Map<String, List<CleanupConfirmation>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CleanupConfirmation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CleanupConfirmation.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'confirmation',
  };
}

