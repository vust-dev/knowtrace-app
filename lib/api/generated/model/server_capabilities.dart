//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ServerCapabilities {
  /// Returns a new [ServerCapabilities] instance.
  ServerCapabilities({
    this.activeDocumentsOnly,
    required this.anchorFormat,
    required this.annotationSync,
    required this.annotationTokens,
    required this.annotations,
    required this.apiVersion,
    this.documentExport,
    this.documentImages,
    this.personalDrafts,
    this.projectContext,
    this.roomImages,
    this.rooms,
    required this.serverVersion,
    required this.voiceAnnotations,
    this.workspaceKnowledge,
  });

  /// 检索可单独过滤文章状态，同时保留待整理备忘和附件。
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? activeDocumentsOnly;

  int anchorFormat;

  bool annotationSync;

  bool annotationTokens;

  bool annotations;

  String apiVersion;

  /// 支持单篇文章下载，具体权限以当前会话为准
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? documentExport;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? documentImages;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? personalDrafts;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? projectContext;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? roomImages;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? rooms;

  String serverVersion;

  bool voiceAnnotations;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? workspaceKnowledge;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ServerCapabilities &&
    other.activeDocumentsOnly == activeDocumentsOnly &&
    other.anchorFormat == anchorFormat &&
    other.annotationSync == annotationSync &&
    other.annotationTokens == annotationTokens &&
    other.annotations == annotations &&
    other.apiVersion == apiVersion &&
    other.documentExport == documentExport &&
    other.documentImages == documentImages &&
    other.personalDrafts == personalDrafts &&
    other.projectContext == projectContext &&
    other.roomImages == roomImages &&
    other.rooms == rooms &&
    other.serverVersion == serverVersion &&
    other.voiceAnnotations == voiceAnnotations &&
    other.workspaceKnowledge == workspaceKnowledge;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (activeDocumentsOnly == null ? 0 : activeDocumentsOnly!.hashCode) +
    (anchorFormat.hashCode) +
    (annotationSync.hashCode) +
    (annotationTokens.hashCode) +
    (annotations.hashCode) +
    (apiVersion.hashCode) +
    (documentExport == null ? 0 : documentExport!.hashCode) +
    (documentImages == null ? 0 : documentImages!.hashCode) +
    (personalDrafts == null ? 0 : personalDrafts!.hashCode) +
    (projectContext == null ? 0 : projectContext!.hashCode) +
    (roomImages == null ? 0 : roomImages!.hashCode) +
    (rooms == null ? 0 : rooms!.hashCode) +
    (serverVersion.hashCode) +
    (voiceAnnotations.hashCode) +
    (workspaceKnowledge == null ? 0 : workspaceKnowledge!.hashCode);

  @override
  String toString() => 'ServerCapabilities[activeDocumentsOnly=$activeDocumentsOnly, anchorFormat=$anchorFormat, annotationSync=$annotationSync, annotationTokens=$annotationTokens, annotations=$annotations, apiVersion=$apiVersion, documentExport=$documentExport, documentImages=$documentImages, personalDrafts=$personalDrafts, projectContext=$projectContext, roomImages=$roomImages, rooms=$rooms, serverVersion=$serverVersion, voiceAnnotations=$voiceAnnotations, workspaceKnowledge=$workspaceKnowledge]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.activeDocumentsOnly != null) {
      json[r'active_documents_only'] = this.activeDocumentsOnly;
    } else {
      json[r'active_documents_only'] = null;
    }
      json[r'anchor_format'] = this.anchorFormat;
      json[r'annotation_sync'] = this.annotationSync;
      json[r'annotation_tokens'] = this.annotationTokens;
      json[r'annotations'] = this.annotations;
      json[r'api_version'] = this.apiVersion;
    if (this.documentExport != null) {
      json[r'document_export'] = this.documentExport;
    } else {
      json[r'document_export'] = null;
    }
    if (this.documentImages != null) {
      json[r'document_images'] = this.documentImages;
    } else {
      json[r'document_images'] = null;
    }
    if (this.personalDrafts != null) {
      json[r'personal_drafts'] = this.personalDrafts;
    } else {
      json[r'personal_drafts'] = null;
    }
    if (this.projectContext != null) {
      json[r'project_context'] = this.projectContext;
    } else {
      json[r'project_context'] = null;
    }
    if (this.roomImages != null) {
      json[r'room_images'] = this.roomImages;
    } else {
      json[r'room_images'] = null;
    }
    if (this.rooms != null) {
      json[r'rooms'] = this.rooms;
    } else {
      json[r'rooms'] = null;
    }
      json[r'server_version'] = this.serverVersion;
      json[r'voice_annotations'] = this.voiceAnnotations;
    if (this.workspaceKnowledge != null) {
      json[r'workspace_knowledge'] = this.workspaceKnowledge;
    } else {
      json[r'workspace_knowledge'] = null;
    }
    return json;
  }

  /// Returns a new [ServerCapabilities] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ServerCapabilities? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'anchor_format'), 'Required key "ServerCapabilities[anchor_format]" is missing from JSON.');
        assert(json[r'anchor_format'] != null, 'Required key "ServerCapabilities[anchor_format]" has a null value in JSON.');
        assert(json.containsKey(r'annotation_sync'), 'Required key "ServerCapabilities[annotation_sync]" is missing from JSON.');
        assert(json[r'annotation_sync'] != null, 'Required key "ServerCapabilities[annotation_sync]" has a null value in JSON.');
        assert(json.containsKey(r'annotation_tokens'), 'Required key "ServerCapabilities[annotation_tokens]" is missing from JSON.');
        assert(json[r'annotation_tokens'] != null, 'Required key "ServerCapabilities[annotation_tokens]" has a null value in JSON.');
        assert(json.containsKey(r'annotations'), 'Required key "ServerCapabilities[annotations]" is missing from JSON.');
        assert(json[r'annotations'] != null, 'Required key "ServerCapabilities[annotations]" has a null value in JSON.');
        assert(json.containsKey(r'api_version'), 'Required key "ServerCapabilities[api_version]" is missing from JSON.');
        assert(json[r'api_version'] != null, 'Required key "ServerCapabilities[api_version]" has a null value in JSON.');
        assert(json.containsKey(r'server_version'), 'Required key "ServerCapabilities[server_version]" is missing from JSON.');
        assert(json[r'server_version'] != null, 'Required key "ServerCapabilities[server_version]" has a null value in JSON.');
        assert(json.containsKey(r'voice_annotations'), 'Required key "ServerCapabilities[voice_annotations]" is missing from JSON.');
        assert(json[r'voice_annotations'] != null, 'Required key "ServerCapabilities[voice_annotations]" has a null value in JSON.');
        return true;
      }());

      return ServerCapabilities(
        activeDocumentsOnly: mapValueOfType<bool>(json, r'active_documents_only'),
        anchorFormat: mapValueOfType<int>(json, r'anchor_format')!,
        annotationSync: mapValueOfType<bool>(json, r'annotation_sync')!,
        annotationTokens: mapValueOfType<bool>(json, r'annotation_tokens')!,
        annotations: mapValueOfType<bool>(json, r'annotations')!,
        apiVersion: mapValueOfType<String>(json, r'api_version')!,
        documentExport: mapValueOfType<bool>(json, r'document_export'),
        documentImages: mapValueOfType<bool>(json, r'document_images'),
        personalDrafts: mapValueOfType<bool>(json, r'personal_drafts'),
        projectContext: mapValueOfType<bool>(json, r'project_context'),
        roomImages: mapValueOfType<bool>(json, r'room_images'),
        rooms: mapValueOfType<bool>(json, r'rooms'),
        serverVersion: mapValueOfType<String>(json, r'server_version')!,
        voiceAnnotations: mapValueOfType<bool>(json, r'voice_annotations')!,
        workspaceKnowledge: mapValueOfType<bool>(json, r'workspace_knowledge'),
      );
    }
    return null;
  }

  static List<ServerCapabilities> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ServerCapabilities>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ServerCapabilities.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ServerCapabilities> mapFromJson(dynamic json) {
    final map = <String, ServerCapabilities>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ServerCapabilities.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ServerCapabilities-objects as value to a dart map
  static Map<String, List<ServerCapabilities>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ServerCapabilities>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ServerCapabilities.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'anchor_format',
    'annotation_sync',
    'annotation_tokens',
    'annotations',
    'api_version',
    'server_version',
    'voice_annotations',
  };
}

