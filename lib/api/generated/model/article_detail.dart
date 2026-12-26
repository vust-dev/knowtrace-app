//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ArticleDetail {
  /// Returns a new [ArticleDetail] instance.
  ArticleDetail({
    required this.author,
    required this.avatar,
    this.backlinks = const [],
    required this.changeSummary,
    required this.content,
    required this.createdAt,
    required this.createdBy,
    required this.currentRevisionId,
    required this.deletedAt,
    this.draft,
    this.draftMeta,
    required this.effectiveAt,
    required this.folderId,
    required this.id,
    this.imageSizes = const {},
    this.links = const [],
    required this.productVersion,
    required this.projectId,
    required this.revisionNumber,
    required this.status,
    this.tags = const [],
    required this.title,
    required this.updatedAt,
  });

  String author;

  String? avatar;

  List<DocumentReference> backlinks;

  String changeSummary;

  String content;

  String createdAt;

  String createdBy;

  String currentRevisionId;

  String? deletedAt;

  Save? draft;

  DraftMeta? draftMeta;

  String? effectiveAt;

  String? folderId;

  String id;

  /// 正文附件 ID 到原图 [宽, 高] 的映射，单位为像素。未提供尺寸时按实际图片展示。
  Map<String, List<int>> imageSizes;

  List<Link> links;

  String productVersion;

  String projectId;

  int revisionNumber;

  String status;

  List<String> tags;

  String title;

  String updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ArticleDetail &&
    other.author == author &&
    other.avatar == avatar &&
    _deepEquality.equals(other.backlinks, backlinks) &&
    other.changeSummary == changeSummary &&
    other.content == content &&
    other.createdAt == createdAt &&
    other.createdBy == createdBy &&
    other.currentRevisionId == currentRevisionId &&
    other.deletedAt == deletedAt &&
    other.draft == draft &&
    other.draftMeta == draftMeta &&
    other.effectiveAt == effectiveAt &&
    other.folderId == folderId &&
    other.id == id &&
    _deepEquality.equals(other.imageSizes, imageSizes) &&
    _deepEquality.equals(other.links, links) &&
    other.productVersion == productVersion &&
    other.projectId == projectId &&
    other.revisionNumber == revisionNumber &&
    other.status == status &&
    _deepEquality.equals(other.tags, tags) &&
    other.title == title &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (author.hashCode) +
    (avatar == null ? 0 : avatar!.hashCode) +
    (backlinks.hashCode) +
    (changeSummary.hashCode) +
    (content.hashCode) +
    (createdAt.hashCode) +
    (createdBy.hashCode) +
    (currentRevisionId.hashCode) +
    (deletedAt == null ? 0 : deletedAt!.hashCode) +
    (draft == null ? 0 : draft!.hashCode) +
    (draftMeta == null ? 0 : draftMeta!.hashCode) +
    (effectiveAt == null ? 0 : effectiveAt!.hashCode) +
    (folderId == null ? 0 : folderId!.hashCode) +
    (id.hashCode) +
    (imageSizes.hashCode) +
    (links.hashCode) +
    (productVersion.hashCode) +
    (projectId.hashCode) +
    (revisionNumber.hashCode) +
    (status.hashCode) +
    (tags.hashCode) +
    (title.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'ArticleDetail[author=$author, avatar=$avatar, backlinks=$backlinks, changeSummary=$changeSummary, content=$content, createdAt=$createdAt, createdBy=$createdBy, currentRevisionId=$currentRevisionId, deletedAt=$deletedAt, draft=$draft, draftMeta=$draftMeta, effectiveAt=$effectiveAt, folderId=$folderId, id=$id, imageSizes=$imageSizes, links=$links, productVersion=$productVersion, projectId=$projectId, revisionNumber=$revisionNumber, status=$status, tags=$tags, title=$title, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'author'] = this.author;
    if (this.avatar != null) {
      json[r'avatar'] = this.avatar;
    } else {
      json[r'avatar'] = null;
    }
      json[r'backlinks'] = this.backlinks;
      json[r'change_summary'] = this.changeSummary;
      json[r'content'] = this.content;
      json[r'created_at'] = this.createdAt;
      json[r'created_by'] = this.createdBy;
      json[r'current_revision_id'] = this.currentRevisionId;
    if (this.deletedAt != null) {
      json[r'deleted_at'] = this.deletedAt;
    } else {
      json[r'deleted_at'] = null;
    }
    if (this.draft != null) {
      json[r'draft'] = this.draft;
    } else {
      json[r'draft'] = null;
    }
    if (this.draftMeta != null) {
      json[r'draft_meta'] = this.draftMeta;
    } else {
      json[r'draft_meta'] = null;
    }
    if (this.effectiveAt != null) {
      json[r'effective_at'] = this.effectiveAt;
    } else {
      json[r'effective_at'] = null;
    }
    if (this.folderId != null) {
      json[r'folder_id'] = this.folderId;
    } else {
      json[r'folder_id'] = null;
    }
      json[r'id'] = this.id;
      json[r'image_sizes'] = this.imageSizes;
      json[r'links'] = this.links;
      json[r'product_version'] = this.productVersion;
      json[r'project_id'] = this.projectId;
      json[r'revision_number'] = this.revisionNumber;
      json[r'status'] = this.status;
      json[r'tags'] = this.tags;
      json[r'title'] = this.title;
      json[r'updated_at'] = this.updatedAt;
    return json;
  }

  /// Returns a new [ArticleDetail] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ArticleDetail? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'author'), 'Required key "ArticleDetail[author]" is missing from JSON.');
        assert(json[r'author'] != null, 'Required key "ArticleDetail[author]" has a null value in JSON.');
        assert(json.containsKey(r'avatar'), 'Required key "ArticleDetail[avatar]" is missing from JSON.');
        assert(json.containsKey(r'change_summary'), 'Required key "ArticleDetail[change_summary]" is missing from JSON.');
        assert(json[r'change_summary'] != null, 'Required key "ArticleDetail[change_summary]" has a null value in JSON.');
        assert(json.containsKey(r'content'), 'Required key "ArticleDetail[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "ArticleDetail[content]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "ArticleDetail[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "ArticleDetail[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'created_by'), 'Required key "ArticleDetail[created_by]" is missing from JSON.');
        assert(json[r'created_by'] != null, 'Required key "ArticleDetail[created_by]" has a null value in JSON.');
        assert(json.containsKey(r'current_revision_id'), 'Required key "ArticleDetail[current_revision_id]" is missing from JSON.');
        assert(json[r'current_revision_id'] != null, 'Required key "ArticleDetail[current_revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'deleted_at'), 'Required key "ArticleDetail[deleted_at]" is missing from JSON.');
        assert(json.containsKey(r'effective_at'), 'Required key "ArticleDetail[effective_at]" is missing from JSON.');
        assert(json.containsKey(r'folder_id'), 'Required key "ArticleDetail[folder_id]" is missing from JSON.');
        assert(json.containsKey(r'id'), 'Required key "ArticleDetail[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "ArticleDetail[id]" has a null value in JSON.');
        assert(json.containsKey(r'links'), 'Required key "ArticleDetail[links]" is missing from JSON.');
        assert(json[r'links'] != null, 'Required key "ArticleDetail[links]" has a null value in JSON.');
        assert(json.containsKey(r'product_version'), 'Required key "ArticleDetail[product_version]" is missing from JSON.');
        assert(json[r'product_version'] != null, 'Required key "ArticleDetail[product_version]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "ArticleDetail[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "ArticleDetail[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'revision_number'), 'Required key "ArticleDetail[revision_number]" is missing from JSON.');
        assert(json[r'revision_number'] != null, 'Required key "ArticleDetail[revision_number]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "ArticleDetail[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "ArticleDetail[status]" has a null value in JSON.');
        assert(json.containsKey(r'tags'), 'Required key "ArticleDetail[tags]" is missing from JSON.');
        assert(json[r'tags'] != null, 'Required key "ArticleDetail[tags]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "ArticleDetail[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "ArticleDetail[title]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "ArticleDetail[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "ArticleDetail[updated_at]" has a null value in JSON.');
        return true;
      }());

      return ArticleDetail(
        author: mapValueOfType<String>(json, r'author')!,
        avatar: mapValueOfType<String>(json, r'avatar'),
        backlinks: DocumentReference.listFromJson(json[r'backlinks']),
        changeSummary: mapValueOfType<String>(json, r'change_summary')!,
        content: mapValueOfType<String>(json, r'content')!,
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        createdBy: mapValueOfType<String>(json, r'created_by')!,
        currentRevisionId: mapValueOfType<String>(json, r'current_revision_id')!,
        deletedAt: mapValueOfType<String>(json, r'deleted_at'),
        draft: Save.fromJson(json[r'draft']),
        draftMeta: DraftMeta.fromJson(json[r'draft_meta']),
        effectiveAt: mapValueOfType<String>(json, r'effective_at'),
        folderId: mapValueOfType<String>(json, r'folder_id'),
        id: mapValueOfType<String>(json, r'id')!,
        imageSizes: json[r'image_sizes'] == null
          ? const {}
            : (json[r'image_sizes'] as Map<String, dynamic>).map((k, v) => MapEntry(k, v == null ? const <int>[] : (v as List).cast<int>())),
        links: Link.listFromJson(json[r'links']),
        productVersion: mapValueOfType<String>(json, r'product_version')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        revisionNumber: mapValueOfType<int>(json, r'revision_number')!,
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

  static List<ArticleDetail> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ArticleDetail>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ArticleDetail.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ArticleDetail> mapFromJson(dynamic json) {
    final map = <String, ArticleDetail>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ArticleDetail.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ArticleDetail-objects as value to a dart map
  static Map<String, List<ArticleDetail>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ArticleDetail>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ArticleDetail.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'author',
    'avatar',
    'change_summary',
    'content',
    'created_at',
    'created_by',
    'current_revision_id',
    'deleted_at',
    'effective_at',
    'folder_id',
    'id',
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

