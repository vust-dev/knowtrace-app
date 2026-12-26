//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class IdentityApiV1TokensCurrentGet200Response {
  /// Returns a new [IdentityApiV1TokensCurrentGet200Response] instance.
  IdentityApiV1TokensCurrentGet200Response({
    required this.expiresAt,
    this.projects = const [],
    this.scopes = const [],
    required this.username,
    this.workspaces = const [],
  });

  DateTime? expiresAt;

  List<AuthorizedProject> projects;

  List<TokenScope> scopes;

  String? username;

  /// 允许创建项目的工作空间，仅含名称和 ID。
  List<IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner> workspaces;

  @override
  bool operator ==(Object other) => identical(this, other) || other is IdentityApiV1TokensCurrentGet200Response &&
    other.expiresAt == expiresAt &&
    _deepEquality.equals(other.projects, projects) &&
    _deepEquality.equals(other.scopes, scopes) &&
    other.username == username &&
    _deepEquality.equals(other.workspaces, workspaces);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (projects.hashCode) +
    (scopes.hashCode) +
    (username == null ? 0 : username!.hashCode) +
    (workspaces.hashCode);

  @override
  String toString() => 'IdentityApiV1TokensCurrentGet200Response[expiresAt=$expiresAt, projects=$projects, scopes=$scopes, username=$username, workspaces=$workspaces]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.expiresAt != null) {
      json[r'expires_at'] = this.expiresAt!.toUtc().toIso8601String();
    } else {
      json[r'expires_at'] = null;
    }
      json[r'projects'] = this.projects;
      json[r'scopes'] = this.scopes;
    if (this.username != null) {
      json[r'username'] = this.username;
    } else {
      json[r'username'] = null;
    }
      json[r'workspaces'] = this.workspaces;
    return json;
  }

  /// Returns a new [IdentityApiV1TokensCurrentGet200Response] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static IdentityApiV1TokensCurrentGet200Response? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'expires_at'), 'Required key "IdentityApiV1TokensCurrentGet200Response[expires_at]" is missing from JSON.');
        assert(json.containsKey(r'projects'), 'Required key "IdentityApiV1TokensCurrentGet200Response[projects]" is missing from JSON.');
        assert(json[r'projects'] != null, 'Required key "IdentityApiV1TokensCurrentGet200Response[projects]" has a null value in JSON.');
        assert(json.containsKey(r'scopes'), 'Required key "IdentityApiV1TokensCurrentGet200Response[scopes]" is missing from JSON.');
        assert(json[r'scopes'] != null, 'Required key "IdentityApiV1TokensCurrentGet200Response[scopes]" has a null value in JSON.');
        assert(json.containsKey(r'username'), 'Required key "IdentityApiV1TokensCurrentGet200Response[username]" is missing from JSON.');
        assert(json.containsKey(r'workspaces'), 'Required key "IdentityApiV1TokensCurrentGet200Response[workspaces]" is missing from JSON.');
        assert(json[r'workspaces'] != null, 'Required key "IdentityApiV1TokensCurrentGet200Response[workspaces]" has a null value in JSON.');
        return true;
      }());

      return IdentityApiV1TokensCurrentGet200Response(
        expiresAt: mapDateTime(json, r'expires_at', r''),
        projects: AuthorizedProject.listFromJson(json[r'projects']),
        scopes: TokenScope.listFromJson(json[r'scopes']),
        username: mapValueOfType<String>(json, r'username'),
        workspaces: IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner.listFromJson(json[r'workspaces']),
      );
    }
    return null;
  }

  static List<IdentityApiV1TokensCurrentGet200Response> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <IdentityApiV1TokensCurrentGet200Response>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = IdentityApiV1TokensCurrentGet200Response.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, IdentityApiV1TokensCurrentGet200Response> mapFromJson(dynamic json) {
    final map = <String, IdentityApiV1TokensCurrentGet200Response>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = IdentityApiV1TokensCurrentGet200Response.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of IdentityApiV1TokensCurrentGet200Response-objects as value to a dart map
  static Map<String, List<IdentityApiV1TokensCurrentGet200Response>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<IdentityApiV1TokensCurrentGet200Response>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = IdentityApiV1TokensCurrentGet200Response.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'expires_at',
    'projects',
    'scopes',
    'username',
    'workspaces',
  };
}

