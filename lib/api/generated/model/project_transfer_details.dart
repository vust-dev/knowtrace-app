//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ProjectTransferDetails {
  /// Returns a new [ProjectTransferDetails] instance.
  ProjectTransferDetails({
    required this.projectId,
    required this.projectName,
    required this.revokedShares,
    required this.sourceName,
    required this.sourceWorkspaceId,
    required this.targetName,
    required this.targetWorkspaceId,
    required this.updatedTokens,
  });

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

  @override
  bool operator ==(Object other) => identical(this, other) || other is ProjectTransferDetails &&
    other.projectId == projectId &&
    other.projectName == projectName &&
    other.revokedShares == revokedShares &&
    other.sourceName == sourceName &&
    other.sourceWorkspaceId == sourceWorkspaceId &&
    other.targetName == targetName &&
    other.targetWorkspaceId == targetWorkspaceId &&
    other.updatedTokens == updatedTokens;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (projectId.hashCode) +
    (projectName.hashCode) +
    (revokedShares.hashCode) +
    (sourceName.hashCode) +
    (sourceWorkspaceId.hashCode) +
    (targetName.hashCode) +
    (targetWorkspaceId.hashCode) +
    (updatedTokens.hashCode);

  @override
  String toString() => 'ProjectTransferDetails[projectId=$projectId, projectName=$projectName, revokedShares=$revokedShares, sourceName=$sourceName, sourceWorkspaceId=$sourceWorkspaceId, targetName=$targetName, targetWorkspaceId=$targetWorkspaceId, updatedTokens=$updatedTokens]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'project_id'] = this.projectId;
      json[r'project_name'] = this.projectName;
      json[r'revoked_shares'] = this.revokedShares;
      json[r'source_name'] = this.sourceName;
      json[r'source_workspace_id'] = this.sourceWorkspaceId;
      json[r'target_name'] = this.targetName;
      json[r'target_workspace_id'] = this.targetWorkspaceId;
      json[r'updated_tokens'] = this.updatedTokens;
    return json;
  }

  /// Returns a new [ProjectTransferDetails] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ProjectTransferDetails? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'project_id'), 'Required key "ProjectTransferDetails[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "ProjectTransferDetails[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'project_name'), 'Required key "ProjectTransferDetails[project_name]" is missing from JSON.');
        assert(json[r'project_name'] != null, 'Required key "ProjectTransferDetails[project_name]" has a null value in JSON.');
        assert(json.containsKey(r'revoked_shares'), 'Required key "ProjectTransferDetails[revoked_shares]" is missing from JSON.');
        assert(json[r'revoked_shares'] != null, 'Required key "ProjectTransferDetails[revoked_shares]" has a null value in JSON.');
        assert(json.containsKey(r'source_name'), 'Required key "ProjectTransferDetails[source_name]" is missing from JSON.');
        assert(json[r'source_name'] != null, 'Required key "ProjectTransferDetails[source_name]" has a null value in JSON.');
        assert(json.containsKey(r'source_workspace_id'), 'Required key "ProjectTransferDetails[source_workspace_id]" is missing from JSON.');
        assert(json[r'source_workspace_id'] != null, 'Required key "ProjectTransferDetails[source_workspace_id]" has a null value in JSON.');
        assert(json.containsKey(r'target_name'), 'Required key "ProjectTransferDetails[target_name]" is missing from JSON.');
        assert(json[r'target_name'] != null, 'Required key "ProjectTransferDetails[target_name]" has a null value in JSON.');
        assert(json.containsKey(r'target_workspace_id'), 'Required key "ProjectTransferDetails[target_workspace_id]" is missing from JSON.');
        assert(json[r'target_workspace_id'] != null, 'Required key "ProjectTransferDetails[target_workspace_id]" has a null value in JSON.');
        assert(json.containsKey(r'updated_tokens'), 'Required key "ProjectTransferDetails[updated_tokens]" is missing from JSON.');
        assert(json[r'updated_tokens'] != null, 'Required key "ProjectTransferDetails[updated_tokens]" has a null value in JSON.');
        return true;
      }());

      return ProjectTransferDetails(
        projectId: mapValueOfType<String>(json, r'project_id')!,
        projectName: mapValueOfType<String>(json, r'project_name')!,
        revokedShares: mapValueOfType<int>(json, r'revoked_shares')!,
        sourceName: mapValueOfType<String>(json, r'source_name')!,
        sourceWorkspaceId: mapValueOfType<String>(json, r'source_workspace_id')!,
        targetName: mapValueOfType<String>(json, r'target_name')!,
        targetWorkspaceId: mapValueOfType<String>(json, r'target_workspace_id')!,
        updatedTokens: mapValueOfType<int>(json, r'updated_tokens')!,
      );
    }
    return null;
  }

  static List<ProjectTransferDetails> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ProjectTransferDetails>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ProjectTransferDetails.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ProjectTransferDetails> mapFromJson(dynamic json) {
    final map = <String, ProjectTransferDetails>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ProjectTransferDetails.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ProjectTransferDetails-objects as value to a dart map
  static Map<String, List<ProjectTransferDetails>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ProjectTransferDetails>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ProjectTransferDetails.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'project_id',
    'project_name',
    'revoked_shares',
    'source_name',
    'source_workspace_id',
    'target_name',
    'target_workspace_id',
    'updated_tokens',
  };
}

