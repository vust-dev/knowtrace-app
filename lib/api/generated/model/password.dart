//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Password {
  /// Returns a new [Password] instance.
  Password({
    required this.oldPassword,
    required this.password,
  });

  String oldPassword;

  String password;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Password &&
    other.oldPassword == oldPassword &&
    other.password == password;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (oldPassword.hashCode) +
    (password.hashCode);

  @override
  String toString() => 'Password[oldPassword=$oldPassword, password=$password]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'old_password'] = this.oldPassword;
      json[r'password'] = this.password;
    return json;
  }

  /// Returns a new [Password] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Password? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'old_password'), 'Required key "Password[old_password]" is missing from JSON.');
        assert(json[r'old_password'] != null, 'Required key "Password[old_password]" has a null value in JSON.');
        assert(json.containsKey(r'password'), 'Required key "Password[password]" is missing from JSON.');
        assert(json[r'password'] != null, 'Required key "Password[password]" has a null value in JSON.');
        return true;
      }());

      return Password(
        oldPassword: mapValueOfType<String>(json, r'old_password')!,
        password: mapValueOfType<String>(json, r'password')!,
      );
    }
    return null;
  }

  static List<Password> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Password>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Password.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Password> mapFromJson(dynamic json) {
    final map = <String, Password>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Password.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Password-objects as value to a dart map
  static Map<String, List<Password>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Password>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Password.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'old_password',
    'password',
  };
}

