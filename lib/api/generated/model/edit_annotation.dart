//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EditAnnotation {
  /// Returns a new [EditAnnotation] instance.
  EditAnnotation({
    this.content,
    this.operationId,
    this.status,
    required this.version,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? content;

  /// 同一账号同一操作的重试使用同一 UUID，保留 90 天。
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? operationId;

  EditAnnotationStatusEnum? status;

  /// Minimum value: 1
  int version;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EditAnnotation &&
    other.content == content &&
    other.operationId == operationId &&
    other.status == status &&
    other.version == version;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (content == null ? 0 : content!.hashCode) +
    (operationId == null ? 0 : operationId!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (version.hashCode);

  @override
  String toString() => 'EditAnnotation[content=$content, operationId=$operationId, status=$status, version=$version]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.content != null) {
      json[r'content'] = this.content;
    } else {
      json[r'content'] = null;
    }
    if (this.operationId != null) {
      json[r'operation_id'] = this.operationId;
    } else {
      json[r'operation_id'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
      json[r'version'] = this.version;
    return json;
  }

  /// Returns a new [EditAnnotation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditAnnotation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'version'), 'Required key "EditAnnotation[version]" is missing from JSON.');
        assert(json[r'version'] != null, 'Required key "EditAnnotation[version]" has a null value in JSON.');
        return true;
      }());

      return EditAnnotation(
        content: mapValueOfType<String>(json, r'content'),
        operationId: mapValueOfType<String>(json, r'operation_id'),
        status: EditAnnotationStatusEnum.fromJson(json[r'status']),
        version: mapValueOfType<int>(json, r'version')!,
      );
    }
    return null;
  }

  static List<EditAnnotation> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EditAnnotation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditAnnotation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditAnnotation> mapFromJson(dynamic json) {
    final map = <String, EditAnnotation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditAnnotation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditAnnotation-objects as value to a dart map
  static Map<String, List<EditAnnotation>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EditAnnotation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditAnnotation.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'version',
  };
}


class EditAnnotationStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const EditAnnotationStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const pending = EditAnnotationStatusEnum._(r'pending');
  static const resolved = EditAnnotationStatusEnum._(r'resolved');

  /// List of all possible values in this [enum][EditAnnotationStatusEnum].
  static const values = <EditAnnotationStatusEnum>[
    pending,
    resolved,
  ];

  static EditAnnotationStatusEnum? fromJson(dynamic value) => EditAnnotationStatusEnumTypeTransformer().decode(value);

  static List<EditAnnotationStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EditAnnotationStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditAnnotationStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EditAnnotationStatusEnum] to String,
/// and [decode] dynamic data back to [EditAnnotationStatusEnum].
class EditAnnotationStatusEnumTypeTransformer {
  factory EditAnnotationStatusEnumTypeTransformer() => _instance ??= const EditAnnotationStatusEnumTypeTransformer._();

  const EditAnnotationStatusEnumTypeTransformer._();

  String encode(EditAnnotationStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EditAnnotationStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EditAnnotationStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'pending': return EditAnnotationStatusEnum.pending;
        case r'resolved': return EditAnnotationStatusEnum.resolved;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EditAnnotationStatusEnumTypeTransformer] instance.
  static EditAnnotationStatusEnumTypeTransformer? _instance;
}


