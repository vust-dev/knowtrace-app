//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AuthorizedProject {
  /// Returns a new [AuthorizedProject] instance.
  AuthorizedProject({
    this.description,
    required this.id,
    required this.name,
    required this.role,
    this.workspaceDescription,
    required this.workspaceId,
    required this.workspaceName,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  String id;

  String name;

  String role;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? workspaceDescription;

  String workspaceId;

  String workspaceName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AuthorizedProject &&
    other.description == description &&
    other.id == id &&
    other.name == name &&
    other.role == role &&
    other.workspaceDescription == workspaceDescription &&
    other.workspaceId == workspaceId &&
    other.workspaceName == workspaceName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (description == null ? 0 : description!.hashCode) +
    (id.hashCode) +
    (name.hashCode) +
    (role.hashCode) +
    (workspaceDescription == null ? 0 : workspaceDescription!.hashCode) +
    (workspaceId.hashCode) +
    (workspaceName.hashCode);

  @override
  String toString() => 'AuthorizedProject[description=$description, id=$id, name=$name, role=$role, workspaceDescription=$workspaceDescription, workspaceId=$workspaceId, workspaceName=$workspaceName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
      json[r'id'] = this.id;
      json[r'name'] = this.name;
      json[r'role'] = this.role;
    if (this.workspaceDescription != null) {
      json[r'workspace_description'] = this.workspaceDescription;
    } else {
      json[r'workspace_description'] = null;
    }
      json[r'workspace_id'] = this.workspaceId;
      json[r'workspace_name'] = this.workspaceName;
    return json;
  }

  /// Returns a new [AuthorizedProject] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AuthorizedProject? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "AuthorizedProject[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "AuthorizedProject[id]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "AuthorizedProject[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "AuthorizedProject[name]" has a null value in JSON.');
        assert(json.containsKey(r'role'), 'Required key "AuthorizedProject[role]" is missing from JSON.');
        assert(json[r'role'] != null, 'Required key "AuthorizedProject[role]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_id'), 'Required key "AuthorizedProject[workspace_id]" is missing from JSON.');
        assert(json[r'workspace_id'] != null, 'Required key "AuthorizedProject[workspace_id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_name'), 'Required key "AuthorizedProject[workspace_name]" is missing from JSON.');
        assert(json[r'workspace_name'] != null, 'Required key "AuthorizedProject[workspace_name]" has a null value in JSON.');
        return true;
      }());

      return AuthorizedProject(
        description: mapValueOfType<String>(json, r'description'),
        id: mapValueOfType<String>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        role: mapValueOfType<String>(json, r'role')!,
        workspaceDescription: mapValueOfType<String>(json, r'workspace_description'),
        workspaceId: mapValueOfType<String>(json, r'workspace_id')!,
        workspaceName: mapValueOfType<String>(json, r'workspace_name')!,
      );
    }
    return null;
  }

  static List<AuthorizedProject> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AuthorizedProject>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AuthorizedProject.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AuthorizedProject> mapFromJson(dynamic json) {
    final map = <String, AuthorizedProject>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AuthorizedProject.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AuthorizedProject-objects as value to a dart map
  static Map<String, List<AuthorizedProject>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AuthorizedProject>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AuthorizedProject.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'name',
    'role',
    'workspace_id',
    'workspace_name',
  };
}

