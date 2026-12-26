//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner {
  /// Returns a new [IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner] instance.
  IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner({
    required this.id,
    required this.name,
  });

  String? id;

  String? name;

  @override
  bool operator ==(Object other) => identical(this, other) || other is IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner &&
    other.id == id &&
    other.name == name;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (name == null ? 0 : name!.hashCode);

  @override
  String toString() => 'IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner[id=$id, name=$name]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    return json;
  }

  /// Returns a new [IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner[id]" is missing from JSON.');
        assert(json.containsKey(r'name'), 'Required key "IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner[name]" is missing from JSON.');
        return true;
      }());

      return IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner(
        id: mapValueOfType<String>(json, r'id'),
        name: mapValueOfType<String>(json, r'name'),
      );
    }
    return null;
  }

  static List<IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner> mapFromJson(dynamic json) {
    final map = <String, IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner-objects as value to a dart map
  static Map<String, List<IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'name',
  };
}

