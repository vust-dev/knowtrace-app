//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RoomPublish {
  /// Returns a new [RoomPublish] instance.
  RoomPublish({
    this.baseRevisionId,
    required this.content,
    this.documentId,
    this.folderId,
    this.imageIds = const {},
    this.memberId,
    required this.operationId,
    this.positions = const {},
    this.title,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? baseRevisionId;

  String content;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? documentId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? folderId;

  Set<String> imageIds;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? memberId;

  String operationId;

  /// 仅允许本室普通消息，保存时自动附加来源链接。
  Set<int> positions;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RoomPublish &&
    other.baseRevisionId == baseRevisionId &&
    other.content == content &&
    other.documentId == documentId &&
    other.folderId == folderId &&
    _deepEquality.equals(other.imageIds, imageIds) &&
    other.memberId == memberId &&
    other.operationId == operationId &&
    _deepEquality.equals(other.positions, positions) &&
    other.title == title;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (baseRevisionId == null ? 0 : baseRevisionId!.hashCode) +
    (content.hashCode) +
    (documentId == null ? 0 : documentId!.hashCode) +
    (folderId == null ? 0 : folderId!.hashCode) +
    (imageIds.hashCode) +
    (memberId == null ? 0 : memberId!.hashCode) +
    (operationId.hashCode) +
    (positions.hashCode) +
    (title == null ? 0 : title!.hashCode);

  @override
  String toString() => 'RoomPublish[baseRevisionId=$baseRevisionId, content=$content, documentId=$documentId, folderId=$folderId, imageIds=$imageIds, memberId=$memberId, operationId=$operationId, positions=$positions, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.baseRevisionId != null) {
      json[r'base_revision_id'] = this.baseRevisionId;
    } else {
      json[r'base_revision_id'] = null;
    }
      json[r'content'] = this.content;
    if (this.documentId != null) {
      json[r'document_id'] = this.documentId;
    } else {
      json[r'document_id'] = null;
    }
    if (this.folderId != null) {
      json[r'folder_id'] = this.folderId;
    } else {
      json[r'folder_id'] = null;
    }
      json[r'image_ids'] = this.imageIds.toList(growable: false);
    if (this.memberId != null) {
      json[r'member_id'] = this.memberId;
    } else {
      json[r'member_id'] = null;
    }
      json[r'operation_id'] = this.operationId;
      json[r'positions'] = this.positions.toList(growable: false);
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    return json;
  }

  /// Returns a new [RoomPublish] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RoomPublish? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'content'), 'Required key "RoomPublish[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "RoomPublish[content]" has a null value in JSON.');
        assert(json.containsKey(r'operation_id'), 'Required key "RoomPublish[operation_id]" is missing from JSON.');
        assert(json[r'operation_id'] != null, 'Required key "RoomPublish[operation_id]" has a null value in JSON.');
        assert(json.containsKey(r'positions'), 'Required key "RoomPublish[positions]" is missing from JSON.');
        assert(json[r'positions'] != null, 'Required key "RoomPublish[positions]" has a null value in JSON.');
        return true;
      }());

      return RoomPublish(
        baseRevisionId: mapValueOfType<String>(json, r'base_revision_id'),
        content: mapValueOfType<String>(json, r'content')!,
        documentId: mapValueOfType<String>(json, r'document_id'),
        folderId: mapValueOfType<String>(json, r'folder_id'),
        imageIds: json[r'image_ids'] is Iterable
            ? (json[r'image_ids'] as Iterable).cast<String>().toSet()
            : const {},
        memberId: mapValueOfType<String>(json, r'member_id'),
        operationId: mapValueOfType<String>(json, r'operation_id')!,
        positions: json[r'positions'] is Iterable
            ? (json[r'positions'] as Iterable).cast<int>().toSet()
            : const {},
        title: mapValueOfType<String>(json, r'title'),
      );
    }
    return null;
  }

  static List<RoomPublish> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoomPublish>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoomPublish.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RoomPublish> mapFromJson(dynamic json) {
    final map = <String, RoomPublish>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RoomPublish.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RoomPublish-objects as value to a dart map
  static Map<String, List<RoomPublish>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RoomPublish>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RoomPublish.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'content',
    'operation_id',
    'positions',
  };
}

