//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Account {
  /// Returns a new [Account] instance.
  Account({
    this.appearance,
    this.avatar,
    this.avatarFrame,
    required this.createdAt,
    required this.deletedAt,
    required this.id,
    required this.isActive,
    required this.isAdmin,
    required this.username,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Appearance? appearance;

  String? avatar;

  /// 佩戴的勋章标识，null 表示卸下
  String? avatarFrame;

  String createdAt;

  String? deletedAt;

  String id;

  bool isActive;

  bool isAdmin;

  String username;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Account &&
    other.appearance == appearance &&
    other.avatar == avatar &&
    other.avatarFrame == avatarFrame &&
    other.createdAt == createdAt &&
    other.deletedAt == deletedAt &&
    other.id == id &&
    other.isActive == isActive &&
    other.isAdmin == isAdmin &&
    other.username == username;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (appearance == null ? 0 : appearance!.hashCode) +
    (avatar == null ? 0 : avatar!.hashCode) +
    (avatarFrame == null ? 0 : avatarFrame!.hashCode) +
    (createdAt.hashCode) +
    (deletedAt == null ? 0 : deletedAt!.hashCode) +
    (id.hashCode) +
    (isActive.hashCode) +
    (isAdmin.hashCode) +
    (username.hashCode);

  @override
  String toString() => 'Account[appearance=$appearance, avatar=$avatar, avatarFrame=$avatarFrame, createdAt=$createdAt, deletedAt=$deletedAt, id=$id, isActive=$isActive, isAdmin=$isAdmin, username=$username]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.appearance != null) {
      json[r'appearance'] = this.appearance;
    } else {
      json[r'appearance'] = null;
    }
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
      json[r'created_at'] = this.createdAt;
    if (this.deletedAt != null) {
      json[r'deleted_at'] = this.deletedAt;
    } else {
      json[r'deleted_at'] = null;
    }
      json[r'id'] = this.id;
      json[r'is_active'] = this.isActive;
      json[r'is_admin'] = this.isAdmin;
      json[r'username'] = this.username;
    return json;
  }

  /// Returns a new [Account] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Account? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'created_at'), 'Required key "Account[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "Account[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'deleted_at'), 'Required key "Account[deleted_at]" is missing from JSON.');
        assert(json.containsKey(r'id'), 'Required key "Account[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "Account[id]" has a null value in JSON.');
        assert(json.containsKey(r'is_active'), 'Required key "Account[is_active]" is missing from JSON.');
        assert(json[r'is_active'] != null, 'Required key "Account[is_active]" has a null value in JSON.');
        assert(json.containsKey(r'is_admin'), 'Required key "Account[is_admin]" is missing from JSON.');
        assert(json[r'is_admin'] != null, 'Required key "Account[is_admin]" has a null value in JSON.');
        assert(json.containsKey(r'username'), 'Required key "Account[username]" is missing from JSON.');
        assert(json[r'username'] != null, 'Required key "Account[username]" has a null value in JSON.');
        return true;
      }());

      return Account(
        appearance: Appearance.fromJson(json[r'appearance']),
        avatar: mapValueOfType<String>(json, r'avatar'),
        avatarFrame: mapValueOfType<String>(json, r'avatar_frame'),
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        deletedAt: mapValueOfType<String>(json, r'deleted_at'),
        id: mapValueOfType<String>(json, r'id')!,
        isActive: mapValueOfType<bool>(json, r'is_active')!,
        isAdmin: mapValueOfType<bool>(json, r'is_admin')!,
        username: mapValueOfType<String>(json, r'username')!,
      );
    }
    return null;
  }

  static List<Account> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Account>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Account.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Account> mapFromJson(dynamic json) {
    final map = <String, Account>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Account.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Account-objects as value to a dart map
  static Map<String, List<Account>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Account>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Account.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'created_at',
    'deleted_at',
    'id',
    'is_active',
    'is_admin',
    'username',
  };
}

