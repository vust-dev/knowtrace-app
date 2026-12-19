//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ProfileSummaryStats {
  /// Returns a new [ProfileSummaryStats] instance.
  ProfileSummaryStats({
    required this.cited,
    required this.created,
    required this.revisions,
  });

  /// 引用该用户文章的去重来源文章数，来源和目标均须可见。
  ///
  /// Minimum value: 0
  int cited;

  /// 双方可见的已发布文章中，用户创建的文章数。
  ///
  /// Minimum value: 0
  int created;

  /// 用户提交的可见修订数，含初始版本。
  ///
  /// Minimum value: 0
  int revisions;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ProfileSummaryStats &&
    other.cited == cited &&
    other.created == created &&
    other.revisions == revisions;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (cited.hashCode) +
    (created.hashCode) +
    (revisions.hashCode);

  @override
  String toString() => 'ProfileSummaryStats[cited=$cited, created=$created, revisions=$revisions]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'cited'] = this.cited;
      json[r'created'] = this.created;
      json[r'revisions'] = this.revisions;
    return json;
  }

  /// Returns a new [ProfileSummaryStats] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ProfileSummaryStats? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'cited'), 'Required key "ProfileSummaryStats[cited]" is missing from JSON.');
        assert(json[r'cited'] != null, 'Required key "ProfileSummaryStats[cited]" has a null value in JSON.');
        assert(json.containsKey(r'created'), 'Required key "ProfileSummaryStats[created]" is missing from JSON.');
        assert(json[r'created'] != null, 'Required key "ProfileSummaryStats[created]" has a null value in JSON.');
        assert(json.containsKey(r'revisions'), 'Required key "ProfileSummaryStats[revisions]" is missing from JSON.');
        assert(json[r'revisions'] != null, 'Required key "ProfileSummaryStats[revisions]" has a null value in JSON.');
        return true;
      }());

      return ProfileSummaryStats(
        cited: mapValueOfType<int>(json, r'cited')!,
        created: mapValueOfType<int>(json, r'created')!,
        revisions: mapValueOfType<int>(json, r'revisions')!,
      );
    }
    return null;
  }

  static List<ProfileSummaryStats> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ProfileSummaryStats>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ProfileSummaryStats.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ProfileSummaryStats> mapFromJson(dynamic json) {
    final map = <String, ProfileSummaryStats>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ProfileSummaryStats.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ProfileSummaryStats-objects as value to a dart map
  static Map<String, List<ProfileSummaryStats>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ProfileSummaryStats>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ProfileSummaryStats.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'cited',
    'created',
    'revisions',
  };
}

