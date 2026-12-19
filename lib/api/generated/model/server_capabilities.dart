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
    required this.anchorFormat,
    required this.annotationSync,
    required this.annotationTokens,
    required this.annotations,
    required this.apiVersion,
    this.personalDrafts,
    this.projectContext,
    required this.serverVersion,
    required this.voiceAnnotations,
  });

  int anchorFormat;

  bool annotationSync;

  bool annotationTokens;

  bool annotations;

  String apiVersion;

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

  String serverVersion;

  bool voiceAnnotations;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ServerCapabilities &&
    other.anchorFormat == anchorFormat &&
    other.annotationSync == annotationSync &&
    other.annotationTokens == annotationTokens &&
    other.annotations == annotations &&
    other.apiVersion == apiVersion &&
    other.personalDrafts == personalDrafts &&
    other.projectContext == projectContext &&
    other.serverVersion == serverVersion &&
    other.voiceAnnotations == voiceAnnotations;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (anchorFormat.hashCode) +
    (annotationSync.hashCode) +
    (annotationTokens.hashCode) +
    (annotations.hashCode) +
    (apiVersion.hashCode) +
    (personalDrafts == null ? 0 : personalDrafts!.hashCode) +
    (projectContext == null ? 0 : projectContext!.hashCode) +
    (serverVersion.hashCode) +
    (voiceAnnotations.hashCode);

  @override
  String toString() => 'ServerCapabilities[anchorFormat=$anchorFormat, annotationSync=$annotationSync, annotationTokens=$annotationTokens, annotations=$annotations, apiVersion=$apiVersion, personalDrafts=$personalDrafts, projectContext=$projectContext, serverVersion=$serverVersion, voiceAnnotations=$voiceAnnotations]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'anchor_format'] = this.anchorFormat;
      json[r'annotation_sync'] = this.annotationSync;
      json[r'annotation_tokens'] = this.annotationTokens;
      json[r'annotations'] = this.annotations;
      json[r'api_version'] = this.apiVersion;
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
      json[r'server_version'] = this.serverVersion;
      json[r'voice_annotations'] = this.voiceAnnotations;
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
        anchorFormat: mapValueOfType<int>(json, r'anchor_format')!,
        annotationSync: mapValueOfType<bool>(json, r'annotation_sync')!,
        annotationTokens: mapValueOfType<bool>(json, r'annotation_tokens')!,
        annotations: mapValueOfType<bool>(json, r'annotations')!,
        apiVersion: mapValueOfType<String>(json, r'api_version')!,
        personalDrafts: mapValueOfType<bool>(json, r'personal_drafts'),
        projectContext: mapValueOfType<bool>(json, r'project_context'),
        serverVersion: mapValueOfType<String>(json, r'server_version')!,
        voiceAnnotations: mapValueOfType<bool>(json, r'voice_annotations')!,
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

