//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AuditRecord {
  /// Returns a new [AuditRecord] instance.
  AuditRecord({
    required this.action,
    required this.actor,
    required this.actorDeleted,
    required this.actorId,
    required this.clientIp,
    required this.context,
    required this.createdAt,
    required this.id,
    required this.requestId,
    required this.target,
    required this.targetId,
  });

  String action;

  String actor;

  bool actorDeleted;

  String? actorId;

  String? clientIp;

  AuditRecordContext? context;

  String createdAt;

  String id;

  String? requestId;

  String target;

  String? targetId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AuditRecord &&
    other.action == action &&
    other.actor == actor &&
    other.actorDeleted == actorDeleted &&
    other.actorId == actorId &&
    other.clientIp == clientIp &&
    other.context == context &&
    other.createdAt == createdAt &&
    other.id == id &&
    other.requestId == requestId &&
    other.target == target &&
    other.targetId == targetId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (action.hashCode) +
    (actor.hashCode) +
    (actorDeleted.hashCode) +
    (actorId == null ? 0 : actorId!.hashCode) +
    (clientIp == null ? 0 : clientIp!.hashCode) +
    (context == null ? 0 : context!.hashCode) +
    (createdAt.hashCode) +
    (id.hashCode) +
    (requestId == null ? 0 : requestId!.hashCode) +
    (target.hashCode) +
    (targetId == null ? 0 : targetId!.hashCode);

  @override
  String toString() => 'AuditRecord[action=$action, actor=$actor, actorDeleted=$actorDeleted, actorId=$actorId, clientIp=$clientIp, context=$context, createdAt=$createdAt, id=$id, requestId=$requestId, target=$target, targetId=$targetId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'action'] = this.action;
      json[r'actor'] = this.actor;
      json[r'actor_deleted'] = this.actorDeleted;
    if (this.actorId != null) {
      json[r'actor_id'] = this.actorId;
    } else {
      json[r'actor_id'] = null;
    }
    if (this.clientIp != null) {
      json[r'client_ip'] = this.clientIp;
    } else {
      json[r'client_ip'] = null;
    }
    if (this.context != null) {
      json[r'context'] = this.context;
    } else {
      json[r'context'] = null;
    }
      json[r'created_at'] = this.createdAt;
      json[r'id'] = this.id;
    if (this.requestId != null) {
      json[r'request_id'] = this.requestId;
    } else {
      json[r'request_id'] = null;
    }
      json[r'target'] = this.target;
    if (this.targetId != null) {
      json[r'target_id'] = this.targetId;
    } else {
      json[r'target_id'] = null;
    }
    return json;
  }

  /// Returns a new [AuditRecord] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AuditRecord? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'action'), 'Required key "AuditRecord[action]" is missing from JSON.');
        assert(json[r'action'] != null, 'Required key "AuditRecord[action]" has a null value in JSON.');
        assert(json.containsKey(r'actor'), 'Required key "AuditRecord[actor]" is missing from JSON.');
        assert(json[r'actor'] != null, 'Required key "AuditRecord[actor]" has a null value in JSON.');
        assert(json.containsKey(r'actor_deleted'), 'Required key "AuditRecord[actor_deleted]" is missing from JSON.');
        assert(json[r'actor_deleted'] != null, 'Required key "AuditRecord[actor_deleted]" has a null value in JSON.');
        assert(json.containsKey(r'actor_id'), 'Required key "AuditRecord[actor_id]" is missing from JSON.');
        assert(json.containsKey(r'client_ip'), 'Required key "AuditRecord[client_ip]" is missing from JSON.');
        assert(json.containsKey(r'context'), 'Required key "AuditRecord[context]" is missing from JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "AuditRecord[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "AuditRecord[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "AuditRecord[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "AuditRecord[id]" has a null value in JSON.');
        assert(json.containsKey(r'request_id'), 'Required key "AuditRecord[request_id]" is missing from JSON.');
        assert(json.containsKey(r'target'), 'Required key "AuditRecord[target]" is missing from JSON.');
        assert(json[r'target'] != null, 'Required key "AuditRecord[target]" has a null value in JSON.');
        assert(json.containsKey(r'target_id'), 'Required key "AuditRecord[target_id]" is missing from JSON.');
        return true;
      }());

      return AuditRecord(
        action: mapValueOfType<String>(json, r'action')!,
        actor: mapValueOfType<String>(json, r'actor')!,
        actorDeleted: mapValueOfType<bool>(json, r'actor_deleted')!,
        actorId: mapValueOfType<String>(json, r'actor_id'),
        clientIp: mapValueOfType<String>(json, r'client_ip'),
        context: AuditRecordContext.fromJson(json[r'context']),
        createdAt: mapValueOfType<String>(json, r'created_at')!,
        id: mapValueOfType<String>(json, r'id')!,
        requestId: mapValueOfType<String>(json, r'request_id'),
        target: mapValueOfType<String>(json, r'target')!,
        targetId: mapValueOfType<String>(json, r'target_id'),
      );
    }
    return null;
  }

  static List<AuditRecord> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AuditRecord>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AuditRecord.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AuditRecord> mapFromJson(dynamic json) {
    final map = <String, AuditRecord>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AuditRecord.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AuditRecord-objects as value to a dart map
  static Map<String, List<AuditRecord>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AuditRecord>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AuditRecord.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'action',
    'actor',
    'actor_deleted',
    'actor_id',
    'client_ip',
    'context',
    'created_at',
    'id',
    'request_id',
    'target',
    'target_id',
  };
}

