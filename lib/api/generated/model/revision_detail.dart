//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RevisionDetail {
  /// Returns a new [RevisionDetail] instance.
  RevisionDetail({
    required this.changeSummary,
    required this.content,
    required this.createdAt,
    required this.createdBy,
    required this.documentId,
    required this.effectiveAt,
    required this.id,
    this.imageSizes = const {},
    required this.productVersion,
    required this.restoredFromRevisionId,
    required this.revisionNumber,
    required this.title,
  });

  String changeSummary;

  String content;

  String createdAt;

  String createdBy;

  String documentId;

  String? effectiveAt;

  String id;

  /// 正文附件 ID 到原图 [宽, 高] 的映射，单位为像素。未提供尺寸时按实际图片展示。
  Map<String, List<int>> imageSizes;

  String productVersion;

  String? restoredFromRevisionId;

  int revisionNumber;

  String title;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RevisionDetail &&
    other.changeSummary == changeSummary &&
    other.content == content &&
    other.createdAt == createdAt &&
    other.createdBy == createdBy &&
    other.documentId == documentId &&
    other.effectiveAt == effectiveAt &&
    other.id == id &&
    _deepEquality.equals(other.imageSizes, imageSizes) &&
    other.productVersion == productVersion &&
    other.restoredFromRevisionId == restoredFromRevisionId &&
    other.revisionNumber == revisionNumber &&
    other.title == title;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (changeSummary.hashCode) +
    (content.hashCode) +
    (createdAt.hashCode) +
    (createdBy.hashCode) +
    (documentId.hashCode) +
    (effectiveAt == null ? 0 : effectiveAt!.hashCode) +
    (id.hashCode) +
    (imageSizes.hashCode) +
    (productVersion.hashCode) +
    (restoredFromRevisionId == null ? 0 : restoredFromRevisionId!.hashCode) +
    (revisionNumber.hashCode) +
    (title.hashCode);

  @override
  String toString() => 'RevisionDetail[changeSummary=$changeSummary, content=$content, createdAt=$createdAt, createdBy=$createdBy, documentId=$documentId, effectiveAt=$effectiveAt, id=$id, imageSizes=$imageSizes, productVersion=$productVersion, restoredFromRevisionId=$restoredFromRevisionId, revisionNumber=$revisionNumber, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'change_summary'] = this.changeSummary;
      json[r'content'] = this.content;
      json[r'created_at'] = this.createdAt;
      json[r'created_by'] = this.createdBy;
      json[r'document_id'] = this.documentId;
    if (this.effectiveAt != null) {
      json[r'effective_at'] = this.effectiveAt;
    } else {
      json[r'effective_at'] = null;
    }
      json[r'id'] = this.id;
      json[r'image_sizes'] = this.imageSizes;
      json[r'product_version'] = this.productVersion;
    if (this.restoredFromRevisionId != null) {
      json[r'restored_from_revision_id'] = this.restoredFromRevisionId;
    } else {
      json[r'restored_from_revision_id'] = null;
    }
      json[r'revision_number'] = this.revisionNumber;
      json[r'title'] = this.title;
    return json;
  }

  /// Returns a new [RevisionDetail] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RevisionDetail? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'change_summary'), 'Required key "RevisionDetail[change_summary]" is missing from JSON.');
        assert(json[r'change_summary'] != null, 'Required key "RevisionDetail[change_summary]" has a null value in JSON.');
        assert(json.containsKey(r'content'), 'Required key "RevisionDetail[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "RevisionDetail[content]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "RevisionDetail[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "RevisionDetail[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'created_by'), 'Required key "RevisionDetail[created_by]" is missing from JSON.');
        assert(json[r'created_by'] != null, 'Required key "RevisionDetail[created_by]" has a null value in JSON.');
        assert(json.containsKey(r'document_id'), 'Required key "RevisionDetail[document_id]" is missing from JSON.');
        assert(json[r'document_id'] != null, 'Required key "RevisionDetail[document_id]" has a null value in JSON.');
        assert(json.containsKey(r'effective_at'), 'Required key "RevisionDetail[effective_at]" is missing from JSON.');
        assert(json.containsKey(r'id'), 'Required key "RevisionDetail[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "RevisionDetail[id]" has a null value in JSON.');
        assert(json.containsKey(r'product_version'), 'Required key "RevisionDetail[product_version]" is missing from JSON.');
        assert(json[r'product_version'] != null, 'Required key "RevisionDetail[product_version]" has a null value in JSON.');
        assert(json.containsKey(r'restored_from_revision_id'), 'Required key "RevisionDetail[restored_from_revision_id]" is missing from JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "RevisionDetail[revision_number]" is missing from JSON.');
        assert(json[r'revision_number'] != null, 'Required key "RevisionDetail[revision_number]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "RevisionDetail[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "RevisionDetail[title]" has a null value in JSON.');
        return true;
      }());

      return RevisionDetail(
        changeSummary: mapValueOfType<String>(json, r'change_summary')!,
        content: mapValueOfType<String>(json, r'content')!,
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        createdBy: mapValueOfType<String>(json, r'created_by')!,
        documentId: mapValueOfType<String>(json, r'document_id')!,
        effectiveAt: mapValueOfType<String>(json, r'effective_at'),
        id: mapValueOfType<String>(json, r'id')!,
        imageSizes: json[r'image_sizes'] == null
          ? const {}
            : (json[r'image_sizes'] as Map<String, dynamic>).map((k, v) => MapEntry(k, v == null ? const <int>[] : (v as List).cast<int>())),
        productVersion: mapValueOfType<String>(json, r'product_version')!,
        restoredFromRevisionId: mapValueOfType<String>(json, r'restored_from_revision_id'),
        revisionNumber: mapValueOfType<int>(json, r'revision_number')!,
        title: mapValueOfType<String>(json, r'title')!,
      );
    }
    return null;
  }

  static List<RevisionDetail> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RevisionDetail>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RevisionDetail.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RevisionDetail> mapFromJson(dynamic json) {
    final map = <String, RevisionDetail>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RevisionDetail.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RevisionDetail-objects as value to a dart map
  static Map<String, List<RevisionDetail>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RevisionDetail>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RevisionDetail.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'change_summary',
    'content',
    'created_at',
    'created_by',
    'document_id',
    'effective_at',
    'id',
    'product_version',
    'restored_from_revision_id',
    'revision_number',
    'title',
  };
}

