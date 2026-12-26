//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Save {
  /// Returns a new [Save] instance.
  Save({
    this.baseFolderId,
    this.baseRevisionId,
    this.changeSummary = '',
    this.content = '',
    this.effectiveAt,
    this.folderId,
    this.links = const [],
    this.productVersion = '',
    this.status,
    this.tags = const [],
    required this.title,
  });

  String? baseFolderId;

  String? baseRevisionId;

  String changeSummary;

  String content;

  DateTime? effectiveAt;

  String? folderId;

  List<Link> links;

  String productVersion;

  SaveStatusEnum? status;

  List<String> tags;

  String title;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Save &&
    other.baseFolderId == baseFolderId &&
    other.baseRevisionId == baseRevisionId &&
    other.changeSummary == changeSummary &&
    other.content == content &&
    other.effectiveAt == effectiveAt &&
    other.folderId == folderId &&
    _deepEquality.equals(other.links, links) &&
    other.productVersion == productVersion &&
    other.status == status &&
    _deepEquality.equals(other.tags, tags) &&
    other.title == title;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (baseFolderId == null ? 0 : baseFolderId!.hashCode) +
    (baseRevisionId == null ? 0 : baseRevisionId!.hashCode) +
    (changeSummary.hashCode) +
    (content.hashCode) +
    (effectiveAt == null ? 0 : effectiveAt!.hashCode) +
    (folderId == null ? 0 : folderId!.hashCode) +
    (links.hashCode) +
    (productVersion.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (tags.hashCode) +
    (title.hashCode);

  @override
  String toString() => 'Save[baseFolderId=$baseFolderId, baseRevisionId=$baseRevisionId, changeSummary=$changeSummary, content=$content, effectiveAt=$effectiveAt, folderId=$folderId, links=$links, productVersion=$productVersion, status=$status, tags=$tags, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.baseFolderId != null) {
      json[r'base_folder_id'] = this.baseFolderId;
    } else {
      json[r'base_folder_id'] = null;
    }
    if (this.baseRevisionId != null) {
      json[r'base_revision_id'] = this.baseRevisionId;
    } else {
      json[r'base_revision_id'] = null;
    }
      json[r'change_summary'] = this.changeSummary;
      json[r'content'] = this.content;
    if (this.effectiveAt != null) {
      json[r'effective_at'] = this.effectiveAt!.toUtc().toIso8601String();
    } else {
      json[r'effective_at'] = null;
    }
    if (this.folderId != null) {
      json[r'folder_id'] = this.folderId;
    } else {
      json[r'folder_id'] = null;
    }
      json[r'links'] = this.links;
      json[r'product_version'] = this.productVersion;
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
      json[r'tags'] = this.tags;
      json[r'title'] = this.title;
    return json;
  }

  /// Returns a new [Save] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Save? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'title'), 'Required key "Save[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "Save[title]" has a null value in JSON.');
        return true;
      }());

      return Save(
        baseFolderId: mapValueOfType<String>(json, r'base_folder_id'),
        baseRevisionId: mapValueOfType<String>(json, r'base_revision_id'),
        changeSummary: mapValueOfType<String>(json, r'change_summary') ?? '',
        content: mapValueOfType<String>(json, r'content') ?? '',
        effectiveAt: mapDateTime(json, r'effective_at', r''),
        folderId: mapValueOfType<String>(json, r'folder_id'),
        links: Link.listFromJson(json[r'links']),
        productVersion: mapValueOfType<String>(json, r'product_version') ?? '',
        status: SaveStatusEnum.fromJson(json[r'status']),
        tags: json[r'tags'] is Iterable
            ? (json[r'tags'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        title: mapValueOfType<String>(json, r'title')!,
      );
    }
    return null;
  }

  static List<Save> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Save>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Save.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Save> mapFromJson(dynamic json) {
    final map = <String, Save>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Save.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Save-objects as value to a dart map
  static Map<String, List<Save>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Save>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Save.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'title',
  };
}


class SaveStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const SaveStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const draft = SaveStatusEnum._(r'draft');
  static const active = SaveStatusEnum._(r'active');
  static const deprecated = SaveStatusEnum._(r'deprecated');
  static const archived = SaveStatusEnum._(r'archived');

  /// List of all possible values in this [enum][SaveStatusEnum].
  static const values = <SaveStatusEnum>[
    draft,
    active,
    deprecated,
    archived,
  ];

  static SaveStatusEnum? fromJson(dynamic value) => SaveStatusEnumTypeTransformer().decode(value);

  static List<SaveStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SaveStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SaveStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SaveStatusEnum] to String,
/// and [decode] dynamic data back to [SaveStatusEnum].
class SaveStatusEnumTypeTransformer {
  factory SaveStatusEnumTypeTransformer() => _instance ??= const SaveStatusEnumTypeTransformer._();

  const SaveStatusEnumTypeTransformer._();

  String encode(SaveStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a SaveStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SaveStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'draft': return SaveStatusEnum.draft;
        case r'active': return SaveStatusEnum.active;
        case r'deprecated': return SaveStatusEnum.deprecated;
        case r'archived': return SaveStatusEnum.archived;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [SaveStatusEnumTypeTransformer] instance.
  static SaveStatusEnumTypeTransformer? _instance;
}


