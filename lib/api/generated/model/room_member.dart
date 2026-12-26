//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RoomMember {
  /// Returns a new [RoomMember] instance.
  RoomMember({
    required this.active,
    this.avatar,
    required this.createdAt,
    required this.duty,
    required this.id,
    required this.leftAt,
    required this.name,
    required this.online,
    required this.userId,
    required this.username,
    required this.waiting,
  });

  bool active;

  String? avatar;

  String createdAt;

  String duty;

  String id;

  String? leftAt;

  String name;

  bool online;

  String userId;

  String username;

  bool waiting;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RoomMember &&
    other.active == active &&
    other.avatar == avatar &&
    other.createdAt == createdAt &&
    other.duty == duty &&
    other.id == id &&
    other.leftAt == leftAt &&
    other.name == name &&
    other.online == online &&
    other.userId == userId &&
    other.username == username &&
    other.waiting == waiting;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (active.hashCode) +
    (avatar == null ? 0 : avatar!.hashCode) +
    (createdAt.hashCode) +
    (duty.hashCode) +
    (id.hashCode) +
    (leftAt == null ? 0 : leftAt!.hashCode) +
    (name.hashCode) +
    (online.hashCode) +
    (userId.hashCode) +
    (username.hashCode) +
    (waiting.hashCode);

  @override
  String toString() => 'RoomMember[active=$active, avatar=$avatar, createdAt=$createdAt, duty=$duty, id=$id, leftAt=$leftAt, name=$name, online=$online, userId=$userId, username=$username, waiting=$waiting]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'active'] = this.active;
    if (this.avatar != null) {
      json[r'avatar'] = this.avatar;
    } else {
      json[r'avatar'] = null;
    }
      json[r'created_at'] = this.createdAt;
      json[r'duty'] = this.duty;
      json[r'id'] = this.id;
    if (this.leftAt != null) {
      json[r'left_at'] = this.leftAt;
    } else {
      json[r'left_at'] = null;
    }
      json[r'name'] = this.name;
      json[r'online'] = this.online;
      json[r'user_id'] = this.userId;
      json[r'username'] = this.username;
      json[r'waiting'] = this.waiting;
    return json;
  }

  /// Returns a new [RoomMember] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RoomMember? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'active'), 'Required key "RoomMember[active]" is missing from JSON.');
        assert(json[r'active'] != null, 'Required key "RoomMember[active]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "RoomMember[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "RoomMember[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'duty'), 'Required key "RoomMember[duty]" is missing from JSON.');
        assert(json[r'duty'] != null, 'Required key "RoomMember[duty]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "RoomMember[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "RoomMember[id]" has a null value in JSON.');
        assert(json.containsKey(r'left_at'), 'Required key "RoomMember[left_at]" is missing from JSON.');
        assert(json.containsKey(r'name'), 'Required key "RoomMember[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "RoomMember[name]" has a null value in JSON.');
        assert(json.containsKey(r'online'), 'Required key "RoomMember[online]" is missing from JSON.');
        assert(json[r'online'] != null, 'Required key "RoomMember[online]" has a null value in JSON.');
        assert(json.containsKey(r'user_id'), 'Required key "RoomMember[user_id]" is missing from JSON.');
        assert(json[r'user_id'] != null, 'Required key "RoomMember[user_id]" has a null value in JSON.');
        assert(json.containsKey(r'username'), 'Required key "RoomMember[username]" is missing from JSON.');
        assert(json[r'username'] != null, 'Required key "RoomMember[username]" has a null value in JSON.');
        assert(json.containsKey(r'waiting'), 'Required key "RoomMember[waiting]" is missing from JSON.');
        assert(json[r'waiting'] != null, 'Required key "RoomMember[waiting]" has a null value in JSON.');
        return true;
      }());

      return RoomMember(
        active: mapValueOfType<bool>(json, r'active')!,
        avatar: mapValueOfType<String>(json, r'avatar'),
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        duty: mapValueOfType<String>(json, r'duty')!,
        id: mapValueOfType<String>(json, r'id')!,
        leftAt: mapValueOfType<String>(json, r'left_at'),
        name: mapValueOfType<String>(json, r'name')!,
        online: mapValueOfType<bool>(json, r'online')!,
        userId: mapValueOfType<String>(json, r'user_id')!,
        username: mapValueOfType<String>(json, r'username')!,
        waiting: mapValueOfType<bool>(json, r'waiting')!,
      );
    }
    return null;
  }

  static List<RoomMember> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoomMember>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoomMember.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RoomMember> mapFromJson(dynamic json) {
    final map = <String, RoomMember>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RoomMember.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RoomMember-objects as value to a dart map
  static Map<String, List<RoomMember>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RoomMember>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RoomMember.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'active',
    'created_at',
    'duty',
    'id',
    'left_at',
    'name',
    'online',
    'user_id',
    'username',
    'waiting',
  };
}

