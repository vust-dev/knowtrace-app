//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AnnotationChange {
  /// Returns a new [AnnotationChange] instance.
  AnnotationChange({
    this.annotation,
    required this.id,
    required this.kind,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  PersonalAnnotation? annotation;

  String id;

  AnnotationChangeKindEnum kind;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AnnotationChange &&
    other.annotation == annotation &&
    other.id == id &&
    other.kind == kind;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (annotation == null ? 0 : annotation!.hashCode) +
    (id.hashCode) +
    (kind.hashCode);

  @override
  String toString() => 'AnnotationChange[annotation=$annotation, id=$id, kind=$kind]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.annotation != null) {
      json[r'annotation'] = this.annotation;
    } else {
      json[r'annotation'] = null;
    }
      json[r'id'] = this.id;
      json[r'kind'] = this.kind;
    return json;
  }

  /// Returns a new [AnnotationChange] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AnnotationChange? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "AnnotationChange[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "AnnotationChange[id]" has a null value in JSON.');
        assert(json.containsKey(r'kind'), 'Required key "AnnotationChange[kind]" is missing from JSON.');
        assert(json[r'kind'] != null, 'Required key "AnnotationChange[kind]" has a null value in JSON.');
        return true;
      }());

      return AnnotationChange(
        annotation: PersonalAnnotation.fromJson(json[r'annotation']),
        id: mapValueOfType<String>(json, r'id')!,
        kind: AnnotationChangeKindEnum.fromJson(json[r'kind'])!,
      );
    }
    return null;
  }

  static List<AnnotationChange> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AnnotationChange>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AnnotationChange.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AnnotationChange> mapFromJson(dynamic json) {
    final map = <String, AnnotationChange>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AnnotationChange.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AnnotationChange-objects as value to a dart map
  static Map<String, List<AnnotationChange>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AnnotationChange>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AnnotationChange.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'kind',
  };
}


class AnnotationChangeKindEnum {
  /// Instantiate a new enum with the provided [value].
  const AnnotationChangeKindEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const upsert = AnnotationChangeKindEnum._(r'upsert');
  static const delete = AnnotationChangeKindEnum._(r'delete');

  /// List of all possible values in this [enum][AnnotationChangeKindEnum].
  static const values = <AnnotationChangeKindEnum>[
    upsert,
    delete,
  ];

  static AnnotationChangeKindEnum? fromJson(dynamic value) => AnnotationChangeKindEnumTypeTransformer().decode(value);

  static List<AnnotationChangeKindEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AnnotationChangeKindEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AnnotationChangeKindEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AnnotationChangeKindEnum] to String,
/// and [decode] dynamic data back to [AnnotationChangeKindEnum].
class AnnotationChangeKindEnumTypeTransformer {
  factory AnnotationChangeKindEnumTypeTransformer() => _instance ??= const AnnotationChangeKindEnumTypeTransformer._();

  const AnnotationChangeKindEnumTypeTransformer._();

  String encode(AnnotationChangeKindEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a AnnotationChangeKindEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AnnotationChangeKindEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'upsert': return AnnotationChangeKindEnum.upsert;
        case r'delete': return AnnotationChangeKindEnum.delete;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AnnotationChangeKindEnumTypeTransformer] instance.
  static AnnotationChangeKindEnumTypeTransformer? _instance;
}


