//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class TreeMove {
  /// Returns a new [TreeMove] instance.
  TreeMove({
    this.baseRevisionId,
    required this.fromId,
    required this.index,
    required this.parentId,
    required this.projectId,
    this.source_ = const [],
    this.target = const [],
  });

  String? baseRevisionId;

  String? fromId;

  /// Minimum value: 0
  int index;

  String? parentId;

  String projectId;

  List<String> source_;

  List<String> target;

  @override
  bool operator ==(Object other) => identical(this, other) || other is TreeMove &&
    other.baseRevisionId == baseRevisionId &&
    other.fromId == fromId &&
    other.index == index &&
    other.parentId == parentId &&
    other.projectId == projectId &&
    _deepEquality.equals(other.source_, source_) &&
    _deepEquality.equals(other.target, target);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (baseRevisionId == null ? 0 : baseRevisionId!.hashCode) +
    (fromId == null ? 0 : fromId!.hashCode) +
    (index.hashCode) +
    (parentId == null ? 0 : parentId!.hashCode) +
    (projectId.hashCode) +
    (source_.hashCode) +
    (target.hashCode);

  @override
  String toString() => 'TreeMove[baseRevisionId=$baseRevisionId, fromId=$fromId, index=$index, parentId=$parentId, projectId=$projectId, source_=$source_, target=$target]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.baseRevisionId != null) {
      json[r'base_revision_id'] = this.baseRevisionId;
    } else {
      json[r'base_revision_id'] = null;
    }
    if (this.fromId != null) {
      json[r'from_id'] = this.fromId;
    } else {
      json[r'from_id'] = null;
    }
      json[r'index'] = this.index;
    if (this.parentId != null) {
      json[r'parent_id'] = this.parentId;
    } else {
      json[r'parent_id'] = null;
    }
      json[r'project_id'] = this.projectId;
      json[r'source'] = this.source_;
      json[r'target'] = this.target;
    return json;
  }

  /// Returns a new [TreeMove] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static TreeMove? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'from_id'), 'Required key "TreeMove[from_id]" is missing from JSON.');
        assert(json.containsKey(r'index'), 'Required key "TreeMove[index]" is missing from JSON.');
        assert(json[r'index'] != null, 'Required key "TreeMove[index]" has a null value in JSON.');
        assert(json.containsKey(r'parent_id'), 'Required key "TreeMove[parent_id]" is missing from JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "TreeMove[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "TreeMove[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'source'), 'Required key "TreeMove[source]" is missing from JSON.');
        assert(json[r'source'] != null, 'Required key "TreeMove[source]" has a null value in JSON.');
        return true;
      }());

      return TreeMove(
        baseRevisionId: mapValueOfType<String>(json, r'base_revision_id'),
        fromId: mapValueOfType<String>(json, r'from_id'),
        index: mapValueOfType<int>(json, r'index')!,
        parentId: mapValueOfType<String>(json, r'parent_id'),
        projectId: mapValueOfType<String>(json, r'project_id')!,
        source_: json[r'source'] is Iterable
            ? (json[r'source'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        target: json[r'target'] is Iterable
            ? (json[r'target'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<TreeMove> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TreeMove>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TreeMove.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, TreeMove> mapFromJson(dynamic json) {
    final map = <String, TreeMove>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = TreeMove.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of TreeMove-objects as value to a dart map
  static Map<String, List<TreeMove>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<TreeMove>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = TreeMove.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'from_id',
    'index',
    'parent_id',
    'project_id',
    'source',
  };
}

