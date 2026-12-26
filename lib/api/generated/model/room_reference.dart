//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RoomReference {
  /// Returns a new [RoomReference] instance.
  RoomReference({
    required this.documentId,
    required this.end,
    required this.fixed,
    required this.revisionId,
    required this.revisionNumber,
    required this.start,
    required this.title,
  });

  String documentId;

  /// Minimum value: 1
  int end;

  /// 发送者是否显式指定了修订。
  bool fixed;

  String revisionId;

  int revisionNumber;

  /// Minimum value: 0
  int start;

  String title;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RoomReference &&
    other.documentId == documentId &&
    other.end == end &&
    other.fixed == fixed &&
    other.revisionId == revisionId &&
    other.revisionNumber == revisionNumber &&
    other.start == start &&
    other.title == title;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (documentId.hashCode) +
    (end.hashCode) +
    (fixed.hashCode) +
    (revisionId.hashCode) +
    (revisionNumber.hashCode) +
    (start.hashCode) +
    (title.hashCode);

  @override
  String toString() => 'RoomReference[documentId=$documentId, end=$end, fixed=$fixed, revisionId=$revisionId, revisionNumber=$revisionNumber, start=$start, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'document_id'] = this.documentId;
      json[r'end'] = this.end;
      json[r'fixed'] = this.fixed;
      json[r'revision_id'] = this.revisionId;
      json[r'revision_number'] = this.revisionNumber;
      json[r'start'] = this.start;
      json[r'title'] = this.title;
    return json;
  }

  /// Returns a new [RoomReference] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RoomReference? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'document_id'), 'Required key "RoomReference[document_id]" is missing from JSON.');
        assert(json[r'document_id'] != null, 'Required key "RoomReference[document_id]" has a null value in JSON.');
        assert(json.containsKey(r'end'), 'Required key "RoomReference[end]" is missing from JSON.');
        assert(json[r'end'] != null, 'Required key "RoomReference[end]" has a null value in JSON.');
        assert(json.containsKey(r'fixed'), 'Required key "RoomReference[fixed]" is missing from JSON.');
        assert(json[r'fixed'] != null, 'Required key "RoomReference[fixed]" has a null value in JSON.');
        assert(json.containsKey(r'revision_id'), 'Required key "RoomReference[revision_id]" is missing from JSON.');
        assert(json[r'revision_id'] != null, 'Required key "RoomReference[revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "RoomReference[revision_number]" is missing from JSON.');
        assert(json[r'revision_number'] != null, 'Required key "RoomReference[revision_number]" has a null value in JSON.');
        assert(json.containsKey(r'start'), 'Required key "RoomReference[start]" is missing from JSON.');
        assert(json[r'start'] != null, 'Required key "RoomReference[start]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "RoomReference[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "RoomReference[title]" has a null value in JSON.');
        return true;
      }());

      return RoomReference(
        documentId: mapValueOfType<String>(json, r'document_id')!,
        end: mapValueOfType<int>(json, r'end')!,
        fixed: mapValueOfType<bool>(json, r'fixed')!,
        revisionId: mapValueOfType<String>(json, r'revision_id')!,
        revisionNumber: mapValueOfType<int>(json, r'revision_number')!,
        start: mapValueOfType<int>(json, r'start')!,
        title: mapValueOfType<String>(json, r'title')!,
      );
    }
    return null;
  }

  static List<RoomReference> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoomReference>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoomReference.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RoomReference> mapFromJson(dynamic json) {
    final map = <String, RoomReference>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RoomReference.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RoomReference-objects as value to a dart map
  static Map<String, List<RoomReference>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RoomReference>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RoomReference.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'document_id',
    'end',
    'fixed',
    'revision_id',
    'revision_number',
    'start',
    'title',
  };
}

