//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ContextEvent {
  /// Returns a new [ContextEvent] instance.
  ContextEvent({
    required this.action,
    required this.actor,
    required this.actorId,
    required this.configVersion,
    required this.createdAt,
    required this.documentId,
    required this.id,
    required this.memoryVersion,
    required this.previousRevisionId,
    required this.revisionId,
    required this.title,
  });

  String action;

  String actor;

  String actorId;

  /// Minimum value: 0
  int configVersion;

  DateTime createdAt;

  String documentId;

  String id;

  /// Minimum value: 0
  int memoryVersion;

  String? previousRevisionId;

  String revisionId;

  String? title;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ContextEvent &&
    other.action == action &&
    other.actor == actor &&
    other.actorId == actorId &&
    other.configVersion == configVersion &&
    other.createdAt == createdAt &&
    other.documentId == documentId &&
    other.id == id &&
    other.memoryVersion == memoryVersion &&
    other.previousRevisionId == previousRevisionId &&
    other.revisionId == revisionId &&
    other.title == title;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (action.hashCode) +
    (actor.hashCode) +
    (actorId.hashCode) +
    (configVersion.hashCode) +
    (createdAt.hashCode) +
    (documentId.hashCode) +
    (id.hashCode) +
    (memoryVersion.hashCode) +
    (previousRevisionId == null ? 0 : previousRevisionId!.hashCode) +
    (revisionId.hashCode) +
    (title == null ? 0 : title!.hashCode);

  @override
  String toString() => 'ContextEvent[action=$action, actor=$actor, actorId=$actorId, configVersion=$configVersion, createdAt=$createdAt, documentId=$documentId, id=$id, memoryVersion=$memoryVersion, previousRevisionId=$previousRevisionId, revisionId=$revisionId, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'action'] = this.action;
      json[r'actor'] = this.actor;
      json[r'actor_id'] = this.actorId;
      json[r'config_version'] = this.configVersion;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'document_id'] = this.documentId;
      json[r'id'] = this.id;
      json[r'memory_version'] = this.memoryVersion;
    if (this.previousRevisionId != null) {
      json[r'previous_revision_id'] = this.previousRevisionId;
    } else {
      json[r'previous_revision_id'] = null;
    }
      json[r'revision_id'] = this.revisionId;
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    return json;
  }

  /// Returns a new [ContextEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContextEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'action'), 'Required key "ContextEvent[action]" is missing from JSON.');
        assert(json[r'action'] != null, 'Required key "ContextEvent[action]" has a null value in JSON.');
        assert(json.containsKey(r'actor'), 'Required key "ContextEvent[actor]" is missing from JSON.');
        assert(json[r'actor'] != null, 'Required key "ContextEvent[actor]" has a null value in JSON.');
        assert(json.containsKey(r'actor_id'), 'Required key "ContextEvent[actor_id]" is missing from JSON.');
        assert(json[r'actor_id'] != null, 'Required key "ContextEvent[actor_id]" has a null value in JSON.');
        assert(json.containsKey(r'config_version'), 'Required key "ContextEvent[config_version]" is missing from JSON.');
        assert(json[r'config_version'] != null, 'Required key "ContextEvent[config_version]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "ContextEvent[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "ContextEvent[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'document_id'), 'Required key "ContextEvent[document_id]" is missing from JSON.');
        assert(json[r'document_id'] != null, 'Required key "ContextEvent[document_id]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "ContextEvent[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "ContextEvent[id]" has a null value in JSON.');
        assert(json.containsKey(r'memory_version'), 'Required key "ContextEvent[memory_version]" is missing from JSON.');
        assert(json[r'memory_version'] != null, 'Required key "ContextEvent[memory_version]" has a null value in JSON.');
        assert(json.containsKey(r'previous_revision_id'), 'Required key "ContextEvent[previous_revision_id]" is missing from JSON.');
        assert(json.containsKey(r'revision_id'), 'Required key "ContextEvent[revision_id]" is missing from JSON.');
        assert(json[r'revision_id'] != null, 'Required key "ContextEvent[revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "ContextEvent[title]" is missing from JSON.');
        return true;
      }());

      return ContextEvent(
        action: mapValueOfType<String>(json, r'action')!,
        actor: mapValueOfType<String>(json, r'actor')!,
        actorId: mapValueOfType<String>(json, r'actor_id')!,
        configVersion: mapValueOfType<int>(json, r'config_version')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        documentId: mapValueOfType<String>(json, r'document_id')!,
        id: mapValueOfType<String>(json, r'id')!,
        memoryVersion: mapValueOfType<int>(json, r'memory_version')!,
        previousRevisionId: mapValueOfType<String>(json, r'previous_revision_id'),
        revisionId: mapValueOfType<String>(json, r'revision_id')!,
        title: mapValueOfType<String>(json, r'title'),
      );
    }
    return null;
  }

  static List<ContextEvent> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ContextEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContextEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContextEvent> mapFromJson(dynamic json) {
    final map = <String, ContextEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContextEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContextEvent-objects as value to a dart map
  static Map<String, List<ContextEvent>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ContextEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContextEvent.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'action',
    'actor',
    'actor_id',
    'config_version',
    'created_at',
    'document_id',
    'id',
    'memory_version',
    'previous_revision_id',
    'revision_id',
    'title',
  };
}

