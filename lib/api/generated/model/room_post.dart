//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RoomPost {
  /// Returns a new [RoomPost] instance.
  RoomPost({
    this.articleRefs = const [],
    required this.content,
    this.imageIds = const {},
    this.memberId,
    this.mentions = const {},
    required this.operationId,
    this.replyTo,
  });

  List<RoomReferenceInput> articleRefs;

  String content;

  Set<String> imageIds;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? memberId;

  Set<String> mentions;

  String operationId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? replyTo;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RoomPost &&
    _deepEquality.equals(other.articleRefs, articleRefs) &&
    other.content == content &&
    _deepEquality.equals(other.imageIds, imageIds) &&
    other.memberId == memberId &&
    _deepEquality.equals(other.mentions, mentions) &&
    other.operationId == operationId &&
    other.replyTo == replyTo;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (articleRefs.hashCode) +
    (content.hashCode) +
    (imageIds.hashCode) +
    (memberId == null ? 0 : memberId!.hashCode) +
    (mentions.hashCode) +
    (operationId.hashCode) +
    (replyTo == null ? 0 : replyTo!.hashCode);

  @override
  String toString() => 'RoomPost[articleRefs=$articleRefs, content=$content, imageIds=$imageIds, memberId=$memberId, mentions=$mentions, operationId=$operationId, replyTo=$replyTo]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'article_refs'] = this.articleRefs;
      json[r'content'] = this.content;
      json[r'image_ids'] = this.imageIds.toList(growable: false);
    if (this.memberId != null) {
      json[r'member_id'] = this.memberId;
    } else {
      json[r'member_id'] = null;
    }
      json[r'mentions'] = this.mentions.toList(growable: false);
      json[r'operation_id'] = this.operationId;
    if (this.replyTo != null) {
      json[r'reply_to'] = this.replyTo;
    } else {
      json[r'reply_to'] = null;
    }
    return json;
  }

  /// Returns a new [RoomPost] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RoomPost? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'content'), 'Required key "RoomPost[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "RoomPost[content]" has a null value in JSON.');
        assert(json.containsKey(r'operation_id'), 'Required key "RoomPost[operation_id]" is missing from JSON.');
        assert(json[r'operation_id'] != null, 'Required key "RoomPost[operation_id]" has a null value in JSON.');
        return true;
      }());

      return RoomPost(
        articleRefs: RoomReferenceInput.listFromJson(json[r'article_refs']),
        content: mapValueOfType<String>(json, r'content')!,
        imageIds: json[r'image_ids'] is Iterable
            ? (json[r'image_ids'] as Iterable).cast<String>().toSet()
            : const {},
        memberId: mapValueOfType<String>(json, r'member_id'),
        mentions: json[r'mentions'] is Iterable
            ? (json[r'mentions'] as Iterable).cast<String>().toSet()
            : const {},
        operationId: mapValueOfType<String>(json, r'operation_id')!,
        replyTo: mapValueOfType<String>(json, r'reply_to'),
      );
    }
    return null;
  }

  static List<RoomPost> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoomPost>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoomPost.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RoomPost> mapFromJson(dynamic json) {
    final map = <String, RoomPost>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RoomPost.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RoomPost-objects as value to a dart map
  static Map<String, List<RoomPost>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RoomPost>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RoomPost.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'content',
    'operation_id',
  };
}

