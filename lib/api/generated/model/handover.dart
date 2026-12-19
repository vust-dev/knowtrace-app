//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Handover {
  /// Returns a new [Handover] instance.
  Handover({
    this.successors = const {},
  });

  Map<String, String> successors;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Handover &&
    _deepEquality.equals(other.successors, successors);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (successors.hashCode);

  @override
  String toString() => 'Handover[successors=$successors]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'successors'] = this.successors;
    return json;
  }

  /// Returns a new [Handover] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Handover? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'successors'), 'Required key "Handover[successors]" is missing from JSON.');
        assert(json[r'successors'] != null, 'Required key "Handover[successors]" has a null value in JSON.');
        return true;
      }());

      return Handover(
        successors: mapCastOfType<String, String>(json, r'successors')!,
      );
    }
    return null;
  }

  static List<Handover> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Handover>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Handover.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Handover> mapFromJson(dynamic json) {
    final map = <String, Handover>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Handover.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Handover-objects as value to a dart map
  static Map<String, List<Handover>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Handover>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Handover.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'successors',
  };
}

