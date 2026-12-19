//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class TransferProject {
  /// Returns a new [TransferProject] instance.
  TransferProject({
    required this.confirmName,
    required this.sourceWorkspaceId,
    required this.targetWorkspaceId,
  });

  String confirmName;

  String sourceWorkspaceId;

  String targetWorkspaceId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is TransferProject &&
    other.confirmName == confirmName &&
    other.sourceWorkspaceId == sourceWorkspaceId &&
    other.targetWorkspaceId == targetWorkspaceId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (confirmName.hashCode) +
    (sourceWorkspaceId.hashCode) +
    (targetWorkspaceId.hashCode);

  @override
  String toString() => 'TransferProject[confirmName=$confirmName, sourceWorkspaceId=$sourceWorkspaceId, targetWorkspaceId=$targetWorkspaceId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'confirm_name'] = this.confirmName;
      json[r'source_workspace_id'] = this.sourceWorkspaceId;
      json[r'target_workspace_id'] = this.targetWorkspaceId;
    return json;
  }

  /// Returns a new [TransferProject] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static TransferProject? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'confirm_name'), 'Required key "TransferProject[confirm_name]" is missing from JSON.');
        assert(json[r'confirm_name'] != null, 'Required key "TransferProject[confirm_name]" has a null value in JSON.');
        assert(json.containsKey(r'source_workspace_id'), 'Required key "TransferProject[source_workspace_id]" is missing from JSON.');
        assert(json[r'source_workspace_id'] != null, 'Required key "TransferProject[source_workspace_id]" has a null value in JSON.');
        assert(json.containsKey(r'target_workspace_id'), 'Required key "TransferProject[target_workspace_id]" is missing from JSON.');
        assert(json[r'target_workspace_id'] != null, 'Required key "TransferProject[target_workspace_id]" has a null value in JSON.');
        return true;
      }());

      return TransferProject(
        confirmName: mapValueOfType<String>(json, r'confirm_name')!,
        sourceWorkspaceId: mapValueOfType<String>(json, r'source_workspace_id')!,
        targetWorkspaceId: mapValueOfType<String>(json, r'target_workspace_id')!,
      );
    }
    return null;
  }

  static List<TransferProject> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TransferProject>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TransferProject.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, TransferProject> mapFromJson(dynamic json) {
    final map = <String, TransferProject>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = TransferProject.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of TransferProject-objects as value to a dart map
  static Map<String, List<TransferProject>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<TransferProject>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = TransferProject.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'confirm_name',
    'source_workspace_id',
    'target_workspace_id',
  };
}

