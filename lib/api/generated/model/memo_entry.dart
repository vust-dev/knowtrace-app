//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class MemoEntry {
  /// Returns a new [MemoEntry] instance.
  MemoEntry({
    required this.content,
    required this.createdAt,
    required this.createdBy,
    required this.id,
    required this.projectId,
    required this.status,
    required this.title,
    required this.updatedAt,
  });

  String content;

  String createdAt;

  String createdBy;

  String id;

  String projectId;

  MemoEntryStatusEnum status;

  String title;

  String updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is MemoEntry &&
    other.content == content &&
    other.createdAt == createdAt &&
    other.createdBy == createdBy &&
    other.id == id &&
    other.projectId == projectId &&
    other.status == status &&
    other.title == title &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (content.hashCode) +
    (createdAt.hashCode) +
    (createdBy.hashCode) +
    (id.hashCode) +
    (projectId.hashCode) +
    (status.hashCode) +
    (title.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'MemoEntry[content=$content, createdAt=$createdAt, createdBy=$createdBy, id=$id, projectId=$projectId, status=$status, title=$title, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'content'] = this.content;
      json[r'created_at'] = this.createdAt;
      json[r'created_by'] = this.createdBy;
      json[r'id'] = this.id;
      json[r'project_id'] = this.projectId;
      json[r'status'] = this.status;
      json[r'title'] = this.title;
      json[r'updated_at'] = this.updatedAt;
    return json;
  }

  /// Returns a new [MemoEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MemoEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'content'), 'Required key "MemoEntry[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "MemoEntry[content]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "MemoEntry[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "MemoEntry[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'created_by'), 'Required key "MemoEntry[created_by]" is missing from JSON.');
        assert(json[r'created_by'] != null, 'Required key "MemoEntry[created_by]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "MemoEntry[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "MemoEntry[id]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "MemoEntry[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "MemoEntry[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "MemoEntry[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "MemoEntry[status]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "MemoEntry[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "MemoEntry[title]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "MemoEntry[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "MemoEntry[updated_at]" has a null value in JSON.');
        return true;
      }());

      return MemoEntry(
        content: mapValueOfType<String>(json, r'content')!,
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        createdBy: mapValueOfType<String>(json, r'created_by')!,
        id: mapValueOfType<String>(json, r'id')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        status: MemoEntryStatusEnum.fromJson(json[r'status'])!,
        title: mapValueOfType<String>(json, r'title')!,
        updatedAt: mapValueOfType<String>(json, r'updated_at')!,
      );
    }
    return null;
  }

  static List<MemoEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <MemoEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MemoEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MemoEntry> mapFromJson(dynamic json) {
    final map = <String, MemoEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MemoEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MemoEntry-objects as value to a dart map
  static Map<String, List<MemoEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<MemoEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MemoEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'content',
    'created_at',
    'created_by',
    'id',
    'project_id',
    'status',
    'title',
    'updated_at',
  };
}


class MemoEntryStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const MemoEntryStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const inbox = MemoEntryStatusEnum._(r'inbox');
  static const archived = MemoEntryStatusEnum._(r'archived');

  /// List of all possible values in this [enum][MemoEntryStatusEnum].
  static const values = <MemoEntryStatusEnum>[
    inbox,
    archived,
  ];

  static MemoEntryStatusEnum? fromJson(dynamic value) => MemoEntryStatusEnumTypeTransformer().decode(value);

  static List<MemoEntryStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <MemoEntryStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MemoEntryStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [MemoEntryStatusEnum] to String,
/// and [decode] dynamic data back to [MemoEntryStatusEnum].
class MemoEntryStatusEnumTypeTransformer {
  factory MemoEntryStatusEnumTypeTransformer() => _instance ??= const MemoEntryStatusEnumTypeTransformer._();

  const MemoEntryStatusEnumTypeTransformer._();

  String encode(MemoEntryStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a MemoEntryStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  MemoEntryStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'inbox': return MemoEntryStatusEnum.inbox;
        case r'archived': return MemoEntryStatusEnum.archived;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [MemoEntryStatusEnumTypeTransformer] instance.
  static MemoEntryStatusEnumTypeTransformer? _instance;
}


