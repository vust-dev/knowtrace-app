//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WorkspaceEntry {
  /// Returns a new [WorkspaceEntry] instance.
  WorkspaceEntry({
    required this.createdAt,
    this.description,
    required this.id,
    this.isDefault,
    required this.name,
    required this.role,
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

  /// 仅表示当前登录成员是否将该空间设为默认。
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isDefault;

  String name;

  String role;

  bool sharingEnabled;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WorkspaceEntry &&
    other.createdAt == createdAt &&
    other.description == description &&
    other.id == id &&
    other.isDefault == isDefault &&
    other.name == name &&
    other.role == role &&
    other.sharingEnabled == sharingEnabled;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (id.hashCode) +
    (isDefault == null ? 0 : isDefault!.hashCode) +
    (name.hashCode) +
    (role.hashCode) +
    (sharingEnabled.hashCode);

  @override
  String toString() => 'WorkspaceEntry[createdAt=$createdAt, description=$description, id=$id, isDefault=$isDefault, name=$name, role=$role, sharingEnabled=$sharingEnabled]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'created_at'] = this.createdAt;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
      json[r'id'] = this.id;
    if (this.isDefault != null) {
      json[r'is_default'] = this.isDefault;
    } else {
      json[r'is_default'] = null;
    }
      json[r'name'] = this.name;
      json[r'role'] = this.role;
      json[r'sharing_enabled'] = this.sharingEnabled;
    return json;
  }

  /// Returns a new [WorkspaceEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkspaceEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'created_at'), 'Required key "WorkspaceEntry[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "WorkspaceEntry[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "WorkspaceEntry[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "WorkspaceEntry[id]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "WorkspaceEntry[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "WorkspaceEntry[name]" has a null value in JSON.');
        assert(json.containsKey(r'role'), 'Required key "WorkspaceEntry[role]" is missing from JSON.');
        assert(json[r'role'] != null, 'Required key "WorkspaceEntry[role]" has a null value in JSON.');
        assert(json.containsKey(r'sharing_enabled'), 'Required key "WorkspaceEntry[sharing_enabled]" is missing from JSON.');
        assert(json[r'sharing_enabled'] != null, 'Required key "WorkspaceEntry[sharing_enabled]" has a null value in JSON.');
        return true;
      }());

      return WorkspaceEntry(
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        description: mapValueOfType<String>(json, r'description'),
        id: mapValueOfType<String>(json, r'id')!,
        isDefault: mapValueOfType<bool>(json, r'is_default'),
        name: mapValueOfType<String>(json, r'name')!,
        role: mapValueOfType<String>(json, r'role')!,
        sharingEnabled: mapValueOfType<bool>(json, r'sharing_enabled')!,
      );
    }
    return null;
  }

  static List<WorkspaceEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WorkspaceEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkspaceEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkspaceEntry> mapFromJson(dynamic json) {
    final map = <String, WorkspaceEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkspaceEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkspaceEntry-objects as value to a dart map
  static Map<String, List<WorkspaceEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WorkspaceEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkspaceEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'created_at',
    'id',
    'name',
    'role',
    'sharing_enabled',
  };
}

