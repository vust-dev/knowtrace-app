//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CreatedWorkspace {
  /// Returns a new [CreatedWorkspace] instance.
  CreatedWorkspace({
    required this.createdAt,
    this.description,
    required this.id,
    required this.name,
    required this.sharingEnabled,
  });

  String createdAt;

  /// 空间所有者维护的纯文本描述，未填写时为空字符串。
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  String id;

  String name;

  bool sharingEnabled;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreatedWorkspace &&
    other.createdAt == createdAt &&
    other.description == description &&
    other.id == id &&
    other.name == name &&
    other.sharingEnabled == sharingEnabled;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (id.hashCode) +
    (name.hashCode) +
    (sharingEnabled.hashCode);

  @override
  String toString() => 'CreatedWorkspace[createdAt=$createdAt, description=$description, id=$id, name=$name, sharingEnabled=$sharingEnabled]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'created_at'] = this.createdAt;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
      json[r'id'] = this.id;
      json[r'name'] = this.name;
      json[r'sharing_enabled'] = this.sharingEnabled;
    return json;
  }

  /// Returns a new [CreatedWorkspace] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreatedWorkspace? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'created_at'), 'Required key "CreatedWorkspace[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "CreatedWorkspace[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "CreatedWorkspace[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "CreatedWorkspace[id]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "CreatedWorkspace[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "CreatedWorkspace[name]" has a null value in JSON.');
        assert(json.containsKey(r'sharing_enabled'), 'Required key "CreatedWorkspace[sharing_enabled]" is missing from JSON.');
        assert(json[r'sharing_enabled'] != null, 'Required key "CreatedWorkspace[sharing_enabled]" has a null value in JSON.');
        return true;
      }());

      return CreatedWorkspace(
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        description: mapValueOfType<String>(json, r'description'),
        id: mapValueOfType<String>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        sharingEnabled: mapValueOfType<bool>(json, r'sharing_enabled')!,
      );
    }
    return null;
  }

  static List<CreatedWorkspace> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreatedWorkspace>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreatedWorkspace.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreatedWorkspace> mapFromJson(dynamic json) {
    final map = <String, CreatedWorkspace>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreatedWorkspace.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreatedWorkspace-objects as value to a dart map
  static Map<String, List<CreatedWorkspace>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreatedWorkspace>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreatedWorkspace.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'created_at',
    'id',
    'name',
    'sharing_enabled',
  };
}

