//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class InstanceStatisticsCounts {
  /// Returns a new [InstanceStatisticsCounts] instance.
  InstanceStatisticsCounts({
    required this.active,
    required this.annotations,
    required this.archived,
    required this.articles,
    required this.attachments,
    required this.auditLogs,
    required this.deletedProjects,
    required this.deprecated,
    required this.draft,
    required this.draftAttachments,
    required this.folders,
    required this.logicalBytes,
    required this.memos,
    required this.messages,
    required this.originalBytes,
    required this.originals,
    required this.personalDrafts,
    required this.projects,
    required this.retainedArticles,
    required this.revisions,
    required this.roomImages,
    required this.rooms,
    required this.shares,
    required this.tokens,
    required this.trash,
    required this.users,
    required this.workspaces,
  });

  /// Minimum value: 0
  int active;

  /// Minimum value: 0
  int annotations;

  /// Minimum value: 0
  int archived;

  /// Minimum value: 0
  int articles;

  /// Minimum value: 0
  int attachments;

  /// Minimum value: 0
  int auditLogs;

  /// Minimum value: 0
  int deletedProjects;

  /// Minimum value: 0
  int deprecated;

  /// Minimum value: 0
  int draft;

  /// Minimum value: 0
  int draftAttachments;

  /// Minimum value: 0
  int folders;

  /// Minimum value: 0
  int logicalBytes;

  /// Minimum value: 0
  int memos;

  /// Minimum value: 0
  int messages;

  /// Minimum value: 0
  int originalBytes;

  /// Minimum value: 0
  int originals;

  /// Minimum value: 0
  int personalDrafts;

  /// Minimum value: 0
  int projects;

  /// Minimum value: 0
  int retainedArticles;

  /// Minimum value: 0
  int revisions;

  /// Minimum value: 0
  int roomImages;

  /// Minimum value: 0
  int rooms;

  /// Minimum value: 0
  int shares;

  /// Minimum value: 0
  int tokens;

  /// Minimum value: 0
  int trash;

  /// Minimum value: 0
  int users;

  /// Minimum value: 0
  int workspaces;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InstanceStatisticsCounts &&
    other.active == active &&
    other.annotations == annotations &&
    other.archived == archived &&
    other.articles == articles &&
    other.attachments == attachments &&
    other.auditLogs == auditLogs &&
    other.deletedProjects == deletedProjects &&
    other.deprecated == deprecated &&
    other.draft == draft &&
    other.draftAttachments == draftAttachments &&
    other.folders == folders &&
    other.logicalBytes == logicalBytes &&
    other.memos == memos &&
    other.messages == messages &&
    other.originalBytes == originalBytes &&
    other.originals == originals &&
    other.personalDrafts == personalDrafts &&
    other.projects == projects &&
    other.retainedArticles == retainedArticles &&
    other.revisions == revisions &&
    other.roomImages == roomImages &&
    other.rooms == rooms &&
    other.shares == shares &&
    other.tokens == tokens &&
    other.trash == trash &&
    other.users == users &&
    other.workspaces == workspaces;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (active.hashCode) +
    (annotations.hashCode) +
    (archived.hashCode) +
    (articles.hashCode) +
    (attachments.hashCode) +
    (auditLogs.hashCode) +
    (deletedProjects.hashCode) +
    (deprecated.hashCode) +
    (draft.hashCode) +
    (draftAttachments.hashCode) +
    (folders.hashCode) +
    (logicalBytes.hashCode) +
    (memos.hashCode) +
    (messages.hashCode) +
    (originalBytes.hashCode) +
    (originals.hashCode) +
    (personalDrafts.hashCode) +
    (projects.hashCode) +
    (retainedArticles.hashCode) +
    (revisions.hashCode) +
    (roomImages.hashCode) +
    (rooms.hashCode) +
    (shares.hashCode) +
    (tokens.hashCode) +
    (trash.hashCode) +
    (users.hashCode) +
    (workspaces.hashCode);

  @override
  String toString() => 'InstanceStatisticsCounts[active=$active, annotations=$annotations, archived=$archived, articles=$articles, attachments=$attachments, auditLogs=$auditLogs, deletedProjects=$deletedProjects, deprecated=$deprecated, draft=$draft, draftAttachments=$draftAttachments, folders=$folders, logicalBytes=$logicalBytes, memos=$memos, messages=$messages, originalBytes=$originalBytes, originals=$originals, personalDrafts=$personalDrafts, projects=$projects, retainedArticles=$retainedArticles, revisions=$revisions, roomImages=$roomImages, rooms=$rooms, shares=$shares, tokens=$tokens, trash=$trash, users=$users, workspaces=$workspaces]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'active'] = this.active;
      json[r'annotations'] = this.annotations;
      json[r'archived'] = this.archived;
      json[r'articles'] = this.articles;
      json[r'attachments'] = this.attachments;
      json[r'audit_logs'] = this.auditLogs;
      json[r'deleted_projects'] = this.deletedProjects;
      json[r'deprecated'] = this.deprecated;
      json[r'draft'] = this.draft;
      json[r'draft_attachments'] = this.draftAttachments;
      json[r'folders'] = this.folders;
      json[r'logical_bytes'] = this.logicalBytes;
      json[r'memos'] = this.memos;
      json[r'messages'] = this.messages;
      json[r'original_bytes'] = this.originalBytes;
      json[r'originals'] = this.originals;
      json[r'personal_drafts'] = this.personalDrafts;
      json[r'projects'] = this.projects;
      json[r'retained_articles'] = this.retainedArticles;
      json[r'revisions'] = this.revisions;
      json[r'room_images'] = this.roomImages;
      json[r'rooms'] = this.rooms;
      json[r'shares'] = this.shares;
      json[r'tokens'] = this.tokens;
      json[r'trash'] = this.trash;
      json[r'users'] = this.users;
      json[r'workspaces'] = this.workspaces;
    return json;
  }

  /// Returns a new [InstanceStatisticsCounts] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InstanceStatisticsCounts? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'active'), 'Required key "InstanceStatisticsCounts[active]" is missing from JSON.');
        assert(json[r'active'] != null, 'Required key "InstanceStatisticsCounts[active]" has a null value in JSON.');
        assert(json.containsKey(r'annotations'), 'Required key "InstanceStatisticsCounts[annotations]" is missing from JSON.');
        assert(json[r'annotations'] != null, 'Required key "InstanceStatisticsCounts[annotations]" has a null value in JSON.');
        assert(json.containsKey(r'archived'), 'Required key "InstanceStatisticsCounts[archived]" is missing from JSON.');
        assert(json[r'archived'] != null, 'Required key "InstanceStatisticsCounts[archived]" has a null value in JSON.');
        assert(json.containsKey(r'articles'), 'Required key "InstanceStatisticsCounts[articles]" is missing from JSON.');
        assert(json[r'articles'] != null, 'Required key "InstanceStatisticsCounts[articles]" has a null value in JSON.');
        assert(json.containsKey(r'attachments'), 'Required key "InstanceStatisticsCounts[attachments]" is missing from JSON.');
        assert(json[r'attachments'] != null, 'Required key "InstanceStatisticsCounts[attachments]" has a null value in JSON.');
        assert(json.containsKey(r'audit_logs'), 'Required key "InstanceStatisticsCounts[audit_logs]" is missing from JSON.');
        assert(json[r'audit_logs'] != null, 'Required key "InstanceStatisticsCounts[audit_logs]" has a null value in JSON.');
        assert(json.containsKey(r'deleted_projects'), 'Required key "InstanceStatisticsCounts[deleted_projects]" is missing from JSON.');
        assert(json[r'deleted_projects'] != null, 'Required key "InstanceStatisticsCounts[deleted_projects]" has a null value in JSON.');
        assert(json.containsKey(r'deprecated'), 'Required key "InstanceStatisticsCounts[deprecated]" is missing from JSON.');
        assert(json[r'deprecated'] != null, 'Required key "InstanceStatisticsCounts[deprecated]" has a null value in JSON.');
        assert(json.containsKey(r'draft'), 'Required key "InstanceStatisticsCounts[draft]" is missing from JSON.');
        assert(json[r'draft'] != null, 'Required key "InstanceStatisticsCounts[draft]" has a null value in JSON.');
        assert(json.containsKey(r'draft_attachments'), 'Required key "InstanceStatisticsCounts[draft_attachments]" is missing from JSON.');
        assert(json[r'draft_attachments'] != null, 'Required key "InstanceStatisticsCounts[draft_attachments]" has a null value in JSON.');
        assert(json.containsKey(r'folders'), 'Required key "InstanceStatisticsCounts[folders]" is missing from JSON.');
        assert(json[r'folders'] != null, 'Required key "InstanceStatisticsCounts[folders]" has a null value in JSON.');
        assert(json.containsKey(r'logical_bytes'), 'Required key "InstanceStatisticsCounts[logical_bytes]" is missing from JSON.');
        assert(json[r'logical_bytes'] != null, 'Required key "InstanceStatisticsCounts[logical_bytes]" has a null value in JSON.');
        assert(json.containsKey(r'memos'), 'Required key "InstanceStatisticsCounts[memos]" is missing from JSON.');
        assert(json[r'memos'] != null, 'Required key "InstanceStatisticsCounts[memos]" has a null value in JSON.');
        assert(json.containsKey(r'messages'), 'Required key "InstanceStatisticsCounts[messages]" is missing from JSON.');
        assert(json[r'messages'] != null, 'Required key "InstanceStatisticsCounts[messages]" has a null value in JSON.');
        assert(json.containsKey(r'original_bytes'), 'Required key "InstanceStatisticsCounts[original_bytes]" is missing from JSON.');
        assert(json[r'original_bytes'] != null, 'Required key "InstanceStatisticsCounts[original_bytes]" has a null value in JSON.');
        assert(json.containsKey(r'originals'), 'Required key "InstanceStatisticsCounts[originals]" is missing from JSON.');
        assert(json[r'originals'] != null, 'Required key "InstanceStatisticsCounts[originals]" has a null value in JSON.');
        assert(json.containsKey(r'personal_drafts'), 'Required key "InstanceStatisticsCounts[personal_drafts]" is missing from JSON.');
        assert(json[r'personal_drafts'] != null, 'Required key "InstanceStatisticsCounts[personal_drafts]" has a null value in JSON.');
        assert(json.containsKey(r'projects'), 'Required key "InstanceStatisticsCounts[projects]" is missing from JSON.');
        assert(json[r'projects'] != null, 'Required key "InstanceStatisticsCounts[projects]" has a null value in JSON.');
        assert(json.containsKey(r'retained_articles'), 'Required key "InstanceStatisticsCounts[retained_articles]" is missing from JSON.');
        assert(json[r'retained_articles'] != null, 'Required key "InstanceStatisticsCounts[retained_articles]" has a null value in JSON.');
        assert(json.containsKey(r'revisions'), 'Required key "InstanceStatisticsCounts[revisions]" is missing from JSON.');
        assert(json[r'revisions'] != null, 'Required key "InstanceStatisticsCounts[revisions]" has a null value in JSON.');
        assert(json.containsKey(r'room_images'), 'Required key "InstanceStatisticsCounts[room_images]" is missing from JSON.');
        assert(json[r'room_images'] != null, 'Required key "InstanceStatisticsCounts[room_images]" has a null value in JSON.');
        assert(json.containsKey(r'rooms'), 'Required key "InstanceStatisticsCounts[rooms]" is missing from JSON.');
        assert(json[r'rooms'] != null, 'Required key "InstanceStatisticsCounts[rooms]" has a null value in JSON.');
        assert(json.containsKey(r'shares'), 'Required key "InstanceStatisticsCounts[shares]" is missing from JSON.');
        assert(json[r'shares'] != null, 'Required key "InstanceStatisticsCounts[shares]" has a null value in JSON.');
        assert(json.containsKey(r'tokens'), 'Required key "InstanceStatisticsCounts[tokens]" is missing from JSON.');
        assert(json[r'tokens'] != null, 'Required key "InstanceStatisticsCounts[tokens]" has a null value in JSON.');
        assert(json.containsKey(r'trash'), 'Required key "InstanceStatisticsCounts[trash]" is missing from JSON.');
        assert(json[r'trash'] != null, 'Required key "InstanceStatisticsCounts[trash]" has a null value in JSON.');
        assert(json.containsKey(r'users'), 'Required key "InstanceStatisticsCounts[users]" is missing from JSON.');
        assert(json[r'users'] != null, 'Required key "InstanceStatisticsCounts[users]" has a null value in JSON.');
        assert(json.containsKey(r'workspaces'), 'Required key "InstanceStatisticsCounts[workspaces]" is missing from JSON.');
        assert(json[r'workspaces'] != null, 'Required key "InstanceStatisticsCounts[workspaces]" has a null value in JSON.');
        return true;
      }());

      return InstanceStatisticsCounts(
        active: mapValueOfType<int>(json, r'active')!,
        annotations: mapValueOfType<int>(json, r'annotations')!,
        archived: mapValueOfType<int>(json, r'archived')!,
        articles: mapValueOfType<int>(json, r'articles')!,
        attachments: mapValueOfType<int>(json, r'attachments')!,
        auditLogs: mapValueOfType<int>(json, r'audit_logs')!,
        deletedProjects: mapValueOfType<int>(json, r'deleted_projects')!,
        deprecated: mapValueOfType<int>(json, r'deprecated')!,
        draft: mapValueOfType<int>(json, r'draft')!,
        draftAttachments: mapValueOfType<int>(json, r'draft_attachments')!,
        folders: mapValueOfType<int>(json, r'folders')!,
        logicalBytes: mapValueOfType<int>(json, r'logical_bytes')!,
        memos: mapValueOfType<int>(json, r'memos')!,
        messages: mapValueOfType<int>(json, r'messages')!,
        originalBytes: mapValueOfType<int>(json, r'original_bytes')!,
        originals: mapValueOfType<int>(json, r'originals')!,
        personalDrafts: mapValueOfType<int>(json, r'personal_drafts')!,
        projects: mapValueOfType<int>(json, r'projects')!,
        retainedArticles: mapValueOfType<int>(json, r'retained_articles')!,
        revisions: mapValueOfType<int>(json, r'revisions')!,
        roomImages: mapValueOfType<int>(json, r'room_images')!,
        rooms: mapValueOfType<int>(json, r'rooms')!,
        shares: mapValueOfType<int>(json, r'shares')!,
        tokens: mapValueOfType<int>(json, r'tokens')!,
        trash: mapValueOfType<int>(json, r'trash')!,
        users: mapValueOfType<int>(json, r'users')!,
        workspaces: mapValueOfType<int>(json, r'workspaces')!,
      );
    }
    return null;
  }

  static List<InstanceStatisticsCounts> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InstanceStatisticsCounts>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InstanceStatisticsCounts.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InstanceStatisticsCounts> mapFromJson(dynamic json) {
    final map = <String, InstanceStatisticsCounts>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InstanceStatisticsCounts.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InstanceStatisticsCounts-objects as value to a dart map
  static Map<String, List<InstanceStatisticsCounts>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InstanceStatisticsCounts>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InstanceStatisticsCounts.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'active',
    'annotations',
    'archived',
    'articles',
    'attachments',
    'audit_logs',
    'deleted_projects',
    'deprecated',
    'draft',
    'draft_attachments',
    'folders',
    'logical_bytes',
    'memos',
    'messages',
    'original_bytes',
    'originals',
    'personal_drafts',
    'projects',
    'retained_articles',
    'revisions',
    'room_images',
    'rooms',
    'shares',
    'tokens',
    'trash',
    'users',
    'workspaces',
  };
}

