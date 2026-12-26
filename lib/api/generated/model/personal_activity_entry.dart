//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PersonalActivityEntry {
  /// Returns a new [PersonalActivityEntry] instance.
  PersonalActivityEntry({
    required this.action,
    required this.clientIp,
    required this.createdAt,
    required this.documentId,
    required this.id,
    required this.kind,
    required this.projectId,
    required this.projectName,
    required this.revisionId,
    required this.source_,
    required this.target,
    required this.tokenId,
    required this.tokenName,
  });

  String action;

  String? clientIp;

  String createdAt;

  String? documentId;

  String id;

  String kind;

  String? projectId;

  String? projectName;

  String? revisionId;

  PersonalActivityEntrySource_Enum source_;

  String? target;

  String? tokenId;

  String? tokenName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PersonalActivityEntry &&
    other.action == action &&
    other.clientIp == clientIp &&
    other.createdAt == createdAt &&
    other.documentId == documentId &&
    other.id == id &&
    other.kind == kind &&
    other.projectId == projectId &&
    other.projectName == projectName &&
    other.revisionId == revisionId &&
    other.source_ == source_ &&
    other.target == target &&
    other.tokenId == tokenId &&
    other.tokenName == tokenName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (action.hashCode) +
    (clientIp == null ? 0 : clientIp!.hashCode) +
    (createdAt.hashCode) +
    (documentId == null ? 0 : documentId!.hashCode) +
    (id.hashCode) +
    (kind.hashCode) +
    (projectId == null ? 0 : projectId!.hashCode) +
    (projectName == null ? 0 : projectName!.hashCode) +
    (revisionId == null ? 0 : revisionId!.hashCode) +
    (source_.hashCode) +
    (target == null ? 0 : target!.hashCode) +
    (tokenId == null ? 0 : tokenId!.hashCode) +
    (tokenName == null ? 0 : tokenName!.hashCode);

  @override
  String toString() => 'PersonalActivityEntry[action=$action, clientIp=$clientIp, createdAt=$createdAt, documentId=$documentId, id=$id, kind=$kind, projectId=$projectId, projectName=$projectName, revisionId=$revisionId, source_=$source_, target=$target, tokenId=$tokenId, tokenName=$tokenName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'action'] = this.action;
    if (this.clientIp != null) {
      json[r'client_ip'] = this.clientIp;
    } else {
      json[r'client_ip'] = null;
    }
      json[r'created_at'] = this.createdAt;
    if (this.documentId != null) {
      json[r'document_id'] = this.documentId;
    } else {
      json[r'document_id'] = null;
    }
      json[r'id'] = this.id;
      json[r'kind'] = this.kind;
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
    if (this.revisionId != null) {
      json[r'revision_id'] = this.revisionId;
    } else {
      json[r'revision_id'] = null;
    }
      json[r'source'] = this.source_;
    if (this.target != null) {
      json[r'target'] = this.target;
    } else {
      json[r'target'] = null;
    }
    if (this.tokenId != null) {
      json[r'token_id'] = this.tokenId;
    } else {
      json[r'token_id'] = null;
    }
    if (this.tokenName != null) {
      json[r'token_name'] = this.tokenName;
    } else {
      json[r'token_name'] = null;
    }
    return json;
  }

  /// Returns a new [PersonalActivityEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PersonalActivityEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'action'), 'Required key "PersonalActivityEntry[action]" is missing from JSON.');
        assert(json[r'action'] != null, 'Required key "PersonalActivityEntry[action]" has a null value in JSON.');
        assert(json.containsKey(r'client_ip'), 'Required key "PersonalActivityEntry[client_ip]" is missing from JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "PersonalActivityEntry[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "PersonalActivityEntry[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'document_id'), 'Required key "PersonalActivityEntry[document_id]" is missing from JSON.');
        assert(json.containsKey(r'id'), 'Required key "PersonalActivityEntry[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "PersonalActivityEntry[id]" has a null value in JSON.');
        assert(json.containsKey(r'kind'), 'Required key "PersonalActivityEntry[kind]" is missing from JSON.');
        assert(json[r'kind'] != null, 'Required key "PersonalActivityEntry[kind]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "PersonalActivityEntry[project_id]" is missing from JSON.');
        assert(json.containsKey(r'project_name'), 'Required key "PersonalActivityEntry[project_name]" is missing from JSON.');
        assert(json.containsKey(r'revision_id'), 'Required key "PersonalActivityEntry[revision_id]" is missing from JSON.');
        assert(json.containsKey(r'source'), 'Required key "PersonalActivityEntry[source]" is missing from JSON.');
        assert(json[r'source'] != null, 'Required key "PersonalActivityEntry[source]" has a null value in JSON.');
        assert(json.containsKey(r'target'), 'Required key "PersonalActivityEntry[target]" is missing from JSON.');
        assert(json.containsKey(r'token_id'), 'Required key "PersonalActivityEntry[token_id]" is missing from JSON.');
        assert(json.containsKey(r'token_name'), 'Required key "PersonalActivityEntry[token_name]" is missing from JSON.');
        return true;
      }());

      return PersonalActivityEntry(
        action: mapValueOfType<String>(json, r'action')!,
        clientIp: mapValueOfType<String>(json, r'client_ip'),
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        documentId: mapValueOfType<String>(json, r'document_id'),
        id: mapValueOfType<String>(json, r'id')!,
        kind: mapValueOfType<String>(json, r'kind')!,
        projectId: mapValueOfType<String>(json, r'project_id'),
        projectName: mapValueOfType<String>(json, r'project_name'),
        revisionId: mapValueOfType<String>(json, r'revision_id'),
        source_: PersonalActivityEntrySource_Enum.fromJson(json[r'source'])!,
        target: mapValueOfType<String>(json, r'target'),
        tokenId: mapValueOfType<String>(json, r'token_id'),
        tokenName: mapValueOfType<String>(json, r'token_name'),
      );
    }
    return null;
  }

  static List<PersonalActivityEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PersonalActivityEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PersonalActivityEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PersonalActivityEntry> mapFromJson(dynamic json) {
    final map = <String, PersonalActivityEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PersonalActivityEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PersonalActivityEntry-objects as value to a dart map
  static Map<String, List<PersonalActivityEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PersonalActivityEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PersonalActivityEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'action',
    'client_ip',
    'created_at',
    'document_id',
    'id',
    'kind',
    'project_id',
    'project_name',
    'revision_id',
    'source',
    'target',
    'token_id',
    'token_name',
  };
}


class PersonalActivityEntrySource_Enum {
  /// Instantiate a new enum with the provided [value].
  const PersonalActivityEntrySource_Enum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const session = PersonalActivityEntrySource_Enum._(r'session');
  static const token = PersonalActivityEntrySource_Enum._(r'token');
  static const unknown = PersonalActivityEntrySource_Enum._(r'unknown');

  /// List of all possible values in this [enum][PersonalActivityEntrySource_Enum].
  static const values = <PersonalActivityEntrySource_Enum>[
    session,
    token,
    unknown,
  ];

  static PersonalActivityEntrySource_Enum? fromJson(dynamic value) => PersonalActivityEntrySource_EnumTypeTransformer().decode(value);

  static List<PersonalActivityEntrySource_Enum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PersonalActivityEntrySource_Enum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PersonalActivityEntrySource_Enum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [PersonalActivityEntrySource_Enum] to String,
/// and [decode] dynamic data back to [PersonalActivityEntrySource_Enum].
class PersonalActivityEntrySource_EnumTypeTransformer {
  factory PersonalActivityEntrySource_EnumTypeTransformer() => _instance ??= const PersonalActivityEntrySource_EnumTypeTransformer._();

  const PersonalActivityEntrySource_EnumTypeTransformer._();

  String encode(PersonalActivityEntrySource_Enum data) => data.value;

  /// Decodes a [dynamic value][data] to a PersonalActivityEntrySource_Enum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  PersonalActivityEntrySource_Enum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'session': return PersonalActivityEntrySource_Enum.session;
        case r'token': return PersonalActivityEntrySource_Enum.token;
        case r'unknown': return PersonalActivityEntrySource_Enum.unknown;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [PersonalActivityEntrySource_EnumTypeTransformer] instance.
  static PersonalActivityEntrySource_EnumTypeTransformer? _instance;
}


