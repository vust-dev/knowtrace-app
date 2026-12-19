//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ShareAuditContext {
  /// Returns a new [ShareAuditContext] instance.
  ShareAuditContext({
    required this.project,
    required this.revisionNumber,
    required this.title,
    required this.workspace,
  });

  String project;

  int revisionNumber;

  String title;

  String workspace;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ShareAuditContext &&
    other.project == project &&
    other.revisionNumber == revisionNumber &&
    other.title == title &&
    other.workspace == workspace;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (project.hashCode) +
    (revisionNumber.hashCode) +
    (title.hashCode) +
    (workspace.hashCode);

  @override
  String toString() => 'ShareAuditContext[project=$project, revisionNumber=$revisionNumber, title=$title, workspace=$workspace]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'project'] = this.project;
      json[r'revision_number'] = this.revisionNumber;
      json[r'title'] = this.title;
      json[r'workspace'] = this.workspace;
    return json;
  }

  /// Returns a new [ShareAuditContext] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ShareAuditContext? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'project'), 'Required key "ShareAuditContext[project]" is missing from JSON.');
        assert(json[r'project'] != null, 'Required key "ShareAuditContext[project]" has a null value in JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "ShareAuditContext[revision_number]" is missing from JSON.');
        assert(json[r'revision_number'] != null, 'Required key "ShareAuditContext[revision_number]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "ShareAuditContext[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "ShareAuditContext[title]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "ShareAuditContext[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "ShareAuditContext[workspace]" has a null value in JSON.');
        return true;
      }());

      return ShareAuditContext(
        project: mapValueOfType<String>(json, r'project')!,
        revisionNumber: mapValueOfType<int>(json, r'revision_number')!,
        title: mapValueOfType<String>(json, r'title')!,
        workspace: mapValueOfType<String>(json, r'workspace')!,
      );
    }
    return null;
  }

  static List<ShareAuditContext> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ShareAuditContext>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ShareAuditContext.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ShareAuditContext> mapFromJson(dynamic json) {
    final map = <String, ShareAuditContext>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ShareAuditContext.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ShareAuditContext-objects as value to a dart map
  static Map<String, List<ShareAuditContext>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ShareAuditContext>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ShareAuditContext.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'project',
    'revision_number',
    'title',
    'workspace',
  };
}

