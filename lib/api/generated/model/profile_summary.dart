//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ProfileSummary {
  /// Returns a new [ProfileSummary] instance.
  ProfileSummary({
    required this.avatar,
    this.avatarFrame,
    this.badges = const [],
    required this.createdAt,
    required this.id,
    required this.stats,
    required this.username,
  });

  /// 预设头像名或自定义头像 ID，未设置时为 null。
  String? avatar;

  /// 佩戴的勋章标识，null 表示卸下
  String? avatarFrame;

  /// 关闭勋章时省略，开启但尚未获得时为空数组。
  List<ProfileSummaryBadge> badges;

  /// 账号创建时间，RFC 3339。
  DateTime createdAt;

  String id;

  ProfileSummaryStats stats;

  String username;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ProfileSummary &&
    other.avatar == avatar &&
    other.avatarFrame == avatarFrame &&
    _deepEquality.equals(other.badges, badges) &&
    other.createdAt == createdAt &&
    other.id == id &&
    other.stats == stats &&
    other.username == username;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (avatar == null ? 0 : avatar!.hashCode) +
    (avatarFrame == null ? 0 : avatarFrame!.hashCode) +
    (badges.hashCode) +
    (createdAt.hashCode) +
    (id.hashCode) +
    (stats.hashCode) +
    (username.hashCode);

  @override
  String toString() => 'ProfileSummary[avatar=$avatar, avatarFrame=$avatarFrame, badges=$badges, createdAt=$createdAt, id=$id, stats=$stats, username=$username]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.avatar != null) {
      json[r'avatar'] = this.avatar;
    } else {
      json[r'avatar'] = null;
    }
    if (this.avatarFrame != null) {
      json[r'avatar_frame'] = this.avatarFrame;
    } else {
      json[r'avatar_frame'] = null;
    }
      json[r'badges'] = this.badges;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'id'] = this.id;
      json[r'stats'] = this.stats;
      json[r'username'] = this.username;
    return json;
  }

  /// Returns a new [ProfileSummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ProfileSummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'avatar'), 'Required key "ProfileSummary[avatar]" is missing from JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "ProfileSummary[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "ProfileSummary[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "ProfileSummary[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "ProfileSummary[id]" has a null value in JSON.');
        assert(json.containsKey(r'stats'), 'Required key "ProfileSummary[stats]" is missing from JSON.');
        assert(json[r'stats'] != null, 'Required key "ProfileSummary[stats]" has a null value in JSON.');
        assert(json.containsKey(r'username'), 'Required key "ProfileSummary[username]" is missing from JSON.');
        assert(json[r'username'] != null, 'Required key "ProfileSummary[username]" has a null value in JSON.');
        return true;
      }());

      return ProfileSummary(
        avatar: mapValueOfType<String>(json, r'avatar'),
        avatarFrame: mapValueOfType<String>(json, r'avatar_frame'),
        badges: ProfileSummaryBadge.listFromJson(json[r'badges']),
        createdAt: mapDateTime(json, r'created_at', r'')!,
        id: mapValueOfType<String>(json, r'id')!,
        stats: ProfileSummaryStats.fromJson(json[r'stats'])!,
        username: mapValueOfType<String>(json, r'username')!,
      );
    }
    return null;
  }

  static List<ProfileSummary> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ProfileSummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ProfileSummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ProfileSummary> mapFromJson(dynamic json) {
    final map = <String, ProfileSummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ProfileSummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ProfileSummary-objects as value to a dart map
  static Map<String, List<ProfileSummary>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ProfileSummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ProfileSummary.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'avatar',
    'created_at',
    'id',
    'stats',
    'username',
  };
}

