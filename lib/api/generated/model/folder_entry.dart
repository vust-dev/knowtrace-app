//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class FolderEntry {
  /// Returns a new [FolderEntry] instance.
  FolderEntry({
    required this.createdAt,
    required this.id,
    required this.name,
    required this.parentId,
    required this.projectId,
    required this.sortOrder,
  });

  String createdAt;

  String id;

  String name;

  String? parentId;

  String projectId;

  int sortOrder;

  @override
  bool operator ==(Object other) => identical(this, other) || other is FolderEntry &&
    other.createdAt == createdAt &&
    other.id == id &&
    other.name == name &&
    other.parentId == parentId &&
    other.projectId == projectId &&
    other.sortOrder == sortOrder;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt.hashCode) +
    (id.hashCode) +
    (name.hashCode) +
    (parentId == null ? 0 : parentId!.hashCode) +
    (projectId.hashCode) +
    (sortOrder.hashCode);

  @override
  String toString() => 'FolderEntry[createdAt=$createdAt, id=$id, name=$name, parentId=$parentId, projectId=$projectId, sortOrder=$sortOrder]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'created_at'] = this.createdAt;
      json[r'id'] = this.id;
      json[r'name'] = this.name;
    if (this.parentId != null) {
      json[r'parent_id'] = this.parentId;
    } else {
      json[r'parent_id'] = null;
    }
      json[r'project_id'] = this.projectId;
      json[r'sort_order'] = this.sortOrder;
    return json;
  }

  /// Returns a new [FolderEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static FolderEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'created_at'), 'Required key "FolderEntry[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "FolderEntry[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "FolderEntry[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "FolderEntry[id]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "FolderEntry[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "FolderEntry[name]" has a null value in JSON.');
        assert(json.containsKey(r'parent_id'), 'Required key "FolderEntry[parent_id]" is missing from JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "FolderEntry[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "FolderEntry[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'sort_order'), 'Required key "FolderEntry[sort_order]" is missing from JSON.');
        assert(json[r'sort_order'] != null, 'Required key "FolderEntry[sort_order]" has a null value in JSON.');
        return true;
      }());

      return FolderEntry(
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        id: mapValueOfType<String>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        parentId: mapValueOfType<String>(json, r'parent_id'),
        projectId: mapValueOfType<String>(json, r'project_id')!,
        sortOrder: mapValueOfType<int>(json, r'sort_order')!,
      );
    }
    return null;
  }

  static List<FolderEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <FolderEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FolderEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, FolderEntry> mapFromJson(dynamic json) {
    final map = <String, FolderEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = FolderEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of FolderEntry-objects as value to a dart map
  static Map<String, List<FolderEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<FolderEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = FolderEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'created_at',
    'id',
    'name',
    'parent_id',
    'project_id',
    'sort_order',
  };
}

