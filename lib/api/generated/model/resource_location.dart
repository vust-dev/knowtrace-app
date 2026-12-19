//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ResourceLocation {
  /// Returns a new [ResourceLocation] instance.
  ResourceLocation({
    required this.pid,
    required this.wid,
  });

  String pid;

  String wid;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ResourceLocation &&
    other.pid == pid &&
    other.wid == wid;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (pid.hashCode) +
    (wid.hashCode);

  @override
  String toString() => 'ResourceLocation[pid=$pid, wid=$wid]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'pid'] = this.pid;
      json[r'wid'] = this.wid;
    return json;
  }

  /// Returns a new [ResourceLocation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ResourceLocation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'pid'), 'Required key "ResourceLocation[pid]" is missing from JSON.');
        assert(json[r'pid'] != null, 'Required key "ResourceLocation[pid]" has a null value in JSON.');
        assert(json.containsKey(r'wid'), 'Required key "ResourceLocation[wid]" is missing from JSON.');
        assert(json[r'wid'] != null, 'Required key "ResourceLocation[wid]" has a null value in JSON.');
        return true;
      }());

      return ResourceLocation(
        pid: mapValueOfType<String>(json, r'pid')!,
        wid: mapValueOfType<String>(json, r'wid')!,
      );
    }
    return null;
  }

  static List<ResourceLocation> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ResourceLocation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ResourceLocation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ResourceLocation> mapFromJson(dynamic json) {
    final map = <String, ResourceLocation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ResourceLocation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ResourceLocation-objects as value to a dart map
  static Map<String, List<ResourceLocation>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ResourceLocation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ResourceLocation.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'pid',
    'wid',
  };
}

