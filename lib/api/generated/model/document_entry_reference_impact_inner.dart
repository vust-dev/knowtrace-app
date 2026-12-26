//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DocumentEntryReferenceImpactInner {
  /// Returns a new [DocumentEntryReferenceImpactInner] instance.
  DocumentEntryReferenceImpactInner({
    this.fixedNumbers = const {},
    this.fixedRevisions = const [],
    this.id,
    this.latest,
    this.project,
    this.projectId,
    this.revisionNumber,
    this.title,
  });

  Map<String, int> fixedNumbers;

  List<String> fixedRevisions;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? latest;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? project;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? projectId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? revisionNumber;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DocumentEntryReferenceImpactInner &&
    _deepEquality.equals(other.fixedNumbers, fixedNumbers) &&
    _deepEquality.equals(other.fixedRevisions, fixedRevisions) &&
    other.id == id &&
    other.latest == latest &&
    other.project == project &&
    other.projectId == projectId &&
    other.revisionNumber == revisionNumber &&
    other.title == title;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (fixedNumbers.hashCode) +
    (fixedRevisions.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (latest == null ? 0 : latest!.hashCode) +
    (project == null ? 0 : project!.hashCode) +
    (projectId == null ? 0 : projectId!.hashCode) +
    (revisionNumber == null ? 0 : revisionNumber!.hashCode) +
    (title == null ? 0 : title!.hashCode);

  @override
  String toString() => 'DocumentEntryReferenceImpactInner[fixedNumbers=$fixedNumbers, fixedRevisions=$fixedRevisions, id=$id, latest=$latest, project=$project, projectId=$projectId, revisionNumber=$revisionNumber, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'fixed_numbers'] = this.fixedNumbers;
      json[r'fixed_revisions'] = this.fixedRevisions;
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.latest != null) {
      json[r'latest'] = this.latest;
    } else {
      json[r'latest'] = null;
    }
    if (this.project != null) {
      json[r'project'] = this.project;
    } else {
      json[r'project'] = null;
    }
    if (this.projectId != null) {
      json[r'project_id'] = this.projectId;
    } else {
      json[r'project_id'] = null;
    }
    if (this.revisionNumber != null) {
      json[r'revision_number'] = this.revisionNumber;
    } else {
      json[r'revision_number'] = null;
    }
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    return json;
  }

  /// Returns a new [DocumentEntryReferenceImpactInner] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DocumentEntryReferenceImpactInner? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return DocumentEntryReferenceImpactInner(
        fixedNumbers: mapCastOfType<String, int>(json, r'fixed_numbers') ?? const {},
        fixedRevisions: json[r'fixed_revisions'] is Iterable
            ? (json[r'fixed_revisions'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        id: mapValueOfType<String>(json, r'id'),
        latest: mapValueOfType<bool>(json, r'latest'),
        project: mapValueOfType<String>(json, r'project'),
        projectId: mapValueOfType<String>(json, r'project_id'),
        revisionNumber: mapValueOfType<int>(json, r'revision_number'),
        title: mapValueOfType<String>(json, r'title'),
      );
    }
    return null;
  }

  static List<DocumentEntryReferenceImpactInner> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DocumentEntryReferenceImpactInner>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DocumentEntryReferenceImpactInner.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DocumentEntryReferenceImpactInner> mapFromJson(dynamic json) {
    final map = <String, DocumentEntryReferenceImpactInner>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DocumentEntryReferenceImpactInner.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DocumentEntryReferenceImpactInner-objects as value to a dart map
  static Map<String, List<DocumentEntryReferenceImpactInner>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<DocumentEntryReferenceImpactInner>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DocumentEntryReferenceImpactInner.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

