//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DefaultWorkspace {
  /// Returns a new [DefaultWorkspace] instance.
  DefaultWorkspace({
    required this.enabled,
  });

  /// 开启会替换本人的默认工作空间，关闭只取消当前空间。
  bool enabled;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DefaultWorkspace &&
    other.enabled == enabled;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (enabled.hashCode);

  @override
  String toString() => 'DefaultWorkspace[enabled=$enabled]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'enabled'] = this.enabled;
    return json;
  }

  /// Returns a new [DefaultWorkspace] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DefaultWorkspace? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'enabled'), 'Required key "DefaultWorkspace[enabled]" is missing from JSON.');
        assert(json[r'enabled'] != null, 'Required key "DefaultWorkspace[enabled]" has a null value in JSON.');
        return true;
      }());

      return DefaultWorkspace(
        enabled: mapValueOfType<bool>(json, r'enabled')!,
      );
    }
    return null;
  }

  static List<DefaultWorkspace> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DefaultWorkspace>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DefaultWorkspace.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DefaultWorkspace> mapFromJson(dynamic json) {
    final map = <String, DefaultWorkspace>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DefaultWorkspace.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DefaultWorkspace-objects as value to a dart map
  static Map<String, List<DefaultWorkspace>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<DefaultWorkspace>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DefaultWorkspace.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'enabled',
  };
}

