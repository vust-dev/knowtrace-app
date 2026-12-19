//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Assignment {
  /// Returns a new [Assignment] instance.
  Assignment({
    this.changes = const {},
    this.selected = const {},
  });

  Map<String, int> changes;

  Set<String> selected;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Assignment &&
    _deepEquality.equals(other.changes, changes) &&
    _deepEquality.equals(other.selected, selected);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (changes.hashCode) +
    (selected.hashCode);

  @override
  String toString() => 'Assignment[changes=$changes, selected=$selected]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'changes'] = this.changes;
      json[r'selected'] = this.selected.toList(growable: false);
    return json;
  }

  /// Returns a new [Assignment] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Assignment? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'changes'), 'Required key "Assignment[changes]" is missing from JSON.');
        assert(json[r'changes'] != null, 'Required key "Assignment[changes]" has a null value in JSON.');
        assert(json.containsKey(r'selected'), 'Required key "Assignment[selected]" is missing from JSON.');
        assert(json[r'selected'] != null, 'Required key "Assignment[selected]" has a null value in JSON.');
        return true;
      }());

      return Assignment(
        changes: mapCastOfType<String, int>(json, r'changes')!,
        selected: json[r'selected'] is Iterable
            ? (json[r'selected'] as Iterable).cast<String>().toSet()
            : const {},
      );
    }
    return null;
  }

  static List<Assignment> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Assignment>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Assignment.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Assignment> mapFromJson(dynamic json) {
    final map = <String, Assignment>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Assignment.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Assignment-objects as value to a dart map
  static Map<String, List<Assignment>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Assignment>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Assignment.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'changes',
    'selected',
  };
}

