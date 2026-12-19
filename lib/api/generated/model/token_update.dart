//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class TokenUpdate {
  /// Returns a new [TokenUpdate] instance.
  TokenUpdate({
    this.accessWorkspaceIds = const [],
    required this.name,
    this.projectIds = const [],
    this.scopes = const [],
    required this.version,
    this.workspaceIds = const [],
  });

  List<String> accessWorkspaceIds;

  String name;

  List<String> projectIds;

  List<TokenScope> scopes;

  /// Minimum value: 1
  int version;

  List<String> workspaceIds;

  @override
  bool operator ==(Object other) => identical(this, other) || other is TokenUpdate &&
    _deepEquality.equals(other.accessWorkspaceIds, accessWorkspaceIds) &&
    other.name == name &&
    _deepEquality.equals(other.projectIds, projectIds) &&
    _deepEquality.equals(other.scopes, scopes) &&
    other.version == version &&
    _deepEquality.equals(other.workspaceIds, workspaceIds);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (accessWorkspaceIds.hashCode) +
    (name.hashCode) +
    (projectIds.hashCode) +
    (scopes.hashCode) +
    (version.hashCode) +
    (workspaceIds.hashCode);

  @override
  String toString() => 'TokenUpdate[accessWorkspaceIds=$accessWorkspaceIds, name=$name, projectIds=$projectIds, scopes=$scopes, version=$version, workspaceIds=$workspaceIds]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'access_workspace_ids'] = this.accessWorkspaceIds;
      json[r'name'] = this.name;
      json[r'project_ids'] = this.projectIds;
      json[r'scopes'] = this.scopes;
      json[r'version'] = this.version;
      json[r'workspace_ids'] = this.workspaceIds;
    return json;
  }

  /// Returns a new [TokenUpdate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static TokenUpdate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'access_workspace_ids'), 'Required key "TokenUpdate[access_workspace_ids]" is missing from JSON.');
        assert(json[r'access_workspace_ids'] != null, 'Required key "TokenUpdate[access_workspace_ids]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "TokenUpdate[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "TokenUpdate[name]" has a null value in JSON.');
        assert(json.containsKey(r'project_ids'), 'Required key "TokenUpdate[project_ids]" is missing from JSON.');
        assert(json[r'project_ids'] != null, 'Required key "TokenUpdate[project_ids]" has a null value in JSON.');
        assert(json.containsKey(r'scopes'), 'Required key "TokenUpdate[scopes]" is missing from JSON.');
        assert(json[r'scopes'] != null, 'Required key "TokenUpdate[scopes]" has a null value in JSON.');
        assert(json.containsKey(r'version'), 'Required key "TokenUpdate[version]" is missing from JSON.');
        assert(json[r'version'] != null, 'Required key "TokenUpdate[version]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_ids'), 'Required key "TokenUpdate[workspace_ids]" is missing from JSON.');
        assert(json[r'workspace_ids'] != null, 'Required key "TokenUpdate[workspace_ids]" has a null value in JSON.');
        return true;
      }());

      return TokenUpdate(
        accessWorkspaceIds: json[r'access_workspace_ids'] is Iterable
            ? (json[r'access_workspace_ids'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        name: mapValueOfType<String>(json, r'name')!,
        projectIds: json[r'project_ids'] is Iterable
            ? (json[r'project_ids'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        scopes: TokenScope.listFromJson(json[r'scopes']),
        version: mapValueOfType<int>(json, r'version')!,
        workspaceIds: json[r'workspace_ids'] is Iterable
            ? (json[r'workspace_ids'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<TokenUpdate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TokenUpdate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TokenUpdate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, TokenUpdate> mapFromJson(dynamic json) {
    final map = <String, TokenUpdate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = TokenUpdate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of TokenUpdate-objects as value to a dart map
  static Map<String, List<TokenUpdate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<TokenUpdate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = TokenUpdate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'access_workspace_ids',
    'name',
    'project_ids',
    'scopes',
    'version',
    'workspace_ids',
  };
}

