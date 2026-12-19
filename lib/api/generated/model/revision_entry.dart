//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RevisionEntry {
  /// Returns a new [RevisionEntry] instance.
  RevisionEntry({
    required this.author,
    required this.avatar,
    required this.changeSummary,
    required this.createdAt,
    required this.createdBy,
    required this.documentId,
    required this.effectiveAt,
    required this.id,
    required this.productVersion,
    required this.restoredFromRevisionId,
    required this.revisionNumber,
    required this.title,
  });

  String author;

  String? avatar;

  String changeSummary;

  String createdAt;

  String createdBy;

  String documentId;

  String? effectiveAt;

  String id;

  String productVersion;

  String? restoredFromRevisionId;

  int revisionNumber;

  String title;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RevisionEntry &&
    other.author == author &&
    other.avatar == avatar &&
    other.changeSummary == changeSummary &&
    other.createdAt == createdAt &&
    other.createdBy == createdBy &&
    other.documentId == documentId &&
    other.effectiveAt == effectiveAt &&
    other.id == id &&
    other.productVersion == productVersion &&
    other.restoredFromRevisionId == restoredFromRevisionId &&
    other.revisionNumber == revisionNumber &&
    other.title == title;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (author.hashCode) +
    (avatar == null ? 0 : avatar!.hashCode) +
    (changeSummary.hashCode) +
    (createdAt.hashCode) +
    (createdBy.hashCode) +
    (documentId.hashCode) +
    (effectiveAt == null ? 0 : effectiveAt!.hashCode) +
    (id.hashCode) +
    (productVersion.hashCode) +
    (restoredFromRevisionId == null ? 0 : restoredFromRevisionId!.hashCode) +
    (revisionNumber.hashCode) +
    (title.hashCode);

  @override
  String toString() => 'RevisionEntry[author=$author, avatar=$avatar, changeSummary=$changeSummary, createdAt=$createdAt, createdBy=$createdBy, documentId=$documentId, effectiveAt=$effectiveAt, id=$id, productVersion=$productVersion, restoredFromRevisionId=$restoredFromRevisionId, revisionNumber=$revisionNumber, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'author'] = this.author;
    if (this.avatar != null) {
      json[r'avatar'] = this.avatar;
    } else {
      json[r'avatar'] = null;
    }
      json[r'change_summary'] = this.changeSummary;
      json[r'created_at'] = this.createdAt;
      json[r'created_by'] = this.createdBy;
      json[r'document_id'] = this.documentId;
    if (this.effectiveAt != null) {
      json[r'effective_at'] = this.effectiveAt;
    } else {
      json[r'effective_at'] = null;
    }
      json[r'id'] = this.id;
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

  /// Returns a new [RevisionEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RevisionEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'author'), 'Required key "RevisionEntry[author]" is missing from JSON.');
        assert(json[r'author'] != null, 'Required key "RevisionEntry[author]" has a null value in JSON.');
        assert(json.containsKey(r'avatar'), 'Required key "RevisionEntry[avatar]" is missing from JSON.');
        assert(json.containsKey(r'change_summary'), 'Required key "RevisionEntry[change_summary]" is missing from JSON.');
        assert(json[r'change_summary'] != null, 'Required key "RevisionEntry[change_summary]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "RevisionEntry[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "RevisionEntry[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'created_by'), 'Required key "RevisionEntry[created_by]" is missing from JSON.');
        assert(json[r'created_by'] != null, 'Required key "RevisionEntry[created_by]" has a null value in JSON.');
        assert(json.containsKey(r'document_id'), 'Required key "RevisionEntry[document_id]" is missing from JSON.');
        assert(json[r'document_id'] != null, 'Required key "RevisionEntry[document_id]" has a null value in JSON.');
        assert(json.containsKey(r'effective_at'), 'Required key "RevisionEntry[effective_at]" is missing from JSON.');
        assert(json.containsKey(r'id'), 'Required key "RevisionEntry[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "RevisionEntry[id]" has a null value in JSON.');
        assert(json.containsKey(r'product_version'), 'Required key "RevisionEntry[product_version]" is missing from JSON.');
        assert(json[r'product_version'] != null, 'Required key "RevisionEntry[product_version]" has a null value in JSON.');
        assert(json.containsKey(r'restored_from_revision_id'), 'Required key "RevisionEntry[restored_from_revision_id]" is missing from JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "RevisionEntry[revision_number]" is missing from JSON.');
        assert(json[r'revision_number'] != null, 'Required key "RevisionEntry[revision_number]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "RevisionEntry[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "RevisionEntry[title]" has a null value in JSON.');
        return true;
      }());

      return RevisionEntry(
        author: mapValueOfType<String>(json, r'author')!,
        avatar: mapValueOfType<String>(json, r'avatar'),
        changeSummary: mapValueOfType<String>(json, r'change_summary')!,
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        createdBy: mapValueOfType<String>(json, r'created_by')!,
        documentId: mapValueOfType<String>(json, r'document_id')!,
        effectiveAt: mapValueOfType<String>(json, r'effective_at'),
        id: mapValueOfType<String>(json, r'id')!,
        productVersion: mapValueOfType<String>(json, r'product_version')!,
        restoredFromRevisionId: mapValueOfType<String>(json, r'restored_from_revision_id'),
        revisionNumber: mapValueOfType<int>(json, r'revision_number')!,
        title: mapValueOfType<String>(json, r'title')!,
      );
    }
    return null;
  }

  static List<RevisionEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RevisionEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RevisionEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RevisionEntry> mapFromJson(dynamic json) {
    final map = <String, RevisionEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RevisionEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RevisionEntry-objects as value to a dart map
  static Map<String, List<RevisionEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RevisionEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RevisionEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'author',
    'avatar',
    'change_summary',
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

