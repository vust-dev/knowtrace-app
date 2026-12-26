//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class InstanceStatistics {
  /// Returns a new [InstanceStatistics] instance.
  InstanceStatistics({
    required this.collectedAt,
    required this.counts,
    this.projects = const [],
    required this.storage,
  });

  DateTime collectedAt;

  InstanceStatisticsCounts counts;

  List<InstanceStatisticsProjectsInner> projects;

  InstanceStatisticsStorage storage;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InstanceStatistics &&
    other.collectedAt == collectedAt &&
    other.counts == counts &&
    _deepEquality.equals(other.projects, projects) &&
    other.storage == storage;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (collectedAt.hashCode) +
    (counts.hashCode) +
    (projects.hashCode) +
    (storage.hashCode);

  @override
  String toString() => 'InstanceStatistics[collectedAt=$collectedAt, counts=$counts, projects=$projects, storage=$storage]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'collected_at'] = this.collectedAt.toUtc().toIso8601String();
      json[r'counts'] = this.counts;
      json[r'projects'] = this.projects;
      json[r'storage'] = this.storage;
    return json;
  }

  /// Returns a new [InstanceStatistics] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InstanceStatistics? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'collected_at'), 'Required key "InstanceStatistics[collected_at]" is missing from JSON.');
        assert(json[r'collected_at'] != null, 'Required key "InstanceStatistics[collected_at]" has a null value in JSON.');
        assert(json.containsKey(r'counts'), 'Required key "InstanceStatistics[counts]" is missing from JSON.');
        assert(json[r'counts'] != null, 'Required key "InstanceStatistics[counts]" has a null value in JSON.');
        assert(json.containsKey(r'projects'), 'Required key "InstanceStatistics[projects]" is missing from JSON.');
        assert(json[r'projects'] != null, 'Required key "InstanceStatistics[projects]" has a null value in JSON.');
        assert(json.containsKey(r'storage'), 'Required key "InstanceStatistics[storage]" is missing from JSON.');
        assert(json[r'storage'] != null, 'Required key "InstanceStatistics[storage]" has a null value in JSON.');
        return true;
      }());

      return InstanceStatistics(
        collectedAt: mapDateTime(json, r'collected_at', r'')!,
        counts: InstanceStatisticsCounts.fromJson(json[r'counts'])!,
        projects: InstanceStatisticsProjectsInner.listFromJson(json[r'projects']),
        storage: InstanceStatisticsStorage.fromJson(json[r'storage'])!,
      );
    }
    return null;
  }

  static List<InstanceStatistics> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InstanceStatistics>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InstanceStatistics.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InstanceStatistics> mapFromJson(dynamic json) {
    final map = <String, InstanceStatistics>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InstanceStatistics.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InstanceStatistics-objects as value to a dart map
  static Map<String, List<InstanceStatistics>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InstanceStatistics>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InstanceStatistics.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'collected_at',
    'counts',
    'projects',
    'storage',
  };
}

