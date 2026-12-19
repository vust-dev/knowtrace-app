//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Appearance {
  /// Returns a new [Appearance] instance.
  Appearance({
    required this.dismissed,
    required this.enabled,
    required this.motion,
  });

  String? dismissed;

  bool enabled;

  Object? motion;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Appearance &&
    other.dismissed == dismissed &&
    other.enabled == enabled &&
    other.motion == motion;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (dismissed == null ? 0 : dismissed!.hashCode) +
    (enabled.hashCode) +
    (motion == null ? 0 : motion!.hashCode);

  @override
  String toString() => 'Appearance[dismissed=$dismissed, enabled=$enabled, motion=$motion]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.dismissed != null) {
      json[r'dismissed'] = this.dismissed;
    } else {
      json[r'dismissed'] = null;
    }
      json[r'enabled'] = this.enabled;
    if (this.motion != null) {
      json[r'motion'] = this.motion;
    } else {
      json[r'motion'] = null;
    }
    return json;
  }

  /// Returns a new [Appearance] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Appearance? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'dismissed'), 'Required key "Appearance[dismissed]" is missing from JSON.');
        assert(json.containsKey(r'enabled'), 'Required key "Appearance[enabled]" is missing from JSON.');
        assert(json[r'enabled'] != null, 'Required key "Appearance[enabled]" has a null value in JSON.');
        assert(json.containsKey(r'motion'), 'Required key "Appearance[motion]" is missing from JSON.');
        return true;
      }());

      return Appearance(
        dismissed: mapValueOfType<String>(json, r'dismissed'),
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        motion: mapValueOfType<Object>(json, r'motion'),
      );
    }
    return null;
  }

  static List<Appearance> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Appearance>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Appearance.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Appearance> mapFromJson(dynamic json) {
    final map = <String, Appearance>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Appearance.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Appearance-objects as value to a dart map
  static Map<String, List<Appearance>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Appearance>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Appearance.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'dismissed',
    'enabled',
    'motion',
  };
}

