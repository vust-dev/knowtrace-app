//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SharingState {
  /// Returns a new [SharingState] instance.
  SharingState({
    this.effective = const [],
    this.notices = const [],
    this.rules = const [],
  });

  List<KnowledgeSource> effective;

  List<SharingStateNoticesInner> notices;

  List<SharingRule> rules;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SharingState &&
    _deepEquality.equals(other.effective, effective) &&
    _deepEquality.equals(other.notices, notices) &&
    _deepEquality.equals(other.rules, rules);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (effective.hashCode) +
    (notices.hashCode) +
    (rules.hashCode);

  @override
  String toString() => 'SharingState[effective=$effective, notices=$notices, rules=$rules]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'effective'] = this.effective;
      json[r'notices'] = this.notices;
      json[r'rules'] = this.rules;
    return json;
  }

  /// Returns a new [SharingState] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SharingState? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return SharingState(
        effective: KnowledgeSource.listFromJson(json[r'effective']),
        notices: SharingStateNoticesInner.listFromJson(json[r'notices']),
        rules: SharingRule.listFromJson(json[r'rules']),
      );
    }
    return null;
  }

  static List<SharingState> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SharingState>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SharingState.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SharingState> mapFromJson(dynamic json) {
    final map = <String, SharingState>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SharingState.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SharingState-objects as value to a dart map
  static Map<String, List<SharingState>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SharingState>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SharingState.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

