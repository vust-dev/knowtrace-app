//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AuditRecordContext {
  /// Returns a new [AuditRecordContext] instance.
  AuditRecordContext({
    required this.project,
    required this.revisionNumber,
    required this.title,
    required this.workspace,
    required this.projectId,
    required this.projectName,
    required this.revokedShares,
    required this.sourceName,
    required this.sourceWorkspaceId,
    required this.targetName,
    required this.targetWorkspaceId,
    required this.updatedTokens,
    this.added = const [],
    this.removed = const [],
  });

  String project;

  int revisionNumber;

  String title;

  String workspace;

  String projectId;

  String projectName;

  /// Minimum value: 0
  int revokedShares;

  String sourceName;

  String sourceWorkspaceId;

  String targetName;

  String targetWorkspaceId;

  /// Minimum value: 0
  int updatedTokens;

  List<String> added;

  List<String> removed;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AuditRecordContext &&
    other.project == project &&
    other.revisionNumber == revisionNumber &&
    other.title == title &&
    other.workspace == workspace &&
    other.projectId == projectId &&
    other.projectName == projectName &&
    other.revokedShares == revokedShares &&
    other.sourceName == sourceName &&
    other.sourceWorkspaceId == sourceWorkspaceId &&
    other.targetName == targetName &&
    other.targetWorkspaceId == targetWorkspaceId &&
    other.updatedTokens == updatedTokens &&
    _deepEquality.equals(other.added, added) &&
    _deepEquality.equals(other.removed, removed);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (project.hashCode) +
    (revisionNumber.hashCode) +
    (title.hashCode) +
    (workspace.hashCode) +
    (projectId.hashCode) +
    (projectName.hashCode) +
    (revokedShares.hashCode) +
    (sourceName.hashCode) +
    (sourceWorkspaceId.hashCode) +
    (targetName.hashCode) +
    (targetWorkspaceId.hashCode) +
    (updatedTokens.hashCode) +
    (added.hashCode) +
    (removed.hashCode);

  @override
  String toString() => 'AuditRecordContext[project=$project, revisionNumber=$revisionNumber, title=$title, workspace=$workspace, projectId=$projectId, projectName=$projectName, revokedShares=$revokedShares, sourceName=$sourceName, sourceWorkspaceId=$sourceWorkspaceId, targetName=$targetName, targetWorkspaceId=$targetWorkspaceId, updatedTokens=$updatedTokens, added=$added, removed=$removed]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'project'] = this.project;
      json[r'revision_number'] = this.revisionNumber;
      json[r'title'] = this.title;
      json[r'workspace'] = this.workspace;
      json[r'project_id'] = this.projectId;
      json[r'project_name'] = this.projectName;
      json[r'revoked_shares'] = this.revokedShares;
      json[r'source_name'] = this.sourceName;
      json[r'source_workspace_id'] = this.sourceWorkspaceId;
      json[r'target_name'] = this.targetName;
      json[r'target_workspace_id'] = this.targetWorkspaceId;
      json[r'updated_tokens'] = this.updatedTokens;
      json[r'added'] = this.added;
      json[r'removed'] = this.removed;
    return json;
  }

  /// Returns a new [AuditRecordContext] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AuditRecordContext? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'project'), 'Required key "AuditRecordContext[project]" is missing from JSON.');
        assert(json[r'project'] != null, 'Required key "AuditRecordContext[project]" has a null value in JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "AuditRecordContext[revision_number]" is missing from JSON.');
        assert(json[r'revision_number'] != null, 'Required key "AuditRecordContext[revision_number]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "AuditRecordContext[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "AuditRecordContext[title]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "AuditRecordContext[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "AuditRecordContext[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "AuditRecordContext[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "AuditRecordContext[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'project_name'), 'Required key "AuditRecordContext[project_name]" is missing from JSON.');
        assert(json[r'project_name'] != null, 'Required key "AuditRecordContext[project_name]" has a null value in JSON.');
        assert(json.containsKey(r'revoked_shares'), 'Required key "AuditRecordContext[revoked_shares]" is missing from JSON.');
        assert(json[r'revoked_shares'] != null, 'Required key "AuditRecordContext[revoked_shares]" has a null value in JSON.');
        assert(json.containsKey(r'source_name'), 'Required key "AuditRecordContext[source_name]" is missing from JSON.');
        assert(json[r'source_name'] != null, 'Required key "AuditRecordContext[source_name]" has a null value in JSON.');
        assert(json.containsKey(r'source_workspace_id'), 'Required key "AuditRecordContext[source_workspace_id]" is missing from JSON.');
        assert(json[r'source_workspace_id'] != null, 'Required key "AuditRecordContext[source_workspace_id]" has a null value in JSON.');
        assert(json.containsKey(r'target_name'), 'Required key "AuditRecordContext[target_name]" is missing from JSON.');
        assert(json[r'target_name'] != null, 'Required key "AuditRecordContext[target_name]" has a null value in JSON.');
        assert(json.containsKey(r'target_workspace_id'), 'Required key "AuditRecordContext[target_workspace_id]" is missing from JSON.');
        assert(json[r'target_workspace_id'] != null, 'Required key "AuditRecordContext[target_workspace_id]" has a null value in JSON.');
        assert(json.containsKey(r'updated_tokens'), 'Required key "AuditRecordContext[updated_tokens]" is missing from JSON.');
        assert(json[r'updated_tokens'] != null, 'Required key "AuditRecordContext[updated_tokens]" has a null value in JSON.');
        assert(json.containsKey(r'added'), 'Required key "AuditRecordContext[added]" is missing from JSON.');
        assert(json[r'added'] != null, 'Required key "AuditRecordContext[added]" has a null value in JSON.');
        assert(json.containsKey(r'removed'), 'Required key "AuditRecordContext[removed]" is missing from JSON.');
        assert(json[r'removed'] != null, 'Required key "AuditRecordContext[removed]" has a null value in JSON.');
        return true;
      }());

      return AuditRecordContext(
        project: mapValueOfType<String>(json, r'project')!,
        revisionNumber: mapValueOfType<int>(json, r'revision_number')!,
        title: mapValueOfType<String>(json, r'title')!,
        workspace: mapValueOfType<String>(json, r'workspace')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        projectName: mapValueOfType<String>(json, r'project_name')!,
        revokedShares: mapValueOfType<int>(json, r'revoked_shares')!,
        sourceName: mapValueOfType<String>(json, r'source_name')!,
        sourceWorkspaceId: mapValueOfType<String>(json, r'source_workspace_id')!,
        targetName: mapValueOfType<String>(json, r'target_name')!,
        targetWorkspaceId: mapValueOfType<String>(json, r'target_workspace_id')!,
        updatedTokens: mapValueOfType<int>(json, r'updated_tokens')!,
        added: json[r'added'] is Iterable
            ? (json[r'added'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        removed: json[r'removed'] is Iterable
            ? (json[r'removed'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<AuditRecordContext> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AuditRecordContext>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AuditRecordContext.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AuditRecordContext> mapFromJson(dynamic json) {
    final map = <String, AuditRecordContext>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AuditRecordContext.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AuditRecordContext-objects as value to a dart map
  static Map<String, List<AuditRecordContext>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AuditRecordContext>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AuditRecordContext.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'project',
    'revision_number',
    'title',
    'workspace',
    'project_id',
    'project_name',
    'revoked_shares',
    'source_name',
    'source_workspace_id',
    'target_name',
    'target_workspace_id',
    'updated_tokens',
    'added',
    'removed',
  };
}

