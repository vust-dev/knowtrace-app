//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DraftMeta {
  /// Returns a new [DraftMeta] instance.
  DraftMeta({
    required this.id,
    required this.updatedAt,
    required this.version,
  });

  String id;

  String updatedAt;

  /// Minimum value: 1
  int version;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DraftMeta &&
    other.id == id &&
    other.updatedAt == updatedAt &&
    other.version == version;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (updatedAt.hashCode) +
    (version.hashCode);

  @override
  String toString() => 'DraftMeta[id=$id, updatedAt=$updatedAt, version=$version]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'updated_at'] = this.updatedAt;
      json[r'version'] = this.version;
    return json;
  }

  /// Returns a new [DraftMeta] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DraftMeta? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "DraftMeta[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "DraftMeta[id]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "DraftMeta[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "DraftMeta[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'version'), 'Required key "DraftMeta[version]" is missing from JSON.');
        assert(json[r'version'] != null, 'Required key "DraftMeta[version]" has a null value in JSON.');
        return true;
      }());

      return DraftMeta(
        id: mapValueOfType<String>(json, r'id')!,
        updatedAt: mapValueOfType<String>(json, r'updated_at')!,
        version: mapValueOfType<int>(json, r'version')!,
      );
    }
    return null;
  }

  static List<DraftMeta> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DraftMeta>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DraftMeta.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DraftMeta> mapFromJson(dynamic json) {
    final map = <String, DraftMeta>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DraftMeta.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DraftMeta-objects as value to a dart map
  static Map<String, List<DraftMeta>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<DraftMeta>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DraftMeta.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'updated_at',
    'version',
  };
}

