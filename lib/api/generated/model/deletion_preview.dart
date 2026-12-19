//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DeletionPreview {
  /// Returns a new [DeletionPreview] instance.
  DeletionPreview({
    required this.attachments,
    this.blockedSpaces = const [],
    required this.documents,
    required this.draftFiles,
    required this.drafts,
    required this.memberships,
    required this.memos,
    required this.revisions,
    required this.roles,
    required this.token,
  });

  int attachments;

  List<HandoverSpace> blockedSpaces;

  int documents;

  int draftFiles;

  int drafts;

  int memberships;

  int memos;

  int revisions;

  int roles;

  String token;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DeletionPreview &&
    other.attachments == attachments &&
    _deepEquality.equals(other.blockedSpaces, blockedSpaces) &&
    other.documents == documents &&
    other.draftFiles == draftFiles &&
    other.drafts == drafts &&
    other.memberships == memberships &&
    other.memos == memos &&
    other.revisions == revisions &&
    other.roles == roles &&
    other.token == token;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (attachments.hashCode) +
    (blockedSpaces.hashCode) +
    (documents.hashCode) +
    (draftFiles.hashCode) +
    (drafts.hashCode) +
    (memberships.hashCode) +
    (memos.hashCode) +
    (revisions.hashCode) +
    (roles.hashCode) +
    (token.hashCode);

  @override
  String toString() => 'DeletionPreview[attachments=$attachments, blockedSpaces=$blockedSpaces, documents=$documents, draftFiles=$draftFiles, drafts=$drafts, memberships=$memberships, memos=$memos, revisions=$revisions, roles=$roles, token=$token]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'attachments'] = this.attachments;
      json[r'blocked_spaces'] = this.blockedSpaces;
      json[r'documents'] = this.documents;
      json[r'draft_files'] = this.draftFiles;
      json[r'drafts'] = this.drafts;
      json[r'memberships'] = this.memberships;
      json[r'memos'] = this.memos;
      json[r'revisions'] = this.revisions;
      json[r'roles'] = this.roles;
      json[r'token'] = this.token;
    return json;
  }

  /// Returns a new [DeletionPreview] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DeletionPreview? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'attachments'), 'Required key "DeletionPreview[attachments]" is missing from JSON.');
        assert(json[r'attachments'] != null, 'Required key "DeletionPreview[attachments]" has a null value in JSON.');
        assert(json.containsKey(r'blocked_spaces'), 'Required key "DeletionPreview[blocked_spaces]" is missing from JSON.');
        assert(json[r'blocked_spaces'] != null, 'Required key "DeletionPreview[blocked_spaces]" has a null value in JSON.');
        assert(json.containsKey(r'documents'), 'Required key "DeletionPreview[documents]" is missing from JSON.');
        assert(json[r'documents'] != null, 'Required key "DeletionPreview[documents]" has a null value in JSON.');
        assert(json.containsKey(r'draft_files'), 'Required key "DeletionPreview[draft_files]" is missing from JSON.');
        assert(json[r'draft_files'] != null, 'Required key "DeletionPreview[draft_files]" has a null value in JSON.');
        assert(json.containsKey(r'drafts'), 'Required key "DeletionPreview[drafts]" is missing from JSON.');
        assert(json[r'drafts'] != null, 'Required key "DeletionPreview[drafts]" has a null value in JSON.');
        assert(json.containsKey(r'memberships'), 'Required key "DeletionPreview[memberships]" is missing from JSON.');
        assert(json[r'memberships'] != null, 'Required key "DeletionPreview[memberships]" has a null value in JSON.');
        assert(json.containsKey(r'memos'), 'Required key "DeletionPreview[memos]" is missing from JSON.');
        assert(json[r'memos'] != null, 'Required key "DeletionPreview[memos]" has a null value in JSON.');
        assert(json.containsKey(r'revisions'), 'Required key "DeletionPreview[revisions]" is missing from JSON.');
        assert(json[r'revisions'] != null, 'Required key "DeletionPreview[revisions]" has a null value in JSON.');
        assert(json.containsKey(r'roles'), 'Required key "DeletionPreview[roles]" is missing from JSON.');
        assert(json[r'roles'] != null, 'Required key "DeletionPreview[roles]" has a null value in JSON.');
        assert(json.containsKey(r'token'), 'Required key "DeletionPreview[token]" is missing from JSON.');
        assert(json[r'token'] != null, 'Required key "DeletionPreview[token]" has a null value in JSON.');
        return true;
      }());

      return DeletionPreview(
        attachments: mapValueOfType<int>(json, r'attachments')!,
        blockedSpaces: HandoverSpace.listFromJson(json[r'blocked_spaces']),
        documents: mapValueOfType<int>(json, r'documents')!,
        draftFiles: mapValueOfType<int>(json, r'draft_files')!,
        drafts: mapValueOfType<int>(json, r'drafts')!,
        memberships: mapValueOfType<int>(json, r'memberships')!,
        memos: mapValueOfType<int>(json, r'memos')!,
        revisions: mapValueOfType<int>(json, r'revisions')!,
        roles: mapValueOfType<int>(json, r'roles')!,
        token: mapValueOfType<String>(json, r'token')!,
      );
    }
    return null;
  }

  static List<DeletionPreview> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DeletionPreview>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DeletionPreview.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DeletionPreview> mapFromJson(dynamic json) {
    final map = <String, DeletionPreview>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DeletionPreview.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DeletionPreview-objects as value to a dart map
  static Map<String, List<DeletionPreview>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<DeletionPreview>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DeletionPreview.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'attachments',
    'blocked_spaces',
    'documents',
    'draft_files',
    'drafts',
    'memberships',
    'memos',
    'revisions',
    'roles',
    'token',
  };
}

