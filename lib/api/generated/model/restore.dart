//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Restore {
  /// Returns a new [Restore] instance.
  Restore({
    required this.baseRevisionId,
    required this.revisionId,
  });

  String baseRevisionId;

  String revisionId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Restore &&
    other.baseRevisionId == baseRevisionId &&
    other.revisionId == revisionId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (baseRevisionId.hashCode) +
    (revisionId.hashCode);

  @override
  String toString() => 'Restore[baseRevisionId=$baseRevisionId, revisionId=$revisionId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'base_revision_id'] = this.baseRevisionId;
      json[r'revision_id'] = this.revisionId;
    return json;
  }

  /// Returns a new [Restore] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Restore? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'base_revision_id'), 'Required key "Restore[base_revision_id]" is missing from JSON.');
        assert(json[r'base_revision_id'] != null, 'Required key "Restore[base_revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'revision_id'), 'Required key "Restore[revision_id]" is missing from JSON.');
        assert(json[r'revision_id'] != null, 'Required key "Restore[revision_id]" has a null value in JSON.');
        return true;
      }());

      return Restore(
        baseRevisionId: mapValueOfType<String>(json, r'base_revision_id')!,
        revisionId: mapValueOfType<String>(json, r'revision_id')!,
      );
    }
    return null;
  }

  static List<Restore> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Restore>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Restore.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Restore> mapFromJson(dynamic json) {
    final map = <String, Restore>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Restore.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Restore-objects as value to a dart map
  static Map<String, List<Restore>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Restore>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Restore.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'base_revision_id',
    'revision_id',
  };
}

