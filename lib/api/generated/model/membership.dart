//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Membership {
  /// Returns a new [Membership] instance.
  Membership({
    required this.role,
    required this.username,
  });

  MembershipRoleEnum role;

  String username;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Membership &&
    other.role == role &&
    other.username == username;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (role.hashCode) +
    (username.hashCode);

  @override
  String toString() => 'Membership[role=$role, username=$username]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'role'] = this.role;
      json[r'username'] = this.username;
    return json;
  }

  /// Returns a new [Membership] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Membership? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'role'), 'Required key "Membership[role]" is missing from JSON.');
        assert(json[r'role'] != null, 'Required key "Membership[role]" has a null value in JSON.');
        assert(json.containsKey(r'username'), 'Required key "Membership[username]" is missing from JSON.');
        assert(json[r'username'] != null, 'Required key "Membership[username]" has a null value in JSON.');
        return true;
      }());

      return Membership(
        role: MembershipRoleEnum.fromJson(json[r'role'])!,
        username: mapValueOfType<String>(json, r'username')!,
      );
    }
    return null;
  }

  static List<Membership> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Membership>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Membership.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Membership> mapFromJson(dynamic json) {
    final map = <String, Membership>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Membership.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Membership-objects as value to a dart map
  static Map<String, List<Membership>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Membership>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Membership.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'role',
    'username',
  };
}


class MembershipRoleEnum {
  /// Instantiate a new enum with the provided [value].
  const MembershipRoleEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const owner = MembershipRoleEnum._(r'owner');
  static const editor = MembershipRoleEnum._(r'editor');
  static const viewer = MembershipRoleEnum._(r'viewer');
  static const remove = MembershipRoleEnum._(r'remove');

  /// List of all possible values in this [enum][MembershipRoleEnum].
  static const values = <MembershipRoleEnum>[
    owner,
    editor,
    viewer,
    remove,
  ];

  static MembershipRoleEnum? fromJson(dynamic value) => MembershipRoleEnumTypeTransformer().decode(value);

  static List<MembershipRoleEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <MembershipRoleEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MembershipRoleEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [MembershipRoleEnum] to String,
/// and [decode] dynamic data back to [MembershipRoleEnum].
class MembershipRoleEnumTypeTransformer {
  factory MembershipRoleEnumTypeTransformer() => _instance ??= const MembershipRoleEnumTypeTransformer._();

  const MembershipRoleEnumTypeTransformer._();

  String encode(MembershipRoleEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a MembershipRoleEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  MembershipRoleEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'owner': return MembershipRoleEnum.owner;
        case r'editor': return MembershipRoleEnum.editor;
        case r'viewer': return MembershipRoleEnum.viewer;
        case r'remove': return MembershipRoleEnum.remove;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [MembershipRoleEnumTypeTransformer] instance.
  static MembershipRoleEnumTypeTransformer? _instance;
}


