//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SharingRule {
  /// Returns a new [SharingRule] instance.
  SharingRule({
    this.audience,
    this.conflictId,
    this.id,
    this.kind,
    this.priority,
    this.projectIds = const {},
    this.remove,
    this.resourceId,
    this.reviewedRevisionId,
    this.sortOrder,
    this.sourceId,
    this.strategy,
    this.summary,
    this.version,
  });

  SharingRuleAudienceEnum? audience;

  String? conflictId;

  String? id;

  SharingRuleKindEnum? kind;

  /// Minimum value: 0
  /// Maximum value: 100
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? priority;

  Set<String> projectIds;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? remove;

  String? resourceId;

  String? reviewedRevisionId;

  /// Minimum value: 0
  /// Maximum value: 1000000
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? sortOrder;

  String? sourceId;

  SharingRuleStrategyEnum? strategy;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? summary;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? version;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SharingRule &&
    other.audience == audience &&
    other.conflictId == conflictId &&
    other.id == id &&
    other.kind == kind &&
    other.priority == priority &&
    _deepEquality.equals(other.projectIds, projectIds) &&
    other.remove == remove &&
    other.resourceId == resourceId &&
    other.reviewedRevisionId == reviewedRevisionId &&
    other.sortOrder == sortOrder &&
    other.sourceId == sourceId &&
    other.strategy == strategy &&
    other.summary == summary &&
    other.version == version;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (audience == null ? 0 : audience!.hashCode) +
    (conflictId == null ? 0 : conflictId!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (kind == null ? 0 : kind!.hashCode) +
    (priority == null ? 0 : priority!.hashCode) +
    (projectIds.hashCode) +
    (remove == null ? 0 : remove!.hashCode) +
    (resourceId == null ? 0 : resourceId!.hashCode) +
    (reviewedRevisionId == null ? 0 : reviewedRevisionId!.hashCode) +
    (sortOrder == null ? 0 : sortOrder!.hashCode) +
    (sourceId == null ? 0 : sourceId!.hashCode) +
    (strategy == null ? 0 : strategy!.hashCode) +
    (summary == null ? 0 : summary!.hashCode) +
    (version == null ? 0 : version!.hashCode);

  @override
  String toString() => 'SharingRule[audience=$audience, conflictId=$conflictId, id=$id, kind=$kind, priority=$priority, projectIds=$projectIds, remove=$remove, resourceId=$resourceId, reviewedRevisionId=$reviewedRevisionId, sortOrder=$sortOrder, sourceId=$sourceId, strategy=$strategy, summary=$summary, version=$version]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.audience != null) {
      json[r'audience'] = this.audience;
    } else {
      json[r'audience'] = null;
    }
    if (this.conflictId != null) {
      json[r'conflict_id'] = this.conflictId;
    } else {
      json[r'conflict_id'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.kind != null) {
      json[r'kind'] = this.kind;
    } else {
      json[r'kind'] = null;
    }
    if (this.priority != null) {
      json[r'priority'] = this.priority;
    } else {
      json[r'priority'] = null;
    }
      json[r'project_ids'] = this.projectIds.toList(growable: false);
    if (this.remove != null) {
      json[r'remove'] = this.remove;
    } else {
      json[r'remove'] = null;
    }
    if (this.resourceId != null) {
      json[r'resource_id'] = this.resourceId;
    } else {
      json[r'resource_id'] = null;
    }
    if (this.reviewedRevisionId != null) {
      json[r'reviewed_revision_id'] = this.reviewedRevisionId;
    } else {
      json[r'reviewed_revision_id'] = null;
    }
    if (this.sortOrder != null) {
      json[r'sort_order'] = this.sortOrder;
    } else {
      json[r'sort_order'] = null;
    }
    if (this.sourceId != null) {
      json[r'source_id'] = this.sourceId;
    } else {
      json[r'source_id'] = null;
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
    if (this.version != null) {
      json[r'version'] = this.version;
    } else {
      json[r'version'] = null;
    }
    return json;
  }

  /// Returns a new [SharingRule] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SharingRule? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return SharingRule(
        audience: SharingRuleAudienceEnum.fromJson(json[r'audience']),
        conflictId: mapValueOfType<String>(json, r'conflict_id'),
        id: mapValueOfType<String>(json, r'id'),
        kind: SharingRuleKindEnum.fromJson(json[r'kind']),
        priority: mapValueOfType<int>(json, r'priority'),
        projectIds: json[r'project_ids'] is Iterable
            ? (json[r'project_ids'] as Iterable).cast<String>().toSet()
            : const {},
        remove: mapValueOfType<bool>(json, r'remove'),
        resourceId: mapValueOfType<String>(json, r'resource_id'),
        reviewedRevisionId: mapValueOfType<String>(json, r'reviewed_revision_id'),
        sortOrder: mapValueOfType<int>(json, r'sort_order'),
        sourceId: mapValueOfType<String>(json, r'source_id'),
        strategy: SharingRuleStrategyEnum.fromJson(json[r'strategy']),
        summary: mapValueOfType<String>(json, r'summary'),
        version: mapValueOfType<int>(json, r'version'),
      );
    }
    return null;
  }

  static List<SharingRule> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SharingRule>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SharingRule.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SharingRule> mapFromJson(dynamic json) {
    final map = <String, SharingRule>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SharingRule.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SharingRule-objects as value to a dart map
  static Map<String, List<SharingRule>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SharingRule>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SharingRule.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}


class SharingRuleAudienceEnum {
  /// Instantiate a new enum with the provided [value].
  const SharingRuleAudienceEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const all = SharingRuleAudienceEnum._(r'all');
  static const selected = SharingRuleAudienceEnum._(r'selected');

  /// List of all possible values in this [enum][SharingRuleAudienceEnum].
  static const values = <SharingRuleAudienceEnum>[
    all,
    selected,
  ];

  static SharingRuleAudienceEnum? fromJson(dynamic value) => SharingRuleAudienceEnumTypeTransformer().decode(value);

  static List<SharingRuleAudienceEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SharingRuleAudienceEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SharingRuleAudienceEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SharingRuleAudienceEnum] to String,
/// and [decode] dynamic data back to [SharingRuleAudienceEnum].
class SharingRuleAudienceEnumTypeTransformer {
  factory SharingRuleAudienceEnumTypeTransformer() => _instance ??= const SharingRuleAudienceEnumTypeTransformer._();

  const SharingRuleAudienceEnumTypeTransformer._();

  String encode(SharingRuleAudienceEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a SharingRuleAudienceEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SharingRuleAudienceEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'all': return SharingRuleAudienceEnum.all;
        case r'selected': return SharingRuleAudienceEnum.selected;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [SharingRuleAudienceEnumTypeTransformer] instance.
  static SharingRuleAudienceEnumTypeTransformer? _instance;
}



class SharingRuleKindEnum {
  /// Instantiate a new enum with the provided [value].
  const SharingRuleKindEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const public = SharingRuleKindEnum._(r'public');
  static const project = SharingRuleKindEnum._(r'project');
  static const folder = SharingRuleKindEnum._(r'folder');
  static const document = SharingRuleKindEnum._(r'document');
  static const entry = SharingRuleKindEnum._(r'entry');
  static const memory = SharingRuleKindEnum._(r'memory');

  /// List of all possible values in this [enum][SharingRuleKindEnum].
  static const values = <SharingRuleKindEnum>[
    public,
    project,
    folder,
    document,
    entry,
    memory,
  ];

  static SharingRuleKindEnum? fromJson(dynamic value) => SharingRuleKindEnumTypeTransformer().decode(value);

  static List<SharingRuleKindEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SharingRuleKindEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SharingRuleKindEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SharingRuleKindEnum] to String,
/// and [decode] dynamic data back to [SharingRuleKindEnum].
class SharingRuleKindEnumTypeTransformer {
  factory SharingRuleKindEnumTypeTransformer() => _instance ??= const SharingRuleKindEnumTypeTransformer._();

  const SharingRuleKindEnumTypeTransformer._();

  String encode(SharingRuleKindEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a SharingRuleKindEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SharingRuleKindEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'public': return SharingRuleKindEnum.public;
        case r'project': return SharingRuleKindEnum.project;
        case r'folder': return SharingRuleKindEnum.folder;
        case r'document': return SharingRuleKindEnum.document;
        case r'entry': return SharingRuleKindEnum.entry;
        case r'memory': return SharingRuleKindEnum.memory;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [SharingRuleKindEnumTypeTransformer] instance.
  static SharingRuleKindEnumTypeTransformer? _instance;
}



class SharingRuleStrategyEnum {
  /// Instantiate a new enum with the provided [value].
  const SharingRuleStrategyEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const always = SharingRuleStrategyEnum._(r'always');
  static const onDemand = SharingRuleStrategyEnum._(r'on_demand');

  /// List of all possible values in this [enum][SharingRuleStrategyEnum].
  static const values = <SharingRuleStrategyEnum>[
    always,
    onDemand,
  ];

  static SharingRuleStrategyEnum? fromJson(dynamic value) => SharingRuleStrategyEnumTypeTransformer().decode(value);

  static List<SharingRuleStrategyEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SharingRuleStrategyEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SharingRuleStrategyEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SharingRuleStrategyEnum] to String,
/// and [decode] dynamic data back to [SharingRuleStrategyEnum].
class SharingRuleStrategyEnumTypeTransformer {
  factory SharingRuleStrategyEnumTypeTransformer() => _instance ??= const SharingRuleStrategyEnumTypeTransformer._();

  const SharingRuleStrategyEnumTypeTransformer._();

  String encode(SharingRuleStrategyEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a SharingRuleStrategyEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SharingRuleStrategyEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'always': return SharingRuleStrategyEnum.always;
        case r'on_demand': return SharingRuleStrategyEnum.onDemand;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [SharingRuleStrategyEnumTypeTransformer] instance.
  static SharingRuleStrategyEnumTypeTransformer? _instance;
}


