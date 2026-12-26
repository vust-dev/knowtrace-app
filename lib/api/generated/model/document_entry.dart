//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DocumentEntry {
  /// Returns a new [DocumentEntry] instance.
  DocumentEntry({
    required this.author,
    required this.avatar,
    required this.createdAt,
    required this.createdBy,
    this.creatorId,
    required this.currentRevisionId,
    required this.deletedAt,
    required this.folderId,
    required this.id,
    required this.lastAction,
    required this.lastActor,
    required this.lastActorAvatar,
    required this.lastActorId,
    this.links = const [],
    required this.productVersion,
    required this.projectId,
    this.referenceImpact = const [],
    required this.revisionNumber,
    this.sharingImpact = const [],
    this.sortOrder,
    required this.status,
    this.tags = const [],
    required this.title,
    required this.updatedAt,
  });

  String author;

  String? avatar;

  String createdAt;

  String createdBy;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? creatorId;

  String currentRevisionId;

  String? deletedAt;

  String? folderId;

  String id;

  String? lastAction;

  String? lastActor;

  String? lastActorAvatar;

  String? lastActorId;

  List<Link> links;

  String productVersion;

  String projectId;

  List<DocumentEntryReferenceImpactInner> referenceImpact;

  int revisionNumber;

  List<KnowledgeSource> sharingImpact;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? sortOrder;

  String status;

  List<String> tags;

  String title;

  String updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DocumentEntry &&
    other.author == author &&
    other.avatar == avatar &&
    other.createdAt == createdAt &&
    other.createdBy == createdBy &&
    other.creatorId == creatorId &&
    other.currentRevisionId == currentRevisionId &&
    other.deletedAt == deletedAt &&
    other.folderId == folderId &&
    other.id == id &&
    other.lastAction == lastAction &&
    other.lastActor == lastActor &&
    other.lastActorAvatar == lastActorAvatar &&
    other.lastActorId == lastActorId &&
    _deepEquality.equals(other.links, links) &&
    other.productVersion == productVersion &&
    other.projectId == projectId &&
    _deepEquality.equals(other.referenceImpact, referenceImpact) &&
    other.revisionNumber == revisionNumber &&
    _deepEquality.equals(other.sharingImpact, sharingImpact) &&
    other.sortOrder == sortOrder &&
    other.status == status &&
    _deepEquality.equals(other.tags, tags) &&
    other.title == title &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (author.hashCode) +
    (avatar == null ? 0 : avatar!.hashCode) +
    (createdAt.hashCode) +
    (createdBy.hashCode) +
    (creatorId == null ? 0 : creatorId!.hashCode) +
    (currentRevisionId.hashCode) +
    (deletedAt == null ? 0 : deletedAt!.hashCode) +
    (folderId == null ? 0 : folderId!.hashCode) +
    (id.hashCode) +
    (lastAction == null ? 0 : lastAction!.hashCode) +
    (lastActor == null ? 0 : lastActor!.hashCode) +
    (lastActorAvatar == null ? 0 : lastActorAvatar!.hashCode) +
    (lastActorId == null ? 0 : lastActorId!.hashCode) +
    (links.hashCode) +
    (productVersion.hashCode) +
    (projectId.hashCode) +
    (referenceImpact.hashCode) +
    (revisionNumber.hashCode) +
    (sharingImpact.hashCode) +
    (sortOrder == null ? 0 : sortOrder!.hashCode) +
    (status.hashCode) +
    (tags.hashCode) +
    (title.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'DocumentEntry[author=$author, avatar=$avatar, createdAt=$createdAt, createdBy=$createdBy, creatorId=$creatorId, currentRevisionId=$currentRevisionId, deletedAt=$deletedAt, folderId=$folderId, id=$id, lastAction=$lastAction, lastActor=$lastActor, lastActorAvatar=$lastActorAvatar, lastActorId=$lastActorId, links=$links, productVersion=$productVersion, projectId=$projectId, referenceImpact=$referenceImpact, revisionNumber=$revisionNumber, sharingImpact=$sharingImpact, sortOrder=$sortOrder, status=$status, tags=$tags, title=$title, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'author'] = this.author;
    if (this.avatar != null) {
      json[r'avatar'] = this.avatar;
    } else {
      json[r'avatar'] = null;
    }
      json[r'created_at'] = this.createdAt;
      json[r'created_by'] = this.createdBy;
    if (this.creatorId != null) {
      json[r'creator_id'] = this.creatorId;
    } else {
      json[r'creator_id'] = null;
    }
      json[r'current_revision_id'] = this.currentRevisionId;
    if (this.deletedAt != null) {
      json[r'deleted_at'] = this.deletedAt;
    } else {
      json[r'deleted_at'] = null;
    }
    if (this.folderId != null) {
      json[r'folder_id'] = this.folderId;
    } else {
      json[r'folder_id'] = null;
    }
      json[r'id'] = this.id;
    if (this.lastAction != null) {
      json[r'last_action'] = this.lastAction;
    } else {
      json[r'last_action'] = null;
    }
    if (this.lastActor != null) {
      json[r'last_actor'] = this.lastActor;
    } else {
      json[r'last_actor'] = null;
    }
    if (this.lastActorAvatar != null) {
      json[r'last_actor_avatar'] = this.lastActorAvatar;
    } else {
      json[r'last_actor_avatar'] = null;
    }
    if (this.lastActorId != null) {
      json[r'last_actor_id'] = this.lastActorId;
    } else {
      json[r'last_actor_id'] = null;
    }
      json[r'links'] = this.links;
      json[r'product_version'] = this.productVersion;
      json[r'project_id'] = this.projectId;
      json[r'reference_impact'] = this.referenceImpact;
      json[r'revision_number'] = this.revisionNumber;
      json[r'sharing_impact'] = this.sharingImpact;
    if (this.sortOrder != null) {
      json[r'sort_order'] = this.sortOrder;
    } else {
      json[r'sort_order'] = null;
    }
      json[r'status'] = this.status;
      json[r'tags'] = this.tags;
      json[r'title'] = this.title;
      json[r'updated_at'] = this.updatedAt;
    return json;
  }

  /// Returns a new [DocumentEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DocumentEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'author'), 'Required key "DocumentEntry[author]" is missing from JSON.');
        assert(json[r'author'] != null, 'Required key "DocumentEntry[author]" has a null value in JSON.');
        assert(json.containsKey(r'avatar'), 'Required key "DocumentEntry[avatar]" is missing from JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "DocumentEntry[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "DocumentEntry[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'created_by'), 'Required key "DocumentEntry[created_by]" is missing from JSON.');
        assert(json[r'created_by'] != null, 'Required key "DocumentEntry[created_by]" has a null value in JSON.');
        assert(json.containsKey(r'current_revision_id'), 'Required key "DocumentEntry[current_revision_id]" is missing from JSON.');
        assert(json[r'current_revision_id'] != null, 'Required key "DocumentEntry[current_revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'deleted_at'), 'Required key "DocumentEntry[deleted_at]" is missing from JSON.');
        assert(json.containsKey(r'folder_id'), 'Required key "DocumentEntry[folder_id]" is missing from JSON.');
        assert(json.containsKey(r'id'), 'Required key "DocumentEntry[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "DocumentEntry[id]" has a null value in JSON.');
        assert(json.containsKey(r'last_action'), 'Required key "DocumentEntry[last_action]" is missing from JSON.');
        assert(json.containsKey(r'last_actor'), 'Required key "DocumentEntry[last_actor]" is missing from JSON.');
        assert(json.containsKey(r'last_actor_avatar'), 'Required key "DocumentEntry[last_actor_avatar]" is missing from JSON.');
        assert(json.containsKey(r'last_actor_id'), 'Required key "DocumentEntry[last_actor_id]" is missing from JSON.');
        assert(json.containsKey(r'links'), 'Required key "DocumentEntry[links]" is missing from JSON.');
        assert(json[r'links'] != null, 'Required key "DocumentEntry[links]" has a null value in JSON.');
        assert(json.containsKey(r'product_version'), 'Required key "DocumentEntry[product_version]" is missing from JSON.');
        assert(json[r'product_version'] != null, 'Required key "DocumentEntry[product_version]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "DocumentEntry[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "DocumentEntry[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "DocumentEntry[revision_number]" is missing from JSON.');
        assert(json[r'revision_number'] != null, 'Required key "DocumentEntry[revision_number]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "DocumentEntry[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "DocumentEntry[status]" has a null value in JSON.');
        assert(json.containsKey(r'tags'), 'Required key "DocumentEntry[tags]" is missing from JSON.');
        assert(json[r'tags'] != null, 'Required key "DocumentEntry[tags]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "DocumentEntry[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "DocumentEntry[title]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "DocumentEntry[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "DocumentEntry[updated_at]" has a null value in JSON.');
        return true;
      }());

      return DocumentEntry(
        author: mapValueOfType<String>(json, r'author')!,
        avatar: mapValueOfType<String>(json, r'avatar'),
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        createdBy: mapValueOfType<String>(json, r'created_by')!,
        creatorId: mapValueOfType<String>(json, r'creator_id'),
        currentRevisionId: mapValueOfType<String>(json, r'current_revision_id')!,
        deletedAt: mapValueOfType<String>(json, r'deleted_at'),
        folderId: mapValueOfType<String>(json, r'folder_id'),
        id: mapValueOfType<String>(json, r'id')!,
        lastAction: mapValueOfType<String>(json, r'last_action'),
        lastActor: mapValueOfType<String>(json, r'last_actor'),
        lastActorAvatar: mapValueOfType<String>(json, r'last_actor_avatar'),
        lastActorId: mapValueOfType<String>(json, r'last_actor_id'),
        links: Link.listFromJson(json[r'links']),
        productVersion: mapValueOfType<String>(json, r'product_version')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        referenceImpact: DocumentEntryReferenceImpactInner.listFromJson(json[r'reference_impact']),
        revisionNumber: mapValueOfType<int>(json, r'revision_number')!,
        sharingImpact: KnowledgeSource.listFromJson(json[r'sharing_impact']),
        sortOrder: mapValueOfType<int>(json, r'sort_order'),
        status: mapValueOfType<String>(json, r'status')!,
        tags: json[r'tags'] is Iterable
            ? (json[r'tags'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        title: mapValueOfType<String>(json, r'title')!,
        updatedAt: mapValueOfType<String>(json, r'updated_at')!,
      );
    }
    return null;
  }

  static List<DocumentEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DocumentEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DocumentEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DocumentEntry> mapFromJson(dynamic json) {
    final map = <String, DocumentEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DocumentEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DocumentEntry-objects as value to a dart map
  static Map<String, List<DocumentEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<DocumentEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DocumentEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'author',
    'avatar',
    'created_at',
    'created_by',
    'current_revision_id',
    'deleted_at',
    'folder_id',
    'id',
    'last_action',
    'last_actor',
    'last_actor_avatar',
    'last_actor_id',
    'links',
    'product_version',
    'project_id',
    'revision_number',
    'status',
    'tags',
    'title',
    'updated_at',
  };
}

