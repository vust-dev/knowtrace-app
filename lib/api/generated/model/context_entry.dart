//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ContextEntry {
  /// Returns a new [ContextEntry] instance.
  ContextEntry({
    required this.available,
    required this.characters,
    this.conflicts = const {},
    this.content,
    this.dependencyChanged,
    required this.documentId,
    required this.enabled,
    required this.needsReview,
    this.priority,
    required this.reviewedAt,
    required this.reviewedRevisionId,
    required this.reviewedRevisionNumber,
    required this.revisionId,
    required this.revisionNumber,
    required this.sortOrder,
    this.sourceProject,
    this.sourceProjectId,
    this.sources = const [],
    required this.strategy,
    this.strategyConflict,
    required this.summary,
    required this.title,
    required this.url,
  });

  bool available;

  /// Minimum value: 0
  int characters;

  Set<String> conflicts;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? content;

  /// 仍可见的跨项目引用在上次复核后发生修订。
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? dependencyChanged;

  String documentId;

  bool enabled;

  bool needsReview;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? priority;

  DateTime reviewedAt;

  String reviewedRevisionId;

  /// Minimum value: 0
  int reviewedRevisionNumber;

  String revisionId;

  /// Minimum value: 0
  int revisionNumber;

  /// Minimum value: 0
  /// Maximum value: 999999
  int sortOrder;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceProject;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceProjectId;

  List<KnowledgeSource> sources;

  ContextEntryStrategyEnum strategy;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? strategyConflict;

  String summary;

  String title;

  String url;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ContextEntry &&
    other.available == available &&
    other.characters == characters &&
    _deepEquality.equals(other.conflicts, conflicts) &&
    other.content == content &&
    other.dependencyChanged == dependencyChanged &&
    other.documentId == documentId &&
    other.enabled == enabled &&
    other.needsReview == needsReview &&
    other.priority == priority &&
    other.reviewedAt == reviewedAt &&
    other.reviewedRevisionId == reviewedRevisionId &&
    other.reviewedRevisionNumber == reviewedRevisionNumber &&
    other.revisionId == revisionId &&
    other.revisionNumber == revisionNumber &&
    other.sortOrder == sortOrder &&
    other.sourceProject == sourceProject &&
    other.sourceProjectId == sourceProjectId &&
    _deepEquality.equals(other.sources, sources) &&
    other.strategy == strategy &&
    other.strategyConflict == strategyConflict &&
    other.summary == summary &&
    other.title == title &&
    other.url == url;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (available.hashCode) +
    (characters.hashCode) +
    (conflicts.hashCode) +
    (content == null ? 0 : content!.hashCode) +
    (dependencyChanged == null ? 0 : dependencyChanged!.hashCode) +
    (documentId.hashCode) +
    (enabled.hashCode) +
    (needsReview.hashCode) +
    (priority == null ? 0 : priority!.hashCode) +
    (reviewedAt.hashCode) +
    (reviewedRevisionId.hashCode) +
    (reviewedRevisionNumber.hashCode) +
    (revisionId.hashCode) +
    (revisionNumber.hashCode) +
    (sortOrder.hashCode) +
    (sourceProject == null ? 0 : sourceProject!.hashCode) +
    (sourceProjectId == null ? 0 : sourceProjectId!.hashCode) +
    (sources.hashCode) +
    (strategy.hashCode) +
    (strategyConflict == null ? 0 : strategyConflict!.hashCode) +
    (summary.hashCode) +
    (title.hashCode) +
    (url.hashCode);

  @override
  String toString() => 'ContextEntry[available=$available, characters=$characters, conflicts=$conflicts, content=$content, dependencyChanged=$dependencyChanged, documentId=$documentId, enabled=$enabled, needsReview=$needsReview, priority=$priority, reviewedAt=$reviewedAt, reviewedRevisionId=$reviewedRevisionId, reviewedRevisionNumber=$reviewedRevisionNumber, revisionId=$revisionId, revisionNumber=$revisionNumber, sortOrder=$sortOrder, sourceProject=$sourceProject, sourceProjectId=$sourceProjectId, sources=$sources, strategy=$strategy, strategyConflict=$strategyConflict, summary=$summary, title=$title, url=$url]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'available'] = this.available;
      json[r'characters'] = this.characters;
      json[r'conflicts'] = this.conflicts.toList(growable: false);
    if (this.content != null) {
      json[r'content'] = this.content;
    } else {
      json[r'content'] = null;
    }
    if (this.dependencyChanged != null) {
      json[r'dependency_changed'] = this.dependencyChanged;
    } else {
      json[r'dependency_changed'] = null;
    }
      json[r'document_id'] = this.documentId;
      json[r'enabled'] = this.enabled;
      json[r'needs_review'] = this.needsReview;
    if (this.priority != null) {
      json[r'priority'] = this.priority;
    } else {
      json[r'priority'] = null;
    }
      json[r'reviewed_at'] = this.reviewedAt.toUtc().toIso8601String();
      json[r'reviewed_revision_id'] = this.reviewedRevisionId;
      json[r'reviewed_revision_number'] = this.reviewedRevisionNumber;
      json[r'revision_id'] = this.revisionId;
      json[r'revision_number'] = this.revisionNumber;
      json[r'sort_order'] = this.sortOrder;
    if (this.sourceProject != null) {
      json[r'source_project'] = this.sourceProject;
    } else {
      json[r'source_project'] = null;
    }
    if (this.sourceProjectId != null) {
      json[r'source_project_id'] = this.sourceProjectId;
    } else {
      json[r'source_project_id'] = null;
    }
      json[r'sources'] = this.sources;
      json[r'strategy'] = this.strategy;
    if (this.strategyConflict != null) {
      json[r'strategy_conflict'] = this.strategyConflict;
    } else {
      json[r'strategy_conflict'] = null;
    }
      json[r'summary'] = this.summary;
      json[r'title'] = this.title;
      json[r'url'] = this.url;
    return json;
  }

  /// Returns a new [ContextEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContextEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'available'), 'Required key "ContextEntry[available]" is missing from JSON.');
        assert(json[r'available'] != null, 'Required key "ContextEntry[available]" has a null value in JSON.');
        assert(json.containsKey(r'characters'), 'Required key "ContextEntry[characters]" is missing from JSON.');
        assert(json[r'characters'] != null, 'Required key "ContextEntry[characters]" has a null value in JSON.');
        assert(json.containsKey(r'document_id'), 'Required key "ContextEntry[document_id]" is missing from JSON.');
        assert(json[r'document_id'] != null, 'Required key "ContextEntry[document_id]" has a null value in JSON.');
        assert(json.containsKey(r'enabled'), 'Required key "ContextEntry[enabled]" is missing from JSON.');
        assert(json[r'enabled'] != null, 'Required key "ContextEntry[enabled]" has a null value in JSON.');
        assert(json.containsKey(r'needs_review'), 'Required key "ContextEntry[needs_review]" is missing from JSON.');
        assert(json[r'needs_review'] != null, 'Required key "ContextEntry[needs_review]" has a null value in JSON.');
        assert(json.containsKey(r'reviewed_at'), 'Required key "ContextEntry[reviewed_at]" is missing from JSON.');
        assert(json[r'reviewed_at'] != null, 'Required key "ContextEntry[reviewed_at]" has a null value in JSON.');
        assert(json.containsKey(r'reviewed_revision_id'), 'Required key "ContextEntry[reviewed_revision_id]" is missing from JSON.');
        assert(json[r'reviewed_revision_id'] != null, 'Required key "ContextEntry[reviewed_revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'reviewed_revision_number'), 'Required key "ContextEntry[reviewed_revision_number]" is missing from JSON.');
        assert(json[r'reviewed_revision_number'] != null, 'Required key "ContextEntry[reviewed_revision_number]" has a null value in JSON.');
        assert(json.containsKey(r'revision_id'), 'Required key "ContextEntry[revision_id]" is missing from JSON.');
        assert(json[r'revision_id'] != null, 'Required key "ContextEntry[revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "ContextEntry[revision_number]" is missing from JSON.');
        assert(json[r'revision_number'] != null, 'Required key "ContextEntry[revision_number]" has a null value in JSON.');
        assert(json.containsKey(r'sort_order'), 'Required key "ContextEntry[sort_order]" is missing from JSON.');
        assert(json[r'sort_order'] != null, 'Required key "ContextEntry[sort_order]" has a null value in JSON.');
        assert(json.containsKey(r'strategy'), 'Required key "ContextEntry[strategy]" is missing from JSON.');
        assert(json[r'strategy'] != null, 'Required key "ContextEntry[strategy]" has a null value in JSON.');
        assert(json.containsKey(r'summary'), 'Required key "ContextEntry[summary]" is missing from JSON.');
        assert(json[r'summary'] != null, 'Required key "ContextEntry[summary]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "ContextEntry[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "ContextEntry[title]" has a null value in JSON.');
        assert(json.containsKey(r'url'), 'Required key "ContextEntry[url]" is missing from JSON.');
        assert(json[r'url'] != null, 'Required key "ContextEntry[url]" has a null value in JSON.');
        return true;
      }());

      return ContextEntry(
        available: mapValueOfType<bool>(json, r'available')!,
        characters: mapValueOfType<int>(json, r'characters')!,
        conflicts: json[r'conflicts'] is Iterable
            ? (json[r'conflicts'] as Iterable).cast<String>().toSet()
            : const {},
        content: mapValueOfType<String>(json, r'content'),
        dependencyChanged: mapValueOfType<bool>(json, r'dependency_changed'),
        documentId: mapValueOfType<String>(json, r'document_id')!,
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        needsReview: mapValueOfType<bool>(json, r'needs_review')!,
        priority: mapValueOfType<int>(json, r'priority'),
        reviewedAt: mapDateTime(json, r'reviewed_at', r'')!,
        reviewedRevisionId: mapValueOfType<String>(json, r'reviewed_revision_id')!,
        reviewedRevisionNumber: mapValueOfType<int>(json, r'reviewed_revision_number')!,
        revisionId: mapValueOfType<String>(json, r'revision_id')!,
        revisionNumber: mapValueOfType<int>(json, r'revision_number')!,
        sortOrder: mapValueOfType<int>(json, r'sort_order')!,
        sourceProject: mapValueOfType<String>(json, r'source_project'),
        sourceProjectId: mapValueOfType<String>(json, r'source_project_id'),
        sources: KnowledgeSource.listFromJson(json[r'sources']),
        strategy: ContextEntryStrategyEnum.fromJson(json[r'strategy'])!,
        strategyConflict: mapValueOfType<bool>(json, r'strategy_conflict'),
        summary: mapValueOfType<String>(json, r'summary')!,
        title: mapValueOfType<String>(json, r'title')!,
        url: mapValueOfType<String>(json, r'url')!,
      );
    }
    return null;
  }

  static List<ContextEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ContextEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContextEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContextEntry> mapFromJson(dynamic json) {
    final map = <String, ContextEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContextEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContextEntry-objects as value to a dart map
  static Map<String, List<ContextEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ContextEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContextEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'available',
    'characters',
    'document_id',
    'enabled',
    'needs_review',
    'reviewed_at',
    'reviewed_revision_id',
    'reviewed_revision_number',
    'revision_id',
    'revision_number',
    'sort_order',
    'strategy',
    'summary',
    'title',
    'url',
  };
}


class ContextEntryStrategyEnum {
  /// Instantiate a new enum with the provided [value].
  const ContextEntryStrategyEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const always = ContextEntryStrategyEnum._(r'always');
  static const onDemand = ContextEntryStrategyEnum._(r'on_demand');

  /// List of all possible values in this [enum][ContextEntryStrategyEnum].
  static const values = <ContextEntryStrategyEnum>[
    always,
    onDemand,
  ];

  static ContextEntryStrategyEnum? fromJson(dynamic value) => ContextEntryStrategyEnumTypeTransformer().decode(value);

  static List<ContextEntryStrategyEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ContextEntryStrategyEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContextEntryStrategyEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ContextEntryStrategyEnum] to String,
/// and [decode] dynamic data back to [ContextEntryStrategyEnum].
class ContextEntryStrategyEnumTypeTransformer {
  factory ContextEntryStrategyEnumTypeTransformer() => _instance ??= const ContextEntryStrategyEnumTypeTransformer._();

  const ContextEntryStrategyEnumTypeTransformer._();

  String encode(ContextEntryStrategyEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ContextEntryStrategyEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ContextEntryStrategyEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'always': return ContextEntryStrategyEnum.always;
        case r'on_demand': return ContextEntryStrategyEnum.onDemand;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ContextEntryStrategyEnumTypeTransformer] instance.
  static ContextEntryStrategyEnumTypeTransformer? _instance;
}


