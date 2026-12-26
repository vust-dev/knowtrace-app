//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RoomMessage {
  /// Returns a new [RoomMessage] instance.
  RoomMessage({
    this.articleRefs = const [],
    required this.authorId,
    required this.content,
    required this.createdAt,
    this.documentId,
    required this.id,
    this.imageIds = const {},
    required this.kind,
    this.mentions = const [],
    required this.position,
    this.replyAuthorId,
    required this.replyContent,
    required this.replyTo,
    this.revisionId,
    required this.roomId,
  });

  List<RoomReference> articleRefs;

  String authorId;

  String content;

  String createdAt;

  String? documentId;

  String id;

  Set<String> imageIds;

  RoomMessageKindEnum kind;

  List<String> mentions;

  /// Minimum value: 0
  int position;

  String? replyAuthorId;

  String? replyContent;

  String? replyTo;

  String? revisionId;

  String roomId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RoomMessage &&
    _deepEquality.equals(other.articleRefs, articleRefs) &&
    other.authorId == authorId &&
    other.content == content &&
    other.createdAt == createdAt &&
    other.documentId == documentId &&
    other.id == id &&
    _deepEquality.equals(other.imageIds, imageIds) &&
    other.kind == kind &&
    _deepEquality.equals(other.mentions, mentions) &&
    other.position == position &&
    other.replyAuthorId == replyAuthorId &&
    other.replyContent == replyContent &&
    other.replyTo == replyTo &&
    other.revisionId == revisionId &&
    other.roomId == roomId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (articleRefs.hashCode) +
    (authorId.hashCode) +
    (content.hashCode) +
    (createdAt.hashCode) +
    (documentId == null ? 0 : documentId!.hashCode) +
    (id.hashCode) +
    (imageIds.hashCode) +
    (kind.hashCode) +
    (mentions.hashCode) +
    (position.hashCode) +
    (replyAuthorId == null ? 0 : replyAuthorId!.hashCode) +
    (replyContent == null ? 0 : replyContent!.hashCode) +
    (replyTo == null ? 0 : replyTo!.hashCode) +
    (revisionId == null ? 0 : revisionId!.hashCode) +
    (roomId.hashCode);

  @override
  String toString() => 'RoomMessage[articleRefs=$articleRefs, authorId=$authorId, content=$content, createdAt=$createdAt, documentId=$documentId, id=$id, imageIds=$imageIds, kind=$kind, mentions=$mentions, position=$position, replyAuthorId=$replyAuthorId, replyContent=$replyContent, replyTo=$replyTo, revisionId=$revisionId, roomId=$roomId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'article_refs'] = this.articleRefs;
      json[r'author_id'] = this.authorId;
      json[r'content'] = this.content;
      json[r'created_at'] = this.createdAt;
    if (this.documentId != null) {
      json[r'document_id'] = this.documentId;
    } else {
      json[r'document_id'] = null;
    }
      json[r'id'] = this.id;
      json[r'image_ids'] = this.imageIds.toList(growable: false);
      json[r'kind'] = this.kind;
      json[r'mentions'] = this.mentions;
      json[r'position'] = this.position;
    if (this.replyAuthorId != null) {
      json[r'reply_author_id'] = this.replyAuthorId;
    } else {
      json[r'reply_author_id'] = null;
    }
    if (this.replyContent != null) {
      json[r'reply_content'] = this.replyContent;
    } else {
      json[r'reply_content'] = null;
    }
    if (this.replyTo != null) {
      json[r'reply_to'] = this.replyTo;
    } else {
      json[r'reply_to'] = null;
    }
    if (this.revisionId != null) {
      json[r'revision_id'] = this.revisionId;
    } else {
      json[r'revision_id'] = null;
    }
      json[r'room_id'] = this.roomId;
    return json;
  }

  /// Returns a new [RoomMessage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RoomMessage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'article_refs'), 'Required key "RoomMessage[article_refs]" is missing from JSON.');
        assert(json[r'article_refs'] != null, 'Required key "RoomMessage[article_refs]" has a null value in JSON.');
        assert(json.containsKey(r'author_id'), 'Required key "RoomMessage[author_id]" is missing from JSON.');
        assert(json[r'author_id'] != null, 'Required key "RoomMessage[author_id]" has a null value in JSON.');
        assert(json.containsKey(r'content'), 'Required key "RoomMessage[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "RoomMessage[content]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "RoomMessage[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "RoomMessage[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "RoomMessage[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "RoomMessage[id]" has a null value in JSON.');
        assert(json.containsKey(r'kind'), 'Required key "RoomMessage[kind]" is missing from JSON.');
        assert(json[r'kind'] != null, 'Required key "RoomMessage[kind]" has a null value in JSON.');
        assert(json.containsKey(r'mentions'), 'Required key "RoomMessage[mentions]" is missing from JSON.');
        assert(json[r'mentions'] != null, 'Required key "RoomMessage[mentions]" has a null value in JSON.');
        assert(json.containsKey(r'position'), 'Required key "RoomMessage[position]" is missing from JSON.');
        assert(json[r'position'] != null, 'Required key "RoomMessage[position]" has a null value in JSON.');
        assert(json.containsKey(r'reply_content'), 'Required key "RoomMessage[reply_content]" is missing from JSON.');
        assert(json.containsKey(r'reply_to'), 'Required key "RoomMessage[reply_to]" is missing from JSON.');
        assert(json.containsKey(r'room_id'), 'Required key "RoomMessage[room_id]" is missing from JSON.');
        assert(json[r'room_id'] != null, 'Required key "RoomMessage[room_id]" has a null value in JSON.');
        return true;
      }());

      return RoomMessage(
        articleRefs: RoomReference.listFromJson(json[r'article_refs']),
        authorId: mapValueOfType<String>(json, r'author_id')!,
        content: mapValueOfType<String>(json, r'content')!,
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        documentId: mapValueOfType<String>(json, r'document_id'),
        id: mapValueOfType<String>(json, r'id')!,
        imageIds: json[r'image_ids'] is Iterable
            ? (json[r'image_ids'] as Iterable).cast<String>().toSet()
            : const {},
        kind: RoomMessageKindEnum.fromJson(json[r'kind'])!,
        mentions: json[r'mentions'] is Iterable
            ? (json[r'mentions'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        position: mapValueOfType<int>(json, r'position')!,
        replyAuthorId: mapValueOfType<String>(json, r'reply_author_id'),
        replyContent: mapValueOfType<String>(json, r'reply_content'),
        replyTo: mapValueOfType<String>(json, r'reply_to'),
        revisionId: mapValueOfType<String>(json, r'revision_id'),
        roomId: mapValueOfType<String>(json, r'room_id')!,
      );
    }
    return null;
  }

  static List<RoomMessage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoomMessage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoomMessage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RoomMessage> mapFromJson(dynamic json) {
    final map = <String, RoomMessage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RoomMessage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RoomMessage-objects as value to a dart map
  static Map<String, List<RoomMessage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RoomMessage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RoomMessage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'article_refs',
    'author_id',
    'content',
    'created_at',
    'id',
    'kind',
    'mentions',
    'position',
    'reply_content',
    'reply_to',
    'room_id',
  };
}


class RoomMessageKindEnum {
  /// Instantiate a new enum with the provided [value].
  const RoomMessageKindEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const message = RoomMessageKindEnum._(r'message');
  static const receipt = RoomMessageKindEnum._(r'receipt');

  /// List of all possible values in this [enum][RoomMessageKindEnum].
  static const values = <RoomMessageKindEnum>[
    message,
    receipt,
  ];

  static RoomMessageKindEnum? fromJson(dynamic value) => RoomMessageKindEnumTypeTransformer().decode(value);

  static List<RoomMessageKindEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoomMessageKindEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoomMessageKindEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [RoomMessageKindEnum] to String,
/// and [decode] dynamic data back to [RoomMessageKindEnum].
class RoomMessageKindEnumTypeTransformer {
  factory RoomMessageKindEnumTypeTransformer() => _instance ??= const RoomMessageKindEnumTypeTransformer._();

  const RoomMessageKindEnumTypeTransformer._();

  String encode(RoomMessageKindEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a RoomMessageKindEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  RoomMessageKindEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'message': return RoomMessageKindEnum.message;
        case r'receipt': return RoomMessageKindEnum.receipt;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [RoomMessageKindEnumTypeTransformer] instance.
  static RoomMessageKindEnumTypeTransformer? _instance;
}


