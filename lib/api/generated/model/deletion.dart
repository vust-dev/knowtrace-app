//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Deletion {
  /// Returns a new [Deletion] instance.
  Deletion({
    required this.token,
    required this.username,
  });

  String token;

  String username;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Deletion &&
    other.token == token &&
    other.username == username;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (token.hashCode) +
    (username.hashCode);

  @override
  String toString() => 'Deletion[token=$token, username=$username]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'token'] = this.token;
      json[r'username'] = this.username;
    return json;
  }

  /// Returns a new [Deletion] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Deletion? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'token'), 'Required key "Deletion[token]" is missing from JSON.');
        assert(json[r'token'] != null, 'Required key "Deletion[token]" has a null value in JSON.');
        assert(json.containsKey(r'username'), 'Required key "Deletion[username]" is missing from JSON.');
        assert(json[r'username'] != null, 'Required key "Deletion[username]" has a null value in JSON.');
        return true;
      }());

      return Deletion(
        token: mapValueOfType<String>(json, r'token')!,
        username: mapValueOfType<String>(json, r'username')!,
      );
    }
    return null;
  }

  static List<Deletion> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Deletion>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Deletion.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Deletion> mapFromJson(dynamic json) {
    final map = <String, Deletion>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Deletion.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Deletion-objects as value to a dart map
  static Map<String, List<Deletion>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Deletion>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Deletion.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'token',
    'username',
  };
}

