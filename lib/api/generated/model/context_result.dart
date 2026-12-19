//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ContextResult {
  /// Returns a new [ContextResult] instance.
  ContextResult({
    required this.configVersion,
    required this.memoryVersion,
  });

  /// Minimum value: 0
  int configVersion;

  /// Minimum value: 0
  int memoryVersion;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ContextResult &&
    other.configVersion == configVersion &&
    other.memoryVersion == memoryVersion;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (configVersion.hashCode) +
    (memoryVersion.hashCode);

  @override
  String toString() => 'ContextResult[configVersion=$configVersion, memoryVersion=$memoryVersion]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'config_version'] = this.configVersion;
      json[r'memory_version'] = this.memoryVersion;
    return json;
  }

  /// Returns a new [ContextResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContextResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'config_version'), 'Required key "ContextResult[config_version]" is missing from JSON.');
        assert(json[r'config_version'] != null, 'Required key "ContextResult[config_version]" has a null value in JSON.');
        assert(json.containsKey(r'memory_version'), 'Required key "ContextResult[memory_version]" is missing from JSON.');
        assert(json[r'memory_version'] != null, 'Required key "ContextResult[memory_version]" has a null value in JSON.');
        return true;
      }());

      return ContextResult(
        configVersion: mapValueOfType<int>(json, r'config_version')!,
        memoryVersion: mapValueOfType<int>(json, r'memory_version')!,
      );
    }
    return null;
  }

  static List<ContextResult> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ContextResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContextResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContextResult> mapFromJson(dynamic json) {
    final map = <String, ContextResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContextResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContextResult-objects as value to a dart map
  static Map<String, List<ContextResult>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ContextResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContextResult.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'config_version',
    'memory_version',
  };
}

