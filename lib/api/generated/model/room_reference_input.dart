//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RoomReferenceInput {
  /// Returns a new [RoomReferenceInput] instance.
  RoomReferenceInput({
    required this.documentId,
    required this.end,
    this.revisionId,
    required this.start,
  });

  String documentId;

  /// Minimum value: 1
  int end;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? revisionId;

  /// Minimum value: 0
  int start;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RoomReferenceInput &&
    other.documentId == documentId &&
    other.end == end &&
    other.revisionId == revisionId &&
    other.start == start;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (documentId.hashCode) +
    (end.hashCode) +
    (revisionId == null ? 0 : revisionId!.hashCode) +
    (start.hashCode);

  @override
  String toString() => 'RoomReferenceInput[documentId=$documentId, end=$end, revisionId=$revisionId, start=$start]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'document_id'] = this.documentId;
      json[r'end'] = this.end;
    if (this.revisionId != null) {
      json[r'revision_id'] = this.revisionId;
    } else {
      json[r'revision_id'] = null;
    }
      json[r'start'] = this.start;
    return json;
  }

  /// Returns a new [RoomReferenceInput] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RoomReferenceInput? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'document_id'), 'Required key "RoomReferenceInput[document_id]" is missing from JSON.');
        assert(json[r'document_id'] != null, 'Required key "RoomReferenceInput[document_id]" has a null value in JSON.');
        assert(json.containsKey(r'end'), 'Required key "RoomReferenceInput[end]" is missing from JSON.');
        assert(json[r'end'] != null, 'Required key "RoomReferenceInput[end]" has a null value in JSON.');
        assert(json.containsKey(r'start'), 'Required key "RoomReferenceInput[start]" is missing from JSON.');
        assert(json[r'start'] != null, 'Required key "RoomReferenceInput[start]" has a null value in JSON.');
        return true;
      }());

      return RoomReferenceInput(
        documentId: mapValueOfType<String>(json, r'document_id')!,
        end: mapValueOfType<int>(json, r'end')!,
        revisionId: mapValueOfType<String>(json, r'revision_id'),
        start: mapValueOfType<int>(json, r'start')!,
      );
    }
    return null;
  }

  static List<RoomReferenceInput> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoomReferenceInput>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoomReferenceInput.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RoomReferenceInput> mapFromJson(dynamic json) {
    final map = <String, RoomReferenceInput>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RoomReferenceInput.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RoomReferenceInput-objects as value to a dart map
  static Map<String, List<RoomReferenceInput>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RoomReferenceInput>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RoomReferenceInput.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'document_id',
    'end',
    'start',
  };
}

