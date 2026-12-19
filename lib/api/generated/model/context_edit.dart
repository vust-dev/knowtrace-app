//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ContextEdit {
  /// Returns a new [ContextEdit] instance.
  ContextEdit({
    required this.baseRevisionId,
    required this.baseVersion,
    this.enabled,
    this.review,
    this.sortOrder,
    this.strategy,
    this.summary,
  });

  String baseRevisionId;

  /// Minimum value: 0
  int baseVersion;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? review;

  /// Minimum value: 0
  /// Maximum value: 999999
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? sortOrder;

  ContextEditStrategyEnum? strategy;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? summary;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ContextEdit &&
    other.baseRevisionId == baseRevisionId &&
    other.baseVersion == baseVersion &&
    other.enabled == enabled &&
    other.review == review &&
    other.sortOrder == sortOrder &&
    other.strategy == strategy &&
    other.summary == summary;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (baseRevisionId.hashCode) +
    (baseVersion.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (review == null ? 0 : review!.hashCode) +
    (sortOrder == null ? 0 : sortOrder!.hashCode) +
    (strategy == null ? 0 : strategy!.hashCode) +
    (summary == null ? 0 : summary!.hashCode);

  @override
  String toString() => 'ContextEdit[baseRevisionId=$baseRevisionId, baseVersion=$baseVersion, enabled=$enabled, review=$review, sortOrder=$sortOrder, strategy=$strategy, summary=$summary]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'base_revision_id'] = this.baseRevisionId;
      json[r'base_version'] = this.baseVersion;
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    if (this.review != null) {
      json[r'review'] = this.review;
    } else {
      json[r'review'] = null;
    }
    if (this.sortOrder != null) {
      json[r'sort_order'] = this.sortOrder;
    } else {
      json[r'sort_order'] = null;
    }
    if (this.strategy != null) {
      json[r'strategy'] = this.strategy;
    } else {
      json[r'strategy'] = null;
    }
    if (this.summary != null) {
      json[r'summary'] = this.summary;
    } else {
      json[r'summary'] = null;
    }
    return json;
  }

  /// Returns a new [ContextEdit] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContextEdit? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'base_revision_id'), 'Required key "ContextEdit[base_revision_id]" is missing from JSON.');
        assert(json[r'base_revision_id'] != null, 'Required key "ContextEdit[base_revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'base_version'), 'Required key "ContextEdit[base_version]" is missing from JSON.');
        assert(json[r'base_version'] != null, 'Required key "ContextEdit[base_version]" has a null value in JSON.');
        return true;
      }());

      return ContextEdit(
        baseRevisionId: mapValueOfType<String>(json, r'base_revision_id')!,
        baseVersion: mapValueOfType<int>(json, r'base_version')!,
        enabled: mapValueOfType<bool>(json, r'enabled'),
        review: mapValueOfType<bool>(json, r'review'),
        sortOrder: mapValueOfType<int>(json, r'sort_order'),
        strategy: ContextEditStrategyEnum.fromJson(json[r'strategy']),
        summary: mapValueOfType<String>(json, r'summary'),
      );
    }
    return null;
  }

  static List<ContextEdit> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ContextEdit>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContextEdit.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContextEdit> mapFromJson(dynamic json) {
    final map = <String, ContextEdit>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContextEdit.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContextEdit-objects as value to a dart map
  static Map<String, List<ContextEdit>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ContextEdit>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContextEdit.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'base_revision_id',
    'base_version',
  };
}


class ContextEditStrategyEnum {
  /// Instantiate a new enum with the provided [value].
  const ContextEditStrategyEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const always = ContextEditStrategyEnum._(r'always');
  static const onDemand = ContextEditStrategyEnum._(r'on_demand');

  /// List of all possible values in this [enum][ContextEditStrategyEnum].
  static const values = <ContextEditStrategyEnum>[
    always,
    onDemand,
  ];

  static ContextEditStrategyEnum? fromJson(dynamic value) => ContextEditStrategyEnumTypeTransformer().decode(value);

  static List<ContextEditStrategyEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ContextEditStrategyEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContextEditStrategyEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ContextEditStrategyEnum] to String,
/// and [decode] dynamic data back to [ContextEditStrategyEnum].
class ContextEditStrategyEnumTypeTransformer {
  factory ContextEditStrategyEnumTypeTransformer() => _instance ??= const ContextEditStrategyEnumTypeTransformer._();

  const ContextEditStrategyEnumTypeTransformer._();

  String encode(ContextEditStrategyEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ContextEditStrategyEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ContextEditStrategyEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'always': return ContextEditStrategyEnum.always;
        case r'on_demand': return ContextEditStrategyEnum.onDemand;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ContextEditStrategyEnumTypeTransformer] instance.
  static ContextEditStrategyEnumTypeTransformer? _instance;
}


