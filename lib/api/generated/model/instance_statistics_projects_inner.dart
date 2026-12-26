//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class InstanceStatisticsProjectsInner {
  /// Returns a new [InstanceStatisticsProjectsInner] instance.
  InstanceStatisticsProjectsInner({
    required this.articles,
    required this.attachments,
    required this.deletedAt,
    required this.id,
    required this.originalBytes,
    required this.project,
    required this.revisions,
    required this.workspace,
  });

  /// Minimum value: 0
  int articles;

  /// Minimum value: 0
  int attachments;

  String? deletedAt;

  String id;

  /// Minimum value: 0
  int originalBytes;

  String project;

  /// Minimum value: 0
  int revisions;

  String workspace;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InstanceStatisticsProjectsInner &&
    other.articles == articles &&
    other.attachments == attachments &&
    other.deletedAt == deletedAt &&
    other.id == id &&
    other.originalBytes == originalBytes &&
    other.project == project &&
    other.revisions == revisions &&
    other.workspace == workspace;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (articles.hashCode) +
    (attachments.hashCode) +
    (deletedAt == null ? 0 : deletedAt!.hashCode) +
    (id.hashCode) +
    (originalBytes.hashCode) +
    (project.hashCode) +
    (revisions.hashCode) +
    (workspace.hashCode);

  @override
  String toString() => 'InstanceStatisticsProjectsInner[articles=$articles, attachments=$attachments, deletedAt=$deletedAt, id=$id, originalBytes=$originalBytes, project=$project, revisions=$revisions, workspace=$workspace]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'articles'] = this.articles;
      json[r'attachments'] = this.attachments;
    if (this.deletedAt != null) {
      json[r'deleted_at'] = this.deletedAt;
    } else {
      json[r'deleted_at'] = null;
    }
      json[r'id'] = this.id;
      json[r'original_bytes'] = this.originalBytes;
      json[r'project'] = this.project;
      json[r'revisions'] = this.revisions;
      json[r'workspace'] = this.workspace;
    return json;
  }

  /// Returns a new [InstanceStatisticsProjectsInner] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InstanceStatisticsProjectsInner? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'articles'), 'Required key "InstanceStatisticsProjectsInner[articles]" is missing from JSON.');
        assert(json[r'articles'] != null, 'Required key "InstanceStatisticsProjectsInner[articles]" has a null value in JSON.');
        assert(json.containsKey(r'attachments'), 'Required key "InstanceStatisticsProjectsInner[attachments]" is missing from JSON.');
        assert(json[r'attachments'] != null, 'Required key "InstanceStatisticsProjectsInner[attachments]" has a null value in JSON.');
        assert(json.containsKey(r'deleted_at'), 'Required key "InstanceStatisticsProjectsInner[deleted_at]" is missing from JSON.');
        assert(json.containsKey(r'id'), 'Required key "InstanceStatisticsProjectsInner[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "InstanceStatisticsProjectsInner[id]" has a null value in JSON.');
        assert(json.containsKey(r'original_bytes'), 'Required key "InstanceStatisticsProjectsInner[original_bytes]" is missing from JSON.');
        assert(json[r'original_bytes'] != null, 'Required key "InstanceStatisticsProjectsInner[original_bytes]" has a null value in JSON.');
        assert(json.containsKey(r'project'), 'Required key "InstanceStatisticsProjectsInner[project]" is missing from JSON.');
        assert(json[r'project'] != null, 'Required key "InstanceStatisticsProjectsInner[project]" has a null value in JSON.');
        assert(json.containsKey(r'revisions'), 'Required key "InstanceStatisticsProjectsInner[revisions]" is missing from JSON.');
        assert(json[r'revisions'] != null, 'Required key "InstanceStatisticsProjectsInner[revisions]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "InstanceStatisticsProjectsInner[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "InstanceStatisticsProjectsInner[workspace]" has a null value in JSON.');
        return true;
      }());

      return InstanceStatisticsProjectsInner(
        articles: mapValueOfType<int>(json, r'articles')!,
        attachments: mapValueOfType<int>(json, r'attachments')!,
        deletedAt: mapValueOfType<String>(json, r'deleted_at'),
        id: mapValueOfType<String>(json, r'id')!,
        originalBytes: mapValueOfType<int>(json, r'original_bytes')!,
        project: mapValueOfType<String>(json, r'project')!,
        revisions: mapValueOfType<int>(json, r'revisions')!,
        workspace: mapValueOfType<String>(json, r'workspace')!,
      );
    }
    return null;
  }

  static List<InstanceStatisticsProjectsInner> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InstanceStatisticsProjectsInner>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InstanceStatisticsProjectsInner.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InstanceStatisticsProjectsInner> mapFromJson(dynamic json) {
    final map = <String, InstanceStatisticsProjectsInner>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InstanceStatisticsProjectsInner.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InstanceStatisticsProjectsInner-objects as value to a dart map
  static Map<String, List<InstanceStatisticsProjectsInner>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InstanceStatisticsProjectsInner>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InstanceStatisticsProjectsInner.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'articles',
    'attachments',
    'deleted_at',
    'id',
    'original_bytes',
    'project',
    'revisions',
    'workspace',
  };
}

