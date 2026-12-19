//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Visit {
  /// Returns a new [Visit] instance.
  Visit({
    this.password = '',
    required this.token,
  });

  String password;

  String token;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Visit &&
    other.password == password &&
    other.token == token;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (password.hashCode) +
    (token.hashCode);

  @override
  String toString() => 'Visit[password=$password, token=$token]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'password'] = this.password;
      json[r'token'] = this.token;
    return json;
  }

  /// Returns a new [Visit] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Visit? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'token'), 'Required key "Visit[token]" is missing from JSON.');
        assert(json[r'token'] != null, 'Required key "Visit[token]" has a null value in JSON.');
        return true;
      }());

      return Visit(
        password: mapValueOfType<String>(json, r'password') ?? '',
        token: mapValueOfType<String>(json, r'token')!,
      );
    }
    return null;
  }

  static List<Visit> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Visit>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Visit.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Visit> mapFromJson(dynamic json) {
    final map = <String, Visit>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Visit.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Visit-objects as value to a dart map
  static Map<String, List<Visit>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Visit>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Visit.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'token',
  };
}

