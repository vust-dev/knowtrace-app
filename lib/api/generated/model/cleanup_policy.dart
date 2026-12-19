//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CleanupPolicy {
  /// Returns a new [CleanupPolicy] instance.
  CleanupPolicy({
    required this.enabled,
    required this.runTime,
    required this.shareDays,
    required this.tokenDays,
  });

  bool enabled;

  String runTime;

  /// Minimum value: 1
  /// Maximum value: 3650
  int shareDays;

  /// Minimum value: 1
  /// Maximum value: 3650
  int tokenDays;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CleanupPolicy &&
    other.enabled == enabled &&
    other.runTime == runTime &&
    other.shareDays == shareDays &&
    other.tokenDays == tokenDays;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (enabled.hashCode) +
    (runTime.hashCode) +
    (shareDays.hashCode) +
    (tokenDays.hashCode);

  @override
  String toString() => 'CleanupPolicy[enabled=$enabled, runTime=$runTime, shareDays=$shareDays, tokenDays=$tokenDays]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'enabled'] = this.enabled;
      json[r'run_time'] = this.runTime;
      json[r'share_days'] = this.shareDays;
      json[r'token_days'] = this.tokenDays;
    return json;
  }

  /// Returns a new [CleanupPolicy] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CleanupPolicy? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'enabled'), 'Required key "CleanupPolicy[enabled]" is missing from JSON.');
        assert(json[r'enabled'] != null, 'Required key "CleanupPolicy[enabled]" has a null value in JSON.');
        assert(json.containsKey(r'run_time'), 'Required key "CleanupPolicy[run_time]" is missing from JSON.');
        assert(json[r'run_time'] != null, 'Required key "CleanupPolicy[run_time]" has a null value in JSON.');
        assert(json.containsKey(r'share_days'), 'Required key "CleanupPolicy[share_days]" is missing from JSON.');
        assert(json[r'share_days'] != null, 'Required key "CleanupPolicy[share_days]" has a null value in JSON.');
        assert(json.containsKey(r'token_days'), 'Required key "CleanupPolicy[token_days]" is missing from JSON.');
        assert(json[r'token_days'] != null, 'Required key "CleanupPolicy[token_days]" has a null value in JSON.');
        return true;
      }());

      return CleanupPolicy(
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        runTime: mapValueOfType<String>(json, r'run_time')!,
        shareDays: mapValueOfType<int>(json, r'share_days')!,
        tokenDays: mapValueOfType<int>(json, r'token_days')!,
      );
    }
    return null;
  }

  static List<CleanupPolicy> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CleanupPolicy>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CleanupPolicy.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CleanupPolicy> mapFromJson(dynamic json) {
    final map = <String, CleanupPolicy>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CleanupPolicy.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CleanupPolicy-objects as value to a dart map
  static Map<String, List<CleanupPolicy>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CleanupPolicy>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CleanupPolicy.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'enabled',
    'run_time',
    'share_days',
    'token_days',
  };
}

