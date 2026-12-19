//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AnnotationSource {
  /// Returns a new [AnnotationSource] instance.
  AnnotationSource({
    required this.documentId,
    required this.projectId,
    required this.projectName,
    required this.title,
    required this.workspaceId,
    required this.workspaceName,
  });

  String documentId;

  String projectId;

  String projectName;

  String title;

  String workspaceId;

  String workspaceName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AnnotationSource &&
    other.documentId == documentId &&
    other.projectId == projectId &&
    other.projectName == projectName &&
    other.title == title &&
    other.workspaceId == workspaceId &&
    other.workspaceName == workspaceName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (documentId.hashCode) +
    (projectId.hashCode) +
    (projectName.hashCode) +
    (title.hashCode) +
    (workspaceId.hashCode) +
    (workspaceName.hashCode);

  @override
  String toString() => 'AnnotationSource[documentId=$documentId, projectId=$projectId, projectName=$projectName, title=$title, workspaceId=$workspaceId, workspaceName=$workspaceName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'document_id'] = this.documentId;
      json[r'project_id'] = this.projectId;
      json[r'project_name'] = this.projectName;
      json[r'title'] = this.title;
      json[r'workspace_id'] = this.workspaceId;
      json[r'workspace_name'] = this.workspaceName;
    return json;
  }

  /// Returns a new [AnnotationSource] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AnnotationSource? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'document_id'), 'Required key "AnnotationSource[document_id]" is missing from JSON.');
        assert(json[r'document_id'] != null, 'Required key "AnnotationSource[document_id]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "AnnotationSource[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "AnnotationSource[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'project_name'), 'Required key "AnnotationSource[project_name]" is missing from JSON.');
        assert(json[r'project_name'] != null, 'Required key "AnnotationSource[project_name]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "AnnotationSource[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "AnnotationSource[title]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_id'), 'Required key "AnnotationSource[workspace_id]" is missing from JSON.');
        assert(json[r'workspace_id'] != null, 'Required key "AnnotationSource[workspace_id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_name'), 'Required key "AnnotationSource[workspace_name]" is missing from JSON.');
        assert(json[r'workspace_name'] != null, 'Required key "AnnotationSource[workspace_name]" has a null value in JSON.');
        return true;
      }());

      return AnnotationSource(
        documentId: mapValueOfType<String>(json, r'document_id')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        projectName: mapValueOfType<String>(json, r'project_name')!,
        title: mapValueOfType<String>(json, r'title')!,
        workspaceId: mapValueOfType<String>(json, r'workspace_id')!,
        workspaceName: mapValueOfType<String>(json, r'workspace_name')!,
      );
    }
    return null;
  }

  static List<AnnotationSource> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AnnotationSource>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AnnotationSource.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AnnotationSource> mapFromJson(dynamic json) {
    final map = <String, AnnotationSource>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AnnotationSource.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AnnotationSource-objects as value to a dart map
  static Map<String, List<AnnotationSource>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AnnotationSource>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AnnotationSource.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'document_id',
    'project_id',
    'project_name',
    'title',
    'workspace_id',
    'workspace_name',
  };
}

