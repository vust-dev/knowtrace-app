//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SearchHit {
  /// Returns a new [SearchHit] instance.
  SearchHit({
    required this.documentId,
    required this.excerpt,
    this.folderPath,
    required this.id,
    required this.kind,
    this.productVersion,
    required this.project,
    required this.projectId,
    required this.revisionNumber,
    this.sources = const [],
    this.status,
    required this.title,
    required this.workspaceId,
  });

  String? documentId;

  String excerpt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? folderPath;

  String id;

  String kind;

  String? productVersion;

  String project;

  String projectId;

  int? revisionNumber;

  List<KnowledgeSource> sources;

  /// 文章或历史修订所属文章的当前状态，备忘为 inbox，附件为 null。
  String? status;

  String title;

  String workspaceId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SearchHit &&
    other.documentId == documentId &&
    other.excerpt == excerpt &&
    other.folderPath == folderPath &&
    other.id == id &&
    other.kind == kind &&
    other.productVersion == productVersion &&
    other.project == project &&
    other.projectId == projectId &&
    other.revisionNumber == revisionNumber &&
    _deepEquality.equals(other.sources, sources) &&
    other.status == status &&
    other.title == title &&
    other.workspaceId == workspaceId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (documentId == null ? 0 : documentId!.hashCode) +
    (excerpt.hashCode) +
    (folderPath == null ? 0 : folderPath!.hashCode) +
    (id.hashCode) +
    (kind.hashCode) +
    (productVersion == null ? 0 : productVersion!.hashCode) +
    (project.hashCode) +
    (projectId.hashCode) +
    (revisionNumber == null ? 0 : revisionNumber!.hashCode) +
    (sources.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (title.hashCode) +
    (workspaceId.hashCode);

  @override
  String toString() => 'SearchHit[documentId=$documentId, excerpt=$excerpt, folderPath=$folderPath, id=$id, kind=$kind, productVersion=$productVersion, project=$project, projectId=$projectId, revisionNumber=$revisionNumber, sources=$sources, status=$status, title=$title, workspaceId=$workspaceId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.documentId != null) {
      json[r'document_id'] = this.documentId;
    } else {
      json[r'document_id'] = null;
    }
      json[r'excerpt'] = this.excerpt;
    if (this.folderPath != null) {
      json[r'folder_path'] = this.folderPath;
    } else {
      json[r'folder_path'] = null;
    }
      json[r'id'] = this.id;
      json[r'kind'] = this.kind;
    if (this.productVersion != null) {
      json[r'product_version'] = this.productVersion;
    } else {
      json[r'product_version'] = null;
    }
      json[r'project'] = this.project;
      json[r'project_id'] = this.projectId;
    if (this.revisionNumber != null) {
      json[r'revision_number'] = this.revisionNumber;
    } else {
      json[r'revision_number'] = null;
    }
      json[r'sources'] = this.sources;
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
      json[r'title'] = this.title;
      json[r'workspace_id'] = this.workspaceId;
    return json;
  }

  /// Returns a new [SearchHit] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchHit? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'document_id'), 'Required key "SearchHit[document_id]" is missing from JSON.');
        assert(json.containsKey(r'excerpt'), 'Required key "SearchHit[excerpt]" is missing from JSON.');
        assert(json[r'excerpt'] != null, 'Required key "SearchHit[excerpt]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "SearchHit[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "SearchHit[id]" has a null value in JSON.');
        assert(json.containsKey(r'kind'), 'Required key "SearchHit[kind]" is missing from JSON.');
        assert(json[r'kind'] != null, 'Required key "SearchHit[kind]" has a null value in JSON.');
        assert(json.containsKey(r'project'), 'Required key "SearchHit[project]" is missing from JSON.');
        assert(json[r'project'] != null, 'Required key "SearchHit[project]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "SearchHit[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "SearchHit[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "SearchHit[revision_number]" is missing from JSON.');
        assert(json.containsKey(r'title'), 'Required key "SearchHit[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "SearchHit[title]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_id'), 'Required key "SearchHit[workspace_id]" is missing from JSON.');
        assert(json[r'workspace_id'] != null, 'Required key "SearchHit[workspace_id]" has a null value in JSON.');
        return true;
      }());

      return SearchHit(
        documentId: mapValueOfType<String>(json, r'document_id'),
        excerpt: mapValueOfType<String>(json, r'excerpt')!,
        folderPath: mapValueOfType<String>(json, r'folder_path'),
        id: mapValueOfType<String>(json, r'id')!,
        kind: mapValueOfType<String>(json, r'kind')!,
        productVersion: mapValueOfType<String>(json, r'product_version'),
        project: mapValueOfType<String>(json, r'project')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        revisionNumber: mapValueOfType<int>(json, r'revision_number'),
        sources: KnowledgeSource.listFromJson(json[r'sources']),
        status: mapValueOfType<String>(json, r'status'),
        title: mapValueOfType<String>(json, r'title')!,
        workspaceId: mapValueOfType<String>(json, r'workspace_id')!,
      );
    }
    return null;
  }

  static List<SearchHit> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SearchHit>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchHit.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchHit> mapFromJson(dynamic json) {
    final map = <String, SearchHit>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchHit.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchHit-objects as value to a dart map
  static Map<String, List<SearchHit>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SearchHit>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchHit.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'document_id',
    'excerpt',
    'id',
    'kind',
    'project',
    'project_id',
    'revision_number',
    'title',
    'workspace_id',
  };
}

