//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Room {
  /// Returns a new [Room] instance.
  Room({
    required this.archivedAt,
    required this.createdAt,
    required this.createdBy,
    required this.id,
    required this.lastRead,
    required this.latest,
    this.latestMention,
    required this.memberId,
    required this.mentions,
    required this.name,
    required this.projectId,
    required this.unread,
  });

  String? archivedAt;

  String createdAt;

  String createdBy;

  String id;

  /// Minimum value: 0
  int lastRead;

  /// Minimum value: 0
  int latest;

  /// 最后一条未读提及的消息序号，无未读提及时为 0
  ///
  /// Minimum value: 0
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? latestMention;

  String? memberId;

  /// Minimum value: 0
  int mentions;

  String name;

  String projectId;

  /// Minimum value: 0
  int unread;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Room &&
    other.archivedAt == archivedAt &&
    other.createdAt == createdAt &&
    other.createdBy == createdBy &&
    other.id == id &&
    other.lastRead == lastRead &&
    other.latest == latest &&
    other.latestMention == latestMention &&
    other.memberId == memberId &&
    other.mentions == mentions &&
    other.name == name &&
    other.projectId == projectId &&
    other.unread == unread;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (archivedAt == null ? 0 : archivedAt!.hashCode) +
    (createdAt.hashCode) +
    (createdBy.hashCode) +
    (id.hashCode) +
    (lastRead.hashCode) +
    (latest.hashCode) +
    (latestMention == null ? 0 : latestMention!.hashCode) +
    (memberId == null ? 0 : memberId!.hashCode) +
    (mentions.hashCode) +
    (name.hashCode) +
    (projectId.hashCode) +
    (unread.hashCode);

  @override
  String toString() => 'Room[archivedAt=$archivedAt, createdAt=$createdAt, createdBy=$createdBy, id=$id, lastRead=$lastRead, latest=$latest, latestMention=$latestMention, memberId=$memberId, mentions=$mentions, name=$name, projectId=$projectId, unread=$unread]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.archivedAt != null) {
      json[r'archived_at'] = this.archivedAt;
    } else {
      json[r'archived_at'] = null;
    }
      json[r'created_at'] = this.createdAt;
      json[r'created_by'] = this.createdBy;
      json[r'id'] = this.id;
      json[r'last_read'] = this.lastRead;
      json[r'latest'] = this.latest;
    if (this.latestMention != null) {
      json[r'latest_mention'] = this.latestMention;
    } else {
      json[r'latest_mention'] = null;
    }
    if (this.memberId != null) {
      json[r'member_id'] = this.memberId;
    } else {
      json[r'member_id'] = null;
    }
      json[r'mentions'] = this.mentions;
      json[r'name'] = this.name;
      json[r'project_id'] = this.projectId;
      json[r'unread'] = this.unread;
    return json;
  }

  /// Returns a new [Room] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Room? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'archived_at'), 'Required key "Room[archived_at]" is missing from JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "Room[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "Room[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'created_by'), 'Required key "Room[created_by]" is missing from JSON.');
        assert(json[r'created_by'] != null, 'Required key "Room[created_by]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "Room[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "Room[id]" has a null value in JSON.');
        assert(json.containsKey(r'last_read'), 'Required key "Room[last_read]" is missing from JSON.');
        assert(json[r'last_read'] != null, 'Required key "Room[last_read]" has a null value in JSON.');
        assert(json.containsKey(r'latest'), 'Required key "Room[latest]" is missing from JSON.');
        assert(json[r'latest'] != null, 'Required key "Room[latest]" has a null value in JSON.');
        assert(json.containsKey(r'member_id'), 'Required key "Room[member_id]" is missing from JSON.');
        assert(json.containsKey(r'mentions'), 'Required key "Room[mentions]" is missing from JSON.');
        assert(json[r'mentions'] != null, 'Required key "Room[mentions]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "Room[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "Room[name]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "Room[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "Room[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'unread'), 'Required key "Room[unread]" is missing from JSON.');
        assert(json[r'unread'] != null, 'Required key "Room[unread]" has a null value in JSON.');
        return true;
      }());

      return Room(
        archivedAt: mapValueOfType<String>(json, r'archived_at'),
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        createdBy: mapValueOfType<String>(json, r'created_by')!,
        id: mapValueOfType<String>(json, r'id')!,
        lastRead: mapValueOfType<int>(json, r'last_read')!,
        latest: mapValueOfType<int>(json, r'latest')!,
        latestMention: mapValueOfType<int>(json, r'latest_mention'),
        memberId: mapValueOfType<String>(json, r'member_id'),
        mentions: mapValueOfType<int>(json, r'mentions')!,
        name: mapValueOfType<String>(json, r'name')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        unread: mapValueOfType<int>(json, r'unread')!,
      );
    }
    return null;
  }

  static List<Room> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Room>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Room.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Room> mapFromJson(dynamic json) {
    final map = <String, Room>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Room.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Room-objects as value to a dart map
  static Map<String, List<Room>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Room>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Room.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'archived_at',
    'created_at',
    'created_by',
    'id',
    'last_read',
    'latest',
    'member_id',
    'mentions',
    'name',
    'project_id',
    'unread',
  };
}

