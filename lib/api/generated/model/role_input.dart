//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RoleInput {
  /// Returns a new [RoleInput] instance.
  RoleInput({
    this.grants = const {},
    required this.name,
    this.userIds = const {},
    this.version,
  });

  Map<String, String> grants;

  String name;

  Set<String> userIds;

  int? version;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RoleInput &&
    _deepEquality.equals(other.grants, grants) &&
    other.name == name &&
    _deepEquality.equals(other.userIds, userIds) &&
    other.version == version;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (grants.hashCode) +
    (name.hashCode) +
    (userIds.hashCode) +
    (version == null ? 0 : version!.hashCode);

  @override
  String toString() => 'RoleInput[grants=$grants, name=$name, userIds=$userIds, version=$version]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'grants'] = this.grants;
      json[r'name'] = this.name;
      json[r'user_ids'] = this.userIds.toList(growable: false);
    if (this.version != null) {
      json[r'version'] = this.version;
    } else {
      json[r'version'] = null;
    }
    return json;
  }

  /// Returns a new [RoleInput] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RoleInput? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "RoleInput[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "RoleInput[name]" has a null value in JSON.');
        return true;
      }());

      return RoleInput(
        grants: mapCastOfType<String, String>(json, r'grants') ?? const {},
        name: mapValueOfType<String>(json, r'name')!,
        userIds: json[r'user_ids'] is Iterable
            ? (json[r'user_ids'] as Iterable).cast<String>().toSet()
            : const {},
        version: mapValueOfType<int>(json, r'version'),
      );
    }
    return null;
  }

  static List<RoleInput> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoleInput>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoleInput.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RoleInput> mapFromJson(dynamic json) {
    final map = <String, RoleInput>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RoleInput.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RoleInput-objects as value to a dart map
  static Map<String, List<RoleInput>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RoleInput>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RoleInput.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}

