//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class MemoEntry {
  /// Returns a new [MemoEntry] instance.
  MemoEntry({
    required this.content,
    required this.convertedBy,
    required this.createdAt,
    required this.createdBy,
    required this.documentId,
    required this.id,
    required this.projectId,
    required this.resolvedAt,
    required this.status,
    required this.title,
    required this.updatedAt,
  });

  String content;

  String? convertedBy;

  String createdAt;

  String createdBy;

  String? documentId;

  String id;

  String projectId;

  String? resolvedAt;

  String status;

  String title;

  String updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is MemoEntry &&
    other.content == content &&
    other.convertedBy == convertedBy &&
    other.createdAt == createdAt &&
    other.createdBy == createdBy &&
    other.documentId == documentId &&
    other.id == id &&
    other.projectId == projectId &&
    other.resolvedAt == resolvedAt &&
    other.status == status &&
    other.title == title &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (content.hashCode) +
    (convertedBy == null ? 0 : convertedBy!.hashCode) +
    (createdAt.hashCode) +
    (createdBy.hashCode) +
    (documentId == null ? 0 : documentId!.hashCode) +
    (id.hashCode) +
    (projectId.hashCode) +
    (resolvedAt == null ? 0 : resolvedAt!.hashCode) +
    (status.hashCode) +
    (title.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'MemoEntry[content=$content, convertedBy=$convertedBy, createdAt=$createdAt, createdBy=$createdBy, documentId=$documentId, id=$id, projectId=$projectId, resolvedAt=$resolvedAt, status=$status, title=$title, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'content'] = this.content;
    if (this.convertedBy != null) {
      json[r'converted_by'] = this.convertedBy;
    } else {
      json[r'converted_by'] = null;
    }
      json[r'created_at'] = this.createdAt;
      json[r'created_by'] = this.createdBy;
    if (this.documentId != null) {
      json[r'document_id'] = this.documentId;
    } else {
      json[r'document_id'] = null;
    }
      json[r'id'] = this.id;
      json[r'project_id'] = this.projectId;
    if (this.resolvedAt != null) {
      json[r'resolved_at'] = this.resolvedAt;
    } else {
      json[r'resolved_at'] = null;
    }
      json[r'status'] = this.status;
      json[r'title'] = this.title;
      json[r'updated_at'] = this.updatedAt;
    return json;
  }

  /// Returns a new [MemoEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MemoEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'content'), 'Required key "MemoEntry[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "MemoEntry[content]" has a null value in JSON.');
        assert(json.containsKey(r'converted_by'), 'Required key "MemoEntry[converted_by]" is missing from JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "MemoEntry[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "MemoEntry[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'created_by'), 'Required key "MemoEntry[created_by]" is missing from JSON.');
        assert(json[r'created_by'] != null, 'Required key "MemoEntry[created_by]" has a null value in JSON.');
        assert(json.containsKey(r'document_id'), 'Required key "MemoEntry[document_id]" is missing from JSON.');
        assert(json.containsKey(r'id'), 'Required key "MemoEntry[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "MemoEntry[id]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "MemoEntry[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "MemoEntry[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'resolved_at'), 'Required key "MemoEntry[resolved_at]" is missing from JSON.');
        assert(json.containsKey(r'status'), 'Required key "MemoEntry[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "MemoEntry[status]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "MemoEntry[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "MemoEntry[title]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "MemoEntry[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "MemoEntry[updated_at]" has a null value in JSON.');
        return true;
      }());

      return MemoEntry(
        content: mapValueOfType<String>(json, r'content')!,
        convertedBy: mapValueOfType<String>(json, r'converted_by'),
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        createdBy: mapValueOfType<String>(json, r'created_by')!,
        documentId: mapValueOfType<String>(json, r'document_id'),
        id: mapValueOfType<String>(json, r'id')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        resolvedAt: mapValueOfType<String>(json, r'resolved_at'),
        status: mapValueOfType<String>(json, r'status')!,
        title: mapValueOfType<String>(json, r'title')!,
        updatedAt: mapValueOfType<String>(json, r'updated_at')!,
      );
    }
    return null;
  }

  static List<MemoEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <MemoEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MemoEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MemoEntry> mapFromJson(dynamic json) {
    final map = <String, MemoEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MemoEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MemoEntry-objects as value to a dart map
  static Map<String, List<MemoEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<MemoEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MemoEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'content',
    'converted_by',
    'created_at',
    'created_by',
    'document_id',
    'id',
    'project_id',
    'resolved_at',
    'status',
    'title',
    'updated_at',
  };
}

