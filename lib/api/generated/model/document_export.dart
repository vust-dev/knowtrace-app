//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DocumentExport {
  /// Returns a new [DocumentExport] instance.
  DocumentExport({
    required this.projectId,
    required this.revisionId,
    required this.workspaceId,
  });

  String projectId;

  String revisionId;

  String workspaceId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DocumentExport &&
    other.projectId == projectId &&
    other.revisionId == revisionId &&
    other.workspaceId == workspaceId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (projectId.hashCode) +
    (revisionId.hashCode) +
    (workspaceId.hashCode);

  @override
  String toString() => 'DocumentExport[projectId=$projectId, revisionId=$revisionId, workspaceId=$workspaceId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'project_id'] = this.projectId;
      json[r'revision_id'] = this.revisionId;
      json[r'workspace_id'] = this.workspaceId;
    return json;
  }

  /// Returns a new [DocumentExport] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DocumentExport? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'project_id'), 'Required key "DocumentExport[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "DocumentExport[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'revision_id'), 'Required key "DocumentExport[revision_id]" is missing from JSON.');
        assert(json[r'revision_id'] != null, 'Required key "DocumentExport[revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_id'), 'Required key "DocumentExport[workspace_id]" is missing from JSON.');
        assert(json[r'workspace_id'] != null, 'Required key "DocumentExport[workspace_id]" has a null value in JSON.');
        return true;
      }());

      return DocumentExport(
        projectId: mapValueOfType<String>(json, r'project_id')!,
        revisionId: mapValueOfType<String>(json, r'revision_id')!,
        workspaceId: mapValueOfType<String>(json, r'workspace_id')!,
      );
    }
    return null;
  }

  static List<DocumentExport> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DocumentExport>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DocumentExport.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DocumentExport> mapFromJson(dynamic json) {
    final map = <String, DocumentExport>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DocumentExport.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DocumentExport-objects as value to a dart map
  static Map<String, List<DocumentExport>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<DocumentExport>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DocumentExport.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'project_id',
    'revision_id',
    'workspace_id',
  };
}

