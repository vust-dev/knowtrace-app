//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ProjectPurgePreview {
  /// Returns a new [ProjectPurgePreview] instance.
  ProjectPurgePreview({
    required this.attachmentBytes,
    required this.attachments,
    required this.deletedAt,
    required this.documents,
    required this.folders,
    required this.history,
    required this.memos,
    required this.name,
  });

  int attachmentBytes;

  int attachments;

  String deletedAt;

  int documents;

  int folders;

  int history;

  int memos;

  String name;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ProjectPurgePreview &&
    other.attachmentBytes == attachmentBytes &&
    other.attachments == attachments &&
    other.deletedAt == deletedAt &&
    other.documents == documents &&
    other.folders == folders &&
    other.history == history &&
    other.memos == memos &&
    other.name == name;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (attachmentBytes.hashCode) +
    (attachments.hashCode) +
    (deletedAt.hashCode) +
    (documents.hashCode) +
    (folders.hashCode) +
    (history.hashCode) +
    (memos.hashCode) +
    (name.hashCode);

  @override
  String toString() => 'ProjectPurgePreview[attachmentBytes=$attachmentBytes, attachments=$attachments, deletedAt=$deletedAt, documents=$documents, folders=$folders, history=$history, memos=$memos, name=$name]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'attachment_bytes'] = this.attachmentBytes;
      json[r'attachments'] = this.attachments;
      json[r'deleted_at'] = this.deletedAt;
      json[r'documents'] = this.documents;
      json[r'folders'] = this.folders;
      json[r'history'] = this.history;
      json[r'memos'] = this.memos;
      json[r'name'] = this.name;
    return json;
  }

  /// Returns a new [ProjectPurgePreview] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ProjectPurgePreview? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'attachment_bytes'), 'Required key "ProjectPurgePreview[attachment_bytes]" is missing from JSON.');
        assert(json[r'attachment_bytes'] != null, 'Required key "ProjectPurgePreview[attachment_bytes]" has a null value in JSON.');
        assert(json.containsKey(r'attachments'), 'Required key "ProjectPurgePreview[attachments]" is missing from JSON.');
        assert(json[r'attachments'] != null, 'Required key "ProjectPurgePreview[attachments]" has a null value in JSON.');
        assert(json.containsKey(r'deleted_at'), 'Required key "ProjectPurgePreview[deleted_at]" is missing from JSON.');
        assert(json[r'deleted_at'] != null, 'Required key "ProjectPurgePreview[deleted_at]" has a null value in JSON.');
        assert(json.containsKey(r'documents'), 'Required key "ProjectPurgePreview[documents]" is missing from JSON.');
        assert(json[r'documents'] != null, 'Required key "ProjectPurgePreview[documents]" has a null value in JSON.');
        assert(json.containsKey(r'folders'), 'Required key "ProjectPurgePreview[folders]" is missing from JSON.');
        assert(json[r'folders'] != null, 'Required key "ProjectPurgePreview[folders]" has a null value in JSON.');
        assert(json.containsKey(r'history'), 'Required key "ProjectPurgePreview[history]" is missing from JSON.');
        assert(json[r'history'] != null, 'Required key "ProjectPurgePreview[history]" has a null value in JSON.');
        assert(json.containsKey(r'memos'), 'Required key "ProjectPurgePreview[memos]" is missing from JSON.');
        assert(json[r'memos'] != null, 'Required key "ProjectPurgePreview[memos]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "ProjectPurgePreview[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "ProjectPurgePreview[name]" has a null value in JSON.');
        return true;
      }());

      return ProjectPurgePreview(
        attachmentBytes: mapValueOfType<int>(json, r'attachment_bytes')!,
        attachments: mapValueOfType<int>(json, r'attachments')!,
        deletedAt: mapValueOfType<String>(json, r'deleted_at')!,
        documents: mapValueOfType<int>(json, r'documents')!,
        folders: mapValueOfType<int>(json, r'folders')!,
        history: mapValueOfType<int>(json, r'history')!,
        memos: mapValueOfType<int>(json, r'memos')!,
        name: mapValueOfType<String>(json, r'name')!,
      );
    }
    return null;
  }

  static List<ProjectPurgePreview> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ProjectPurgePreview>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ProjectPurgePreview.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ProjectPurgePreview> mapFromJson(dynamic json) {
    final map = <String, ProjectPurgePreview>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ProjectPurgePreview.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ProjectPurgePreview-objects as value to a dart map
  static Map<String, List<ProjectPurgePreview>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ProjectPurgePreview>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ProjectPurgePreview.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'attachment_bytes',
    'attachments',
    'deleted_at',
    'documents',
    'folders',
    'history',
    'memos',
    'name',
  };
}

