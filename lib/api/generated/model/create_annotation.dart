//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CreateAnnotation {
  /// Returns a new [CreateAnnotation] instance.
  CreateAnnotation({
    this.anchorFormat,
    required this.content,
    this.id,
    this.operationId,
    this.quote,
    required this.revisionId,
    this.startOffset,
  });

  CreateAnnotationAnchorFormatEnum? anchorFormat;

  String content;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// 同一账号同一操作的重试使用同一 UUID，保留 90 天。
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? operationId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? quote;

  String revisionId;

  /// Minimum value: 0
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? startOffset;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreateAnnotation &&
    other.anchorFormat == anchorFormat &&
    other.content == content &&
    other.id == id &&
    other.operationId == operationId &&
    other.quote == quote &&
    other.revisionId == revisionId &&
    other.startOffset == startOffset;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (anchorFormat == null ? 0 : anchorFormat!.hashCode) +
    (content.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (operationId == null ? 0 : operationId!.hashCode) +
    (quote == null ? 0 : quote!.hashCode) +
    (revisionId.hashCode) +
    (startOffset == null ? 0 : startOffset!.hashCode);

  @override
  String toString() => 'CreateAnnotation[anchorFormat=$anchorFormat, content=$content, id=$id, operationId=$operationId, quote=$quote, revisionId=$revisionId, startOffset=$startOffset]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.anchorFormat != null) {
      json[r'anchor_format'] = this.anchorFormat;
    } else {
      json[r'anchor_format'] = null;
    }
      json[r'content'] = this.content;
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.operationId != null) {
      json[r'operation_id'] = this.operationId;
    } else {
      json[r'operation_id'] = null;
    }
    if (this.quote != null) {
      json[r'quote'] = this.quote;
    } else {
      json[r'quote'] = null;
    }
      json[r'revision_id'] = this.revisionId;
    if (this.startOffset != null) {
      json[r'start_offset'] = this.startOffset;
    } else {
      json[r'start_offset'] = null;
    }
    return json;
  }

  /// Returns a new [CreateAnnotation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreateAnnotation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'content'), 'Required key "CreateAnnotation[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "CreateAnnotation[content]" has a null value in JSON.');
        assert(json.containsKey(r'revision_id'), 'Required key "CreateAnnotation[revision_id]" is missing from JSON.');
        assert(json[r'revision_id'] != null, 'Required key "CreateAnnotation[revision_id]" has a null value in JSON.');
        return true;
      }());

      return CreateAnnotation(
        anchorFormat: CreateAnnotationAnchorFormatEnum.fromJson(json[r'anchor_format']),
        content: mapValueOfType<String>(json, r'content')!,
        id: mapValueOfType<String>(json, r'id'),
        operationId: mapValueOfType<String>(json, r'operation_id'),
        quote: mapValueOfType<String>(json, r'quote'),
        revisionId: mapValueOfType<String>(json, r'revision_id')!,
        startOffset: mapValueOfType<int>(json, r'start_offset'),
      );
    }
    return null;
  }

  static List<CreateAnnotation> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateAnnotation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateAnnotation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreateAnnotation> mapFromJson(dynamic json) {
    final map = <String, CreateAnnotation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreateAnnotation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreateAnnotation-objects as value to a dart map
  static Map<String, List<CreateAnnotation>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreateAnnotation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreateAnnotation.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'content',
    'revision_id',
  };
}


class CreateAnnotationAnchorFormatEnum {
  /// Instantiate a new enum with the provided [value].
  const CreateAnnotationAnchorFormatEnum._(this.value);

  /// The underlying value of this enum member.
  final int value;

  @override
  String toString() => value.toString();

  int toJson() => value;

  static const number1 = CreateAnnotationAnchorFormatEnum._(1);

  /// List of all possible values in this [enum][CreateAnnotationAnchorFormatEnum].
  static const values = <CreateAnnotationAnchorFormatEnum>[
    number1,
  ];

  static CreateAnnotationAnchorFormatEnum? fromJson(dynamic value) => CreateAnnotationAnchorFormatEnumTypeTransformer().decode(value);

  static List<CreateAnnotationAnchorFormatEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateAnnotationAnchorFormatEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateAnnotationAnchorFormatEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CreateAnnotationAnchorFormatEnum] to int,
/// and [decode] dynamic data back to [CreateAnnotationAnchorFormatEnum].
class CreateAnnotationAnchorFormatEnumTypeTransformer {
  factory CreateAnnotationAnchorFormatEnumTypeTransformer() => _instance ??= const CreateAnnotationAnchorFormatEnumTypeTransformer._();

  const CreateAnnotationAnchorFormatEnumTypeTransformer._();

  int encode(CreateAnnotationAnchorFormatEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a CreateAnnotationAnchorFormatEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CreateAnnotationAnchorFormatEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case 1: return CreateAnnotationAnchorFormatEnum.number1;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [CreateAnnotationAnchorFormatEnumTypeTransformer] instance.
  static CreateAnnotationAnchorFormatEnumTypeTransformer? _instance;
}


