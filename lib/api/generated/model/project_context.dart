//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ProjectContext {
  /// Returns a new [ProjectContext] instance.
  ProjectContext({
    required this.canManage,
    required this.complete,
    required this.configVersion,
    this.entries = const [],
    required this.memoryVersion,
    this.nextCursor,
    this.omitted = const [],
    required this.projectId,
    this.removed = const [],
    this.shared,
  });

  bool canManage;

  bool complete;

  /// Minimum value: 0
  int configVersion;

  List<ContextEntry> entries;

  /// Minimum value: 0
  int memoryVersion;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? nextCursor;

  List<String> omitted;

  String projectId;

  List<String> removed;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? shared;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ProjectContext &&
    other.canManage == canManage &&
    other.complete == complete &&
    other.configVersion == configVersion &&
    _deepEquality.equals(other.entries, entries) &&
    other.memoryVersion == memoryVersion &&
    other.nextCursor == nextCursor &&
    _deepEquality.equals(other.omitted, omitted) &&
    other.projectId == projectId &&
    _deepEquality.equals(other.removed, removed) &&
    other.shared == shared;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (canManage.hashCode) +
    (complete.hashCode) +
    (configVersion.hashCode) +
    (entries.hashCode) +
    (memoryVersion.hashCode) +
    (nextCursor == null ? 0 : nextCursor!.hashCode) +
    (omitted.hashCode) +
    (projectId.hashCode) +
    (removed.hashCode) +
    (shared == null ? 0 : shared!.hashCode);

  @override
  String toString() => 'ProjectContext[canManage=$canManage, complete=$complete, configVersion=$configVersion, entries=$entries, memoryVersion=$memoryVersion, nextCursor=$nextCursor, omitted=$omitted, projectId=$projectId, removed=$removed, shared=$shared]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'can_manage'] = this.canManage;
      json[r'complete'] = this.complete;
      json[r'config_version'] = this.configVersion;
      json[r'entries'] = this.entries;
      json[r'memory_version'] = this.memoryVersion;
    if (this.nextCursor != null) {
      json[r'next_cursor'] = this.nextCursor;
    } else {
      json[r'next_cursor'] = null;
    }
      json[r'omitted'] = this.omitted;
      json[r'project_id'] = this.projectId;
      json[r'removed'] = this.removed;
    if (this.shared != null) {
      json[r'shared'] = this.shared;
    } else {
      json[r'shared'] = null;
    }
    return json;
  }

  /// Returns a new [ProjectContext] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ProjectContext? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'can_manage'), 'Required key "ProjectContext[can_manage]" is missing from JSON.');
        assert(json[r'can_manage'] != null, 'Required key "ProjectContext[can_manage]" has a null value in JSON.');
        assert(json.containsKey(r'complete'), 'Required key "ProjectContext[complete]" is missing from JSON.');
        assert(json[r'complete'] != null, 'Required key "ProjectContext[complete]" has a null value in JSON.');
        assert(json.containsKey(r'config_version'), 'Required key "ProjectContext[config_version]" is missing from JSON.');
        assert(json[r'config_version'] != null, 'Required key "ProjectContext[config_version]" has a null value in JSON.');
        assert(json.containsKey(r'entries'), 'Required key "ProjectContext[entries]" is missing from JSON.');
        assert(json[r'entries'] != null, 'Required key "ProjectContext[entries]" has a null value in JSON.');
        assert(json.containsKey(r'memory_version'), 'Required key "ProjectContext[memory_version]" is missing from JSON.');
        assert(json[r'memory_version'] != null, 'Required key "ProjectContext[memory_version]" has a null value in JSON.');
        assert(json.containsKey(r'omitted'), 'Required key "ProjectContext[omitted]" is missing from JSON.');
        assert(json[r'omitted'] != null, 'Required key "ProjectContext[omitted]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "ProjectContext[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "ProjectContext[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'removed'), 'Required key "ProjectContext[removed]" is missing from JSON.');
        assert(json[r'removed'] != null, 'Required key "ProjectContext[removed]" has a null value in JSON.');
        return true;
      }());

      return ProjectContext(
        canManage: mapValueOfType<bool>(json, r'can_manage')!,
        complete: mapValueOfType<bool>(json, r'complete')!,
        configVersion: mapValueOfType<int>(json, r'config_version')!,
        entries: ContextEntry.listFromJson(json[r'entries']),
        memoryVersion: mapValueOfType<int>(json, r'memory_version')!,
        nextCursor: mapValueOfType<String>(json, r'next_cursor'),
        omitted: json[r'omitted'] is Iterable
            ? (json[r'omitted'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        projectId: mapValueOfType<String>(json, r'project_id')!,
        removed: json[r'removed'] is Iterable
            ? (json[r'removed'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        shared: mapValueOfType<bool>(json, r'shared'),
      );
    }
    return null;
  }

  static List<ProjectContext> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ProjectContext>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ProjectContext.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ProjectContext> mapFromJson(dynamic json) {
    final map = <String, ProjectContext>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ProjectContext.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ProjectContext-objects as value to a dart map
  static Map<String, List<ProjectContext>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ProjectContext>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ProjectContext.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'can_manage',
    'complete',
    'config_version',
    'entries',
    'memory_version',
    'omitted',
    'project_id',
    'removed',
  };
}

