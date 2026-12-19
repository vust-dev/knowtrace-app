//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DeleteAnnotation {
  /// Returns a new [DeleteAnnotation] instance.
  DeleteAnnotation({
    this.operationId,
    required this.version,
  });

  /// 同一账号同一操作的重试使用同一 UUID，保留 90 天。
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? operationId;

  /// Minimum value: 1
  int version;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DeleteAnnotation &&
    other.operationId == operationId &&
    other.version == version;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (operationId == null ? 0 : operationId!.hashCode) +
    (version.hashCode);

  @override
  String toString() => 'DeleteAnnotation[operationId=$operationId, version=$version]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.operationId != null) {
      json[r'operation_id'] = this.operationId;
    } else {
      json[r'operation_id'] = null;
    }
      json[r'version'] = this.version;
    return json;
  }

  /// Returns a new [DeleteAnnotation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DeleteAnnotation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'version'), 'Required key "DeleteAnnotation[version]" is missing from JSON.');
        assert(json[r'version'] != null, 'Required key "DeleteAnnotation[version]" has a null value in JSON.');
        return true;
      }());

      return DeleteAnnotation(
        operationId: mapValueOfType<String>(json, r'operation_id'),
        version: mapValueOfType<int>(json, r'version')!,
      );
    }
    return null;
  }

  static List<DeleteAnnotation> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DeleteAnnotation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DeleteAnnotation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DeleteAnnotation> mapFromJson(dynamic json) {
    final map = <String, DeleteAnnotation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DeleteAnnotation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DeleteAnnotation-objects as value to a dart map
  static Map<String, List<DeleteAnnotation>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<DeleteAnnotation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DeleteAnnotation.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'version',
  };
}

