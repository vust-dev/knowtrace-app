//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DefaultProject {
  /// Returns a new [DefaultProject] instance.
  DefaultProject({
    required this.enabled,
    required this.projectId,
  });

  /// 开启会替换本人在当前空间的旧选择，关闭只取消指定项目。
  bool enabled;

  String projectId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DefaultProject &&
    other.enabled == enabled &&
    other.projectId == projectId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (enabled.hashCode) +
    (projectId.hashCode);

  @override
  String toString() => 'DefaultProject[enabled=$enabled, projectId=$projectId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'enabled'] = this.enabled;
      json[r'project_id'] = this.projectId;
    return json;
  }

  /// Returns a new [DefaultProject] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DefaultProject? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'enabled'), 'Required key "DefaultProject[enabled]" is missing from JSON.');
        assert(json[r'enabled'] != null, 'Required key "DefaultProject[enabled]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "DefaultProject[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "DefaultProject[project_id]" has a null value in JSON.');
        return true;
      }());

      return DefaultProject(
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
      );
    }
    return null;
  }

  static List<DefaultProject> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DefaultProject>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DefaultProject.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DefaultProject> mapFromJson(dynamic json) {
    final map = <String, DefaultProject>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DefaultProject.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DefaultProject-objects as value to a dart map
  static Map<String, List<DefaultProject>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<DefaultProject>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DefaultProject.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'enabled',
    'project_id',
  };
}

