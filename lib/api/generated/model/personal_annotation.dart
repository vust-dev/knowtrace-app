//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PersonalAnnotation {
  /// Returns a new [PersonalAnnotation] instance.
  PersonalAnnotation({
    required this.anchorFormat,
    required this.content,
    required this.createdAt,
    required this.documentId,
    required this.endOffset,
    required this.id,
    required this.ownerId,
    required this.prefix,
    required this.projectId,
    required this.projectName,
    required this.quote,
    required this.resolvedAt,
    required this.revisionId,
    required this.revisionNumber,
    required this.source_,
    required this.startOffset,
    required this.status,
    required this.suffix,
    required this.title,
    required this.updatedAt,
    required this.version,
    required this.workspaceId,
    required this.workspaceName,
  });

  int? anchorFormat;

  String content;

  String createdAt;

  String? documentId;

  int? endOffset;

  String id;

  String ownerId;

  String? prefix;

  String? projectId;

  String? projectName;

  String? quote;

  String? resolvedAt;

  String? revisionId;

  int? revisionNumber;

  PersonalAnnotationSource_Enum source_;

  int? startOffset;

  PersonalAnnotationStatusEnum status;

  String? suffix;

  String? title;

  String updatedAt;

  int version;

  String? workspaceId;

  String? workspaceName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PersonalAnnotation &&
    other.anchorFormat == anchorFormat &&
    other.content == content &&
    other.createdAt == createdAt &&
    other.documentId == documentId &&
    other.endOffset == endOffset &&
    other.id == id &&
    other.ownerId == ownerId &&
    other.prefix == prefix &&
    other.projectId == projectId &&
    other.projectName == projectName &&
    other.quote == quote &&
    other.resolvedAt == resolvedAt &&
    other.revisionId == revisionId &&
    other.revisionNumber == revisionNumber &&
    other.source_ == source_ &&
    other.startOffset == startOffset &&
    other.status == status &&
    other.suffix == suffix &&
    other.title == title &&
    other.updatedAt == updatedAt &&
    other.version == version &&
    other.workspaceId == workspaceId &&
    other.workspaceName == workspaceName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (anchorFormat == null ? 0 : anchorFormat!.hashCode) +
    (content.hashCode) +
    (createdAt.hashCode) +
    (documentId == null ? 0 : documentId!.hashCode) +
    (endOffset == null ? 0 : endOffset!.hashCode) +
    (id.hashCode) +
    (ownerId.hashCode) +
    (prefix == null ? 0 : prefix!.hashCode) +
    (projectId == null ? 0 : projectId!.hashCode) +
    (projectName == null ? 0 : projectName!.hashCode) +
    (quote == null ? 0 : quote!.hashCode) +
    (resolvedAt == null ? 0 : resolvedAt!.hashCode) +
    (revisionId == null ? 0 : revisionId!.hashCode) +
    (revisionNumber == null ? 0 : revisionNumber!.hashCode) +
    (source_.hashCode) +
    (startOffset == null ? 0 : startOffset!.hashCode) +
    (status.hashCode) +
    (suffix == null ? 0 : suffix!.hashCode) +
    (title == null ? 0 : title!.hashCode) +
    (updatedAt.hashCode) +
    (version.hashCode) +
    (workspaceId == null ? 0 : workspaceId!.hashCode) +
    (workspaceName == null ? 0 : workspaceName!.hashCode);

  @override
  String toString() => 'PersonalAnnotation[anchorFormat=$anchorFormat, content=$content, createdAt=$createdAt, documentId=$documentId, endOffset=$endOffset, id=$id, ownerId=$ownerId, prefix=$prefix, projectId=$projectId, projectName=$projectName, quote=$quote, resolvedAt=$resolvedAt, revisionId=$revisionId, revisionNumber=$revisionNumber, source_=$source_, startOffset=$startOffset, status=$status, suffix=$suffix, title=$title, updatedAt=$updatedAt, version=$version, workspaceId=$workspaceId, workspaceName=$workspaceName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.anchorFormat != null) {
      json[r'anchor_format'] = this.anchorFormat;
    } else {
      json[r'anchor_format'] = null;
    }
      json[r'content'] = this.content;
      json[r'created_at'] = this.createdAt;
    if (this.documentId != null) {
      json[r'document_id'] = this.documentId;
    } else {
      json[r'document_id'] = null;
    }
    if (this.endOffset != null) {
      json[r'end_offset'] = this.endOffset;
    } else {
      json[r'end_offset'] = null;
    }
      json[r'id'] = this.id;
      json[r'owner_id'] = this.ownerId;
    if (this.prefix != null) {
      json[r'prefix'] = this.prefix;
    } else {
      json[r'prefix'] = null;
    }
    if (this.projectId != null) {
      json[r'project_id'] = this.projectId;
    } else {
      json[r'project_id'] = null;
    }
    if (this.projectName != null) {
      json[r'project_name'] = this.projectName;
    } else {
      json[r'project_name'] = null;
    }
    if (this.quote != null) {
      json[r'quote'] = this.quote;
    } else {
      json[r'quote'] = null;
    }
    if (this.resolvedAt != null) {
      json[r'resolved_at'] = this.resolvedAt;
    } else {
      json[r'resolved_at'] = null;
    }
    if (this.revisionId != null) {
      json[r'revision_id'] = this.revisionId;
    } else {
      json[r'revision_id'] = null;
    }
    if (this.revisionNumber != null) {
      json[r'revision_number'] = this.revisionNumber;
    } else {
      json[r'revision_number'] = null;
    }
      json[r'source'] = this.source_;
    if (this.startOffset != null) {
      json[r'start_offset'] = this.startOffset;
    } else {
      json[r'start_offset'] = null;
    }
      json[r'status'] = this.status;
    if (this.suffix != null) {
      json[r'suffix'] = this.suffix;
    } else {
      json[r'suffix'] = null;
    }
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
      json[r'updated_at'] = this.updatedAt;
      json[r'version'] = this.version;
    if (this.workspaceId != null) {
      json[r'workspace_id'] = this.workspaceId;
    } else {
      json[r'workspace_id'] = null;
    }
    if (this.workspaceName != null) {
      json[r'workspace_name'] = this.workspaceName;
    } else {
      json[r'workspace_name'] = null;
    }
    return json;
  }

  /// Returns a new [PersonalAnnotation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PersonalAnnotation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'anchor_format'), 'Required key "PersonalAnnotation[anchor_format]" is missing from JSON.');
        assert(json.containsKey(r'content'), 'Required key "PersonalAnnotation[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "PersonalAnnotation[content]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "PersonalAnnotation[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "PersonalAnnotation[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'document_id'), 'Required key "PersonalAnnotation[document_id]" is missing from JSON.');
        assert(json.containsKey(r'end_offset'), 'Required key "PersonalAnnotation[end_offset]" is missing from JSON.');
        assert(json.containsKey(r'id'), 'Required key "PersonalAnnotation[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "PersonalAnnotation[id]" has a null value in JSON.');
        assert(json.containsKey(r'owner_id'), 'Required key "PersonalAnnotation[owner_id]" is missing from JSON.');
        assert(json[r'owner_id'] != null, 'Required key "PersonalAnnotation[owner_id]" has a null value in JSON.');
        assert(json.containsKey(r'prefix'), 'Required key "PersonalAnnotation[prefix]" is missing from JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "PersonalAnnotation[project_id]" is missing from JSON.');
        assert(json.containsKey(r'project_name'), 'Required key "PersonalAnnotation[project_name]" is missing from JSON.');
        assert(json.containsKey(r'quote'), 'Required key "PersonalAnnotation[quote]" is missing from JSON.');
        assert(json.containsKey(r'resolved_at'), 'Required key "PersonalAnnotation[resolved_at]" is missing from JSON.');
        assert(json.containsKey(r'revision_id'), 'Required key "PersonalAnnotation[revision_id]" is missing from JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "PersonalAnnotation[revision_number]" is missing from JSON.');
        assert(json.containsKey(r'source'), 'Required key "PersonalAnnotation[source]" is missing from JSON.');
        assert(json[r'source'] != null, 'Required key "PersonalAnnotation[source]" has a null value in JSON.');
        assert(json.containsKey(r'start_offset'), 'Required key "PersonalAnnotation[start_offset]" is missing from JSON.');
        assert(json.containsKey(r'status'), 'Required key "PersonalAnnotation[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "PersonalAnnotation[status]" has a null value in JSON.');
        assert(json.containsKey(r'suffix'), 'Required key "PersonalAnnotation[suffix]" is missing from JSON.');
        assert(json.containsKey(r'title'), 'Required key "PersonalAnnotation[title]" is missing from JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "PersonalAnnotation[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "PersonalAnnotation[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'version'), 'Required key "PersonalAnnotation[version]" is missing from JSON.');
        assert(json[r'version'] != null, 'Required key "PersonalAnnotation[version]" has a null value in JSON.');
        assert(json.containsKey(r'workspace_id'), 'Required key "PersonalAnnotation[workspace_id]" is missing from JSON.');
        assert(json.containsKey(r'workspace_name'), 'Required key "PersonalAnnotation[workspace_name]" is missing from JSON.');
        return true;
      }());

      return PersonalAnnotation(
        anchorFormat: mapValueOfType<int>(json, r'anchor_format'),
        content: mapValueOfType<String>(json, r'content')!,
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        documentId: mapValueOfType<String>(json, r'document_id'),
        endOffset: mapValueOfType<int>(json, r'end_offset'),
        id: mapValueOfType<String>(json, r'id')!,
        ownerId: mapValueOfType<String>(json, r'owner_id')!,
        prefix: mapValueOfType<String>(json, r'prefix'),
        projectId: mapValueOfType<String>(json, r'project_id'),
        projectName: mapValueOfType<String>(json, r'project_name'),
        quote: mapValueOfType<String>(json, r'quote'),
        resolvedAt: mapValueOfType<String>(json, r'resolved_at'),
        revisionId: mapValueOfType<String>(json, r'revision_id'),
        revisionNumber: mapValueOfType<int>(json, r'revision_number'),
        source_: PersonalAnnotationSource_Enum.fromJson(json[r'source'])!,
        startOffset: mapValueOfType<int>(json, r'start_offset'),
        status: PersonalAnnotationStatusEnum.fromJson(json[r'status'])!,
        suffix: mapValueOfType<String>(json, r'suffix'),
        title: mapValueOfType<String>(json, r'title'),
        updatedAt: mapValueOfType<String>(json, r'updated_at')!,
        version: mapValueOfType<int>(json, r'version')!,
        workspaceId: mapValueOfType<String>(json, r'workspace_id'),
        workspaceName: mapValueOfType<String>(json, r'workspace_name'),
      );
    }
    return null;
  }

  static List<PersonalAnnotation> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PersonalAnnotation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PersonalAnnotation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PersonalAnnotation> mapFromJson(dynamic json) {
    final map = <String, PersonalAnnotation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PersonalAnnotation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PersonalAnnotation-objects as value to a dart map
  static Map<String, List<PersonalAnnotation>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PersonalAnnotation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PersonalAnnotation.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'anchor_format',
    'content',
    'created_at',
    'document_id',
    'end_offset',
    'id',
    'owner_id',
    'prefix',
    'project_id',
    'project_name',
    'quote',
    'resolved_at',
    'revision_id',
    'revision_number',
    'source',
    'start_offset',
    'status',
    'suffix',
    'title',
    'updated_at',
    'version',
    'workspace_id',
    'workspace_name',
  };
}


class PersonalAnnotationSource_Enum {
  /// Instantiate a new enum with the provided [value].
  const PersonalAnnotationSource_Enum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const visible = PersonalAnnotationSource_Enum._(r'visible');
  static const hidden = PersonalAnnotationSource_Enum._(r'hidden');
  static const deleted = PersonalAnnotationSource_Enum._(r'deleted');

  /// List of all possible values in this [enum][PersonalAnnotationSource_Enum].
  static const values = <PersonalAnnotationSource_Enum>[
    visible,
    hidden,
    deleted,
  ];

  static PersonalAnnotationSource_Enum? fromJson(dynamic value) => PersonalAnnotationSource_EnumTypeTransformer().decode(value);

  static List<PersonalAnnotationSource_Enum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PersonalAnnotationSource_Enum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PersonalAnnotationSource_Enum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [PersonalAnnotationSource_Enum] to String,
/// and [decode] dynamic data back to [PersonalAnnotationSource_Enum].
class PersonalAnnotationSource_EnumTypeTransformer {
  factory PersonalAnnotationSource_EnumTypeTransformer() => _instance ??= const PersonalAnnotationSource_EnumTypeTransformer._();

  const PersonalAnnotationSource_EnumTypeTransformer._();

  String encode(PersonalAnnotationSource_Enum data) => data.value;

  /// Decodes a [dynamic value][data] to a PersonalAnnotationSource_Enum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  PersonalAnnotationSource_Enum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'visible': return PersonalAnnotationSource_Enum.visible;
        case r'hidden': return PersonalAnnotationSource_Enum.hidden;
        case r'deleted': return PersonalAnnotationSource_Enum.deleted;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [PersonalAnnotationSource_EnumTypeTransformer] instance.
  static PersonalAnnotationSource_EnumTypeTransformer? _instance;
}



class PersonalAnnotationStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const PersonalAnnotationStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const pending = PersonalAnnotationStatusEnum._(r'pending');
  static const resolved = PersonalAnnotationStatusEnum._(r'resolved');

  /// List of all possible values in this [enum][PersonalAnnotationStatusEnum].
  static const values = <PersonalAnnotationStatusEnum>[
    pending,
    resolved,
  ];

  static PersonalAnnotationStatusEnum? fromJson(dynamic value) => PersonalAnnotationStatusEnumTypeTransformer().decode(value);

  static List<PersonalAnnotationStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PersonalAnnotationStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PersonalAnnotationStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [PersonalAnnotationStatusEnum] to String,
/// and [decode] dynamic data back to [PersonalAnnotationStatusEnum].
class PersonalAnnotationStatusEnumTypeTransformer {
  factory PersonalAnnotationStatusEnumTypeTransformer() => _instance ??= const PersonalAnnotationStatusEnumTypeTransformer._();

  const PersonalAnnotationStatusEnumTypeTransformer._();

  String encode(PersonalAnnotationStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a PersonalAnnotationStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  PersonalAnnotationStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'pending': return PersonalAnnotationStatusEnum.pending;
        case r'resolved': return PersonalAnnotationStatusEnum.resolved;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [PersonalAnnotationStatusEnumTypeTransformer] instance.
  static PersonalAnnotationStatusEnumTypeTransformer? _instance;
}


