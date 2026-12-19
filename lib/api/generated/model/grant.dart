//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Grant {
  /// Returns a new [Grant] instance.
  Grant({
    this.accessWorkspaceIds = const [],
    this.expiresAt,
    required this.name,
    this.projectIds = const [],
    this.scopes = const [],
    this.workspaceIds = const [],
  });

  List<String> accessWorkspaceIds;

  DateTime? expiresAt;

  String name;

  List<String> projectIds;

  List<TokenScope> scopes;

  List<String> workspaceIds;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Grant &&
    _deepEquality.equals(other.accessWorkspaceIds, accessWorkspaceIds) &&
    other.expiresAt == expiresAt &&
    other.name == name &&
    _deepEquality.equals(other.projectIds, projectIds) &&
    _deepEquality.equals(other.scopes, scopes) &&
    _deepEquality.equals(other.workspaceIds, workspaceIds);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (accessWorkspaceIds.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (name.hashCode) +
    (projectIds.hashCode) +
    (scopes.hashCode) +
    (workspaceIds.hashCode);

  @override
  String toString() => 'Grant[accessWorkspaceIds=$accessWorkspaceIds, expiresAt=$expiresAt, name=$name, projectIds=$projectIds, scopes=$scopes, workspaceIds=$workspaceIds]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'access_workspace_ids'] = this.accessWorkspaceIds;
    if (this.expiresAt != null) {
      json[r'expires_at'] = this.expiresAt!.toUtc().toIso8601String();
    } else {
      json[r'expires_at'] = null;
    }
      json[r'name'] = this.name;
      json[r'project_ids'] = this.projectIds;
      json[r'scopes'] = this.scopes;
      json[r'workspace_ids'] = this.workspaceIds;
    return json;
  }

  /// Returns a new [Grant] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Grant? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "Grant[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "Grant[name]" has a null value in JSON.');
        return true;
      }());

      return Grant(
        accessWorkspaceIds: json[r'access_workspace_ids'] is Iterable
            ? (json[r'access_workspace_ids'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        expiresAt: mapDateTime(json, r'expires_at', r''),
        name: mapValueOfType<String>(json, r'name')!,
        projectIds: json[r'project_ids'] is Iterable
            ? (json[r'project_ids'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        scopes: TokenScope.listFromJson(json[r'scopes']),
        workspaceIds: json[r'workspace_ids'] is Iterable
            ? (json[r'workspace_ids'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<Grant> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Grant>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Grant.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Grant> mapFromJson(dynamic json) {
    final map = <String, Grant>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Grant.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Grant-objects as value to a dart map
  static Map<String, List<Grant>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Grant>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Grant.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}

