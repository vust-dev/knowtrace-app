//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ContextAdd {
  /// Returns a new [ContextAdd] instance.
  ContextAdd({
    required this.baseRevisionId,
    required this.baseVersion,
    required this.documentId,
    this.enabled,
    this.sortOrder,
    this.strategy,
    this.summary,
  });

  String baseRevisionId;

  /// Minimum value: 0
  int baseVersion;

  String documentId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  /// Minimum value: 0
  /// Maximum value: 999999
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? sortOrder;

  ContextAddStrategyEnum? strategy;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? summary;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ContextAdd &&
    other.baseRevisionId == baseRevisionId &&
    other.baseVersion == baseVersion &&
    other.documentId == documentId &&
    other.enabled == enabled &&
    other.sortOrder == sortOrder &&
    other.strategy == strategy &&
    other.summary == summary;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (baseRevisionId.hashCode) +
    (baseVersion.hashCode) +
    (documentId.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (sortOrder == null ? 0 : sortOrder!.hashCode) +
    (strategy == null ? 0 : strategy!.hashCode) +
    (summary == null ? 0 : summary!.hashCode);

  @override
  String toString() => 'ContextAdd[baseRevisionId=$baseRevisionId, baseVersion=$baseVersion, documentId=$documentId, enabled=$enabled, sortOrder=$sortOrder, strategy=$strategy, summary=$summary]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'base_revision_id'] = this.baseRevisionId;
      json[r'base_version'] = this.baseVersion;
      json[r'document_id'] = this.documentId;
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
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

  /// Returns a new [ContextAdd] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContextAdd? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'base_revision_id'), 'Required key "ContextAdd[base_revision_id]" is missing from JSON.');
        assert(json[r'base_revision_id'] != null, 'Required key "ContextAdd[base_revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'base_version'), 'Required key "ContextAdd[base_version]" is missing from JSON.');
        assert(json[r'base_version'] != null, 'Required key "ContextAdd[base_version]" has a null value in JSON.');
        assert(json.containsKey(r'document_id'), 'Required key "ContextAdd[document_id]" is missing from JSON.');
        assert(json[r'document_id'] != null, 'Required key "ContextAdd[document_id]" has a null value in JSON.');
        return true;
      }());

      return ContextAdd(
        baseRevisionId: mapValueOfType<String>(json, r'base_revision_id')!,
        baseVersion: mapValueOfType<int>(json, r'base_version')!,
        documentId: mapValueOfType<String>(json, r'document_id')!,
        enabled: mapValueOfType<bool>(json, r'enabled'),
        sortOrder: mapValueOfType<int>(json, r'sort_order'),
        strategy: ContextAddStrategyEnum.fromJson(json[r'strategy']),
        summary: mapValueOfType<String>(json, r'summary'),
      );
    }
    return null;
  }

  static List<ContextAdd> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ContextAdd>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContextAdd.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContextAdd> mapFromJson(dynamic json) {
    final map = <String, ContextAdd>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContextAdd.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContextAdd-objects as value to a dart map
  static Map<String, List<ContextAdd>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ContextAdd>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContextAdd.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'base_revision_id',
    'base_version',
    'document_id',
  };
}


class ContextAddStrategyEnum {
  /// Instantiate a new enum with the provided [value].
  const ContextAddStrategyEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const always = ContextAddStrategyEnum._(r'always');
  static const onDemand = ContextAddStrategyEnum._(r'on_demand');

  /// List of all possible values in this [enum][ContextAddStrategyEnum].
  static const values = <ContextAddStrategyEnum>[
    always,
    onDemand,
  ];

  static ContextAddStrategyEnum? fromJson(dynamic value) => ContextAddStrategyEnumTypeTransformer().decode(value);

  static List<ContextAddStrategyEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ContextAddStrategyEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContextAddStrategyEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ContextAddStrategyEnum] to String,
/// and [decode] dynamic data back to [ContextAddStrategyEnum].
class ContextAddStrategyEnumTypeTransformer {
  factory ContextAddStrategyEnumTypeTransformer() => _instance ??= const ContextAddStrategyEnumTypeTransformer._();

  const ContextAddStrategyEnumTypeTransformer._();

  String encode(ContextAddStrategyEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ContextAddStrategyEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ContextAddStrategyEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'always': return ContextAddStrategyEnum.always;
        case r'on_demand': return ContextAddStrategyEnum.onDemand;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ContextAddStrategyEnumTypeTransformer] instance.
  static ContextAddStrategyEnumTypeTransformer? _instance;
}


