//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class FolderData {
  /// Returns a new [FolderData] instance.
  FolderData({
    required this.name,
    this.parentId,
    this.sortOrder = 0,
  });

  /// 去除首尾空白后保留原有大小写，按 Unicode 默认大小写折叠判重。内部空格和全半角不合并。
  String name;

  String? parentId;

  int sortOrder;

  @override
  bool operator ==(Object other) => identical(this, other) || other is FolderData &&
    other.name == name &&
    other.parentId == parentId &&
    other.sortOrder == sortOrder;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (parentId == null ? 0 : parentId!.hashCode) +
    (sortOrder.hashCode);

  @override
  String toString() => 'FolderData[name=$name, parentId=$parentId, sortOrder=$sortOrder]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
    if (this.parentId != null) {
      json[r'parent_id'] = this.parentId;
    } else {
      json[r'parent_id'] = null;
    }
      json[r'sort_order'] = this.sortOrder;
    return json;
  }

  /// Returns a new [FolderData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static FolderData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "FolderData[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "FolderData[name]" has a null value in JSON.');
        return true;
      }());

      return FolderData(
        name: mapValueOfType<String>(json, r'name')!,
        parentId: mapValueOfType<String>(json, r'parent_id'),
        sortOrder: mapValueOfType<int>(json, r'sort_order') ?? 0,
      );
    }
    return null;
  }

  static List<FolderData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <FolderData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FolderData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, FolderData> mapFromJson(dynamic json) {
    final map = <String, FolderData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = FolderData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of FolderData-objects as value to a dart map
  static Map<String, List<FolderData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<FolderData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = FolderData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}

