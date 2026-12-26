//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class InstanceStatisticsStorage {
  /// Returns a new [InstanceStatisticsStorage] instance.
  InstanceStatisticsStorage({
    required this.attachments,
    required this.auxiliary,
    required this.available,
    required this.backup,
    required this.blobs,
    required this.capacity,
    required this.database,
    required this.logs,
    required this.other,
    required this.total,
  });

  /// Minimum value: 0
  int attachments;

  /// Minimum value: 0
  int auxiliary;

  /// Minimum value: 0
  int available;

  /// Minimum value: 0
  int backup;

  /// Minimum value: 0
  int blobs;

  /// Minimum value: 0
  int capacity;

  /// Minimum value: 0
  int database;

  /// Minimum value: 0
  int logs;

  /// Minimum value: 0
  int other;

  /// Minimum value: 0
  int total;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InstanceStatisticsStorage &&
    other.attachments == attachments &&
    other.auxiliary == auxiliary &&
    other.available == available &&
    other.backup == backup &&
    other.blobs == blobs &&
    other.capacity == capacity &&
    other.database == database &&
    other.logs == logs &&
    other.other == other &&
    other.total == total;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (attachments.hashCode) +
    (auxiliary.hashCode) +
    (available.hashCode) +
    (backup.hashCode) +
    (blobs.hashCode) +
    (capacity.hashCode) +
    (database.hashCode) +
    (logs.hashCode) +
    (other.hashCode) +
    (total.hashCode);

  @override
  String toString() => 'InstanceStatisticsStorage[attachments=$attachments, auxiliary=$auxiliary, available=$available, backup=$backup, blobs=$blobs, capacity=$capacity, database=$database, logs=$logs, other=$other, total=$total]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'attachments'] = this.attachments;
      json[r'auxiliary'] = this.auxiliary;
      json[r'available'] = this.available;
      json[r'backup'] = this.backup;
      json[r'blobs'] = this.blobs;
      json[r'capacity'] = this.capacity;
      json[r'database'] = this.database;
      json[r'logs'] = this.logs;
      json[r'other'] = this.other;
      json[r'total'] = this.total;
    return json;
  }

  /// Returns a new [InstanceStatisticsStorage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InstanceStatisticsStorage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'attachments'), 'Required key "InstanceStatisticsStorage[attachments]" is missing from JSON.');
        assert(json[r'attachments'] != null, 'Required key "InstanceStatisticsStorage[attachments]" has a null value in JSON.');
        assert(json.containsKey(r'auxiliary'), 'Required key "InstanceStatisticsStorage[auxiliary]" is missing from JSON.');
        assert(json[r'auxiliary'] != null, 'Required key "InstanceStatisticsStorage[auxiliary]" has a null value in JSON.');
        assert(json.containsKey(r'available'), 'Required key "InstanceStatisticsStorage[available]" is missing from JSON.');
        assert(json[r'available'] != null, 'Required key "InstanceStatisticsStorage[available]" has a null value in JSON.');
        assert(json.containsKey(r'backup'), 'Required key "InstanceStatisticsStorage[backup]" is missing from JSON.');
        assert(json[r'backup'] != null, 'Required key "InstanceStatisticsStorage[backup]" has a null value in JSON.');
        assert(json.containsKey(r'blobs'), 'Required key "InstanceStatisticsStorage[blobs]" is missing from JSON.');
        assert(json[r'blobs'] != null, 'Required key "InstanceStatisticsStorage[blobs]" has a null value in JSON.');
        assert(json.containsKey(r'capacity'), 'Required key "InstanceStatisticsStorage[capacity]" is missing from JSON.');
        assert(json[r'capacity'] != null, 'Required key "InstanceStatisticsStorage[capacity]" has a null value in JSON.');
        assert(json.containsKey(r'database'), 'Required key "InstanceStatisticsStorage[database]" is missing from JSON.');
        assert(json[r'database'] != null, 'Required key "InstanceStatisticsStorage[database]" has a null value in JSON.');
        assert(json.containsKey(r'logs'), 'Required key "InstanceStatisticsStorage[logs]" is missing from JSON.');
        assert(json[r'logs'] != null, 'Required key "InstanceStatisticsStorage[logs]" has a null value in JSON.');
        assert(json.containsKey(r'other'), 'Required key "InstanceStatisticsStorage[other]" is missing from JSON.');
        assert(json[r'other'] != null, 'Required key "InstanceStatisticsStorage[other]" has a null value in JSON.');
        assert(json.containsKey(r'total'), 'Required key "InstanceStatisticsStorage[total]" is missing from JSON.');
        assert(json[r'total'] != null, 'Required key "InstanceStatisticsStorage[total]" has a null value in JSON.');
        return true;
      }());

      return InstanceStatisticsStorage(
        attachments: mapValueOfType<int>(json, r'attachments')!,
        auxiliary: mapValueOfType<int>(json, r'auxiliary')!,
        available: mapValueOfType<int>(json, r'available')!,
        backup: mapValueOfType<int>(json, r'backup')!,
        blobs: mapValueOfType<int>(json, r'blobs')!,
        capacity: mapValueOfType<int>(json, r'capacity')!,
        database: mapValueOfType<int>(json, r'database')!,
        logs: mapValueOfType<int>(json, r'logs')!,
        other: mapValueOfType<int>(json, r'other')!,
        total: mapValueOfType<int>(json, r'total')!,
      );
    }
    return null;
  }

  static List<InstanceStatisticsStorage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InstanceStatisticsStorage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InstanceStatisticsStorage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InstanceStatisticsStorage> mapFromJson(dynamic json) {
    final map = <String, InstanceStatisticsStorage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InstanceStatisticsStorage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InstanceStatisticsStorage-objects as value to a dart map
  static Map<String, List<InstanceStatisticsStorage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InstanceStatisticsStorage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InstanceStatisticsStorage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'attachments',
    'auxiliary',
    'available',
    'backup',
    'blobs',
    'capacity',
    'database',
    'logs',
    'other',
    'total',
  };
}

