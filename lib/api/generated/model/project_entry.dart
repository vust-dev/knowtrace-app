//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ProjectEntry {
  /// Returns a new [ProjectEntry] instance.
  ProjectEntry({
    required this.createdAt,
    required this.deletedAt,
    required this.id,
    required this.name,
    required this.workspaceId,
  });

  String createdAt;

  String? deletedAt;

  String id;

  String name;

  String workspaceId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ProjectEntry &&
    other.createdAt == createdAt &&
    other.deletedAt == deletedAt &&
    other.id == id &&
    other.name == name &&
    other.workspaceId == workspaceId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt.hashCode) +
    (deletedAt == null ? 0 : deletedAt!.hashCode) +
    (id.hashCode) +
    (name.hashCode) +
    (workspaceId.hashCode);

  @override
  String toString() => 'ProjectEntry[createdAt=$createdAt, deletedAt=$deletedAt, id=$id, name=$name, workspaceId=$workspaceId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'created_at'] = this.createdAt;
    if (this.deletedAt != null) {
      json[r'deleted_at'] = this.deletedAt;
    } else {
      json[r'deleted_at'] = null;
    }
      json[r'id'] = this.id;
      json[r'name'] = this.name;
      json[r'workspace_id'] = this.workspaceId;
    return json;
  }

  /// Returns a new [ProjectEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ProjectEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'created_at'), 'Required key "ProjectEntry[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "ProjectEntry[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'deleted_at'), 'Required key "ProjectEntry[deleted_at]" is missing from JSON.');
        assert(json.containsKey(r'id'), 'Required key "ProjectEntry[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "ProjectEntry[id]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "ProjectEntry[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "ProjectEntry[name]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_id'), 'Required key "ProjectEntry[workspace_id]" is missing from JSON.');
        assert(json[r'workspace_id'] != null, 'Required key "ProjectEntry[workspace_id]" has a null value in JSON.');
        return true;
      }());

      return ProjectEntry(
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        deletedAt: mapValueOfType<String>(json, r'deleted_at'),
        id: mapValueOfType<String>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        workspaceId: mapValueOfType<String>(json, r'workspace_id')!,
      );
    }
    return null;
  }

  static List<ProjectEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ProjectEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ProjectEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ProjectEntry> mapFromJson(dynamic json) {
    final map = <String, ProjectEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ProjectEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ProjectEntry-objects as value to a dart map
  static Map<String, List<ProjectEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ProjectEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ProjectEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'created_at',
    'deleted_at',
    'id',
    'name',
    'workspace_id',
  };
}

