//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AttachmentEntry {
  /// Returns a new [AttachmentEntry] instance.
  AttachmentEntry({
    required this.contentType,
    required this.createdAt,
    required this.createdBy,
    this.draftId,
    required this.id,
    required this.originalFilename,
    required this.projectId,
    required this.sha256,
    required this.size,
    this.url,
  });

  String contentType;

  String createdAt;

  String createdBy;

  String? draftId;

  String id;

  String originalFilename;

  String projectId;

  String sha256;

  int size;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? url;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AttachmentEntry &&
    other.contentType == contentType &&
    other.createdAt == createdAt &&
    other.createdBy == createdBy &&
    other.draftId == draftId &&
    other.id == id &&
    other.originalFilename == originalFilename &&
    other.projectId == projectId &&
    other.sha256 == sha256 &&
    other.size == size &&
    other.url == url;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (contentType.hashCode) +
    (createdAt.hashCode) +
    (createdBy.hashCode) +
    (draftId == null ? 0 : draftId!.hashCode) +
    (id.hashCode) +
    (originalFilename.hashCode) +
    (projectId.hashCode) +
    (sha256.hashCode) +
    (size.hashCode) +
    (url == null ? 0 : url!.hashCode);

  @override
  String toString() => 'AttachmentEntry[contentType=$contentType, createdAt=$createdAt, createdBy=$createdBy, draftId=$draftId, id=$id, originalFilename=$originalFilename, projectId=$projectId, sha256=$sha256, size=$size, url=$url]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'content_type'] = this.contentType;
      json[r'created_at'] = this.createdAt;
      json[r'created_by'] = this.createdBy;
    if (this.draftId != null) {
      json[r'draft_id'] = this.draftId;
    } else {
      json[r'draft_id'] = null;
    }
      json[r'id'] = this.id;
      json[r'original_filename'] = this.originalFilename;
      json[r'project_id'] = this.projectId;
      json[r'sha256'] = this.sha256;
      json[r'size'] = this.size;
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
    return json;
  }

  /// Returns a new [AttachmentEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AttachmentEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'content_type'), 'Required key "AttachmentEntry[content_type]" is missing from JSON.');
        assert(json[r'content_type'] != null, 'Required key "AttachmentEntry[content_type]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "AttachmentEntry[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "AttachmentEntry[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'created_by'), 'Required key "AttachmentEntry[created_by]" is missing from JSON.');
        assert(json[r'created_by'] != null, 'Required key "AttachmentEntry[created_by]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "AttachmentEntry[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "AttachmentEntry[id]" has a null value in JSON.');
        assert(json.containsKey(r'original_filename'), 'Required key "AttachmentEntry[original_filename]" is missing from JSON.');
        assert(json[r'original_filename'] != null, 'Required key "AttachmentEntry[original_filename]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "AttachmentEntry[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "AttachmentEntry[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'sha256'), 'Required key "AttachmentEntry[sha256]" is missing from JSON.');
        assert(json[r'sha256'] != null, 'Required key "AttachmentEntry[sha256]" has a null value in JSON.');
        assert(json.containsKey(r'size'), 'Required key "AttachmentEntry[size]" is missing from JSON.');
        assert(json[r'size'] != null, 'Required key "AttachmentEntry[size]" has a null value in JSON.');
        return true;
      }());

      return AttachmentEntry(
        contentType: mapValueOfType<String>(json, r'content_type')!,
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        createdBy: mapValueOfType<String>(json, r'created_by')!,
        draftId: mapValueOfType<String>(json, r'draft_id'),
        id: mapValueOfType<String>(json, r'id')!,
        originalFilename: mapValueOfType<String>(json, r'original_filename')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        sha256: mapValueOfType<String>(json, r'sha256')!,
        size: mapValueOfType<int>(json, r'size')!,
        url: mapValueOfType<String>(json, r'url'),
      );
    }
    return null;
  }

  static List<AttachmentEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AttachmentEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AttachmentEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AttachmentEntry> mapFromJson(dynamic json) {
    final map = <String, AttachmentEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AttachmentEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AttachmentEntry-objects as value to a dart map
  static Map<String, List<AttachmentEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AttachmentEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AttachmentEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'content_type',
    'created_at',
    'created_by',
    'id',
    'original_filename',
    'project_id',
    'sha256',
    'size',
  };
}

