//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DraftEntry {
  /// Returns a new [DraftEntry] instance.
  DraftEntry({
    required this.baseRevisionId,
    required this.baseRevisionNumber,
    required this.currentRevisionId,
    required this.documentId,
    required this.id,
    required this.needsReview,
    required this.projectId,
    required this.projectName,
    required this.revisionNumber,
    required this.title,
    required this.updatedAt,
    required this.version,
    required this.workspaceId,
    required this.workspaceName,
  });

  String? baseRevisionId;

  int? baseRevisionNumber;

  String currentRevisionId;

  String documentId;

  String id;

  bool needsReview;

  String projectId;

  String projectName;

  /// Minimum value: 1
  int revisionNumber;

  String title;

  String updatedAt;

  /// Minimum value: 1
  int version;

  String workspaceId;

  String workspaceName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DraftEntry &&
    other.baseRevisionId == baseRevisionId &&
    other.baseRevisionNumber == baseRevisionNumber &&
    other.currentRevisionId == currentRevisionId &&
    other.documentId == documentId &&
    other.id == id &&
    other.needsReview == needsReview &&
    other.projectId == projectId &&
    other.projectName == projectName &&
    other.revisionNumber == revisionNumber &&
    other.title == title &&
    other.updatedAt == updatedAt &&
    other.version == version &&
    other.workspaceId == workspaceId &&
    other.workspaceName == workspaceName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (baseRevisionId == null ? 0 : baseRevisionId!.hashCode) +
    (baseRevisionNumber == null ? 0 : baseRevisionNumber!.hashCode) +
    (currentRevisionId.hashCode) +
    (documentId.hashCode) +
    (id.hashCode) +
    (needsReview.hashCode) +
    (projectId.hashCode) +
    (projectName.hashCode) +
    (revisionNumber.hashCode) +
    (title.hashCode) +
    (updatedAt.hashCode) +
    (version.hashCode) +
    (workspaceId.hashCode) +
    (workspaceName.hashCode);

  @override
  String toString() => 'DraftEntry[baseRevisionId=$baseRevisionId, baseRevisionNumber=$baseRevisionNumber, currentRevisionId=$currentRevisionId, documentId=$documentId, id=$id, needsReview=$needsReview, projectId=$projectId, projectName=$projectName, revisionNumber=$revisionNumber, title=$title, updatedAt=$updatedAt, version=$version, workspaceId=$workspaceId, workspaceName=$workspaceName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.baseRevisionId != null) {
      json[r'base_revision_id'] = this.baseRevisionId;
    } else {
      json[r'base_revision_id'] = null;
    }
    if (this.baseRevisionNumber != null) {
      json[r'base_revision_number'] = this.baseRevisionNumber;
    } else {
      json[r'base_revision_number'] = null;
    }
      json[r'current_revision_id'] = this.currentRevisionId;
      json[r'document_id'] = this.documentId;
      json[r'id'] = this.id;
      json[r'needs_review'] = this.needsReview;
      json[r'project_id'] = this.projectId;
      json[r'project_name'] = this.projectName;
      json[r'revision_number'] = this.revisionNumber;
      json[r'title'] = this.title;
      json[r'updated_at'] = this.updatedAt;
      json[r'version'] = this.version;
      json[r'workspace_id'] = this.workspaceId;
      json[r'workspace_name'] = this.workspaceName;
    return json;
  }

  /// Returns a new [DraftEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DraftEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'base_revision_id'), 'Required key "DraftEntry[base_revision_id]" is missing from JSON.');
        assert(json.containsKey(r'base_revision_number'), 'Required key "DraftEntry[base_revision_number]" is missing from JSON.');
        assert(json.containsKey(r'current_revision_id'), 'Required key "DraftEntry[current_revision_id]" is missing from JSON.');
        assert(json[r'current_revision_id'] != null, 'Required key "DraftEntry[current_revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'document_id'), 'Required key "DraftEntry[document_id]" is missing from JSON.');
        assert(json[r'document_id'] != null, 'Required key "DraftEntry[document_id]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "DraftEntry[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "DraftEntry[id]" has a null value in JSON.');
        assert(json.containsKey(r'needs_review'), 'Required key "DraftEntry[needs_review]" is missing from JSON.');
        assert(json[r'needs_review'] != null, 'Required key "DraftEntry[needs_review]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "DraftEntry[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "DraftEntry[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'project_name'), 'Required key "DraftEntry[project_name]" is missing from JSON.');
        assert(json[r'project_name'] != null, 'Required key "DraftEntry[project_name]" has a null value in JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "DraftEntry[revision_number]" is missing from JSON.');
        assert(json[r'revision_number'] != null, 'Required key "DraftEntry[revision_number]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "DraftEntry[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "DraftEntry[title]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "DraftEntry[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "DraftEntry[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'version'), 'Required key "DraftEntry[version]" is missing from JSON.');
        assert(json[r'version'] != null, 'Required key "DraftEntry[version]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_id'), 'Required key "DraftEntry[workspace_id]" is missing from JSON.');
        assert(json[r'workspace_id'] != null, 'Required key "DraftEntry[workspace_id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_name'), 'Required key "DraftEntry[workspace_name]" is missing from JSON.');
        assert(json[r'workspace_name'] != null, 'Required key "DraftEntry[workspace_name]" has a null value in JSON.');
        return true;
      }());

      return DraftEntry(
        baseRevisionId: mapValueOfType<String>(json, r'base_revision_id'),
        baseRevisionNumber: mapValueOfType<int>(json, r'base_revision_number'),
        currentRevisionId: mapValueOfType<String>(json, r'current_revision_id')!,
        documentId: mapValueOfType<String>(json, r'document_id')!,
        id: mapValueOfType<String>(json, r'id')!,
        needsReview: mapValueOfType<bool>(json, r'needs_review')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        projectName: mapValueOfType<String>(json, r'project_name')!,
        revisionNumber: mapValueOfType<int>(json, r'revision_number')!,
        title: mapValueOfType<String>(json, r'title')!,
        updatedAt: mapValueOfType<String>(json, r'updated_at')!,
        version: mapValueOfType<int>(json, r'version')!,
        workspaceId: mapValueOfType<String>(json, r'workspace_id')!,
        workspaceName: mapValueOfType<String>(json, r'workspace_name')!,
      );
    }
    return null;
  }

  static List<DraftEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DraftEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DraftEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DraftEntry> mapFromJson(dynamic json) {
    final map = <String, DraftEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DraftEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DraftEntry-objects as value to a dart map
  static Map<String, List<DraftEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<DraftEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DraftEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'base_revision_id',
    'base_revision_number',
    'current_revision_id',
    'document_id',
    'id',
    'needs_review',
    'project_id',
    'project_name',
    'revision_number',
    'title',
    'updated_at',
    'version',
    'workspace_id',
    'workspace_name',
  };
}

