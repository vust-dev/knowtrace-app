//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Purge {
  /// Returns a new [Purge] instance.
  Purge({
    this.attachmentIds = const {},
    required this.deletedAt,
  });

  Set<String> attachmentIds;

  String deletedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Purge &&
    _deepEquality.equals(other.attachmentIds, attachmentIds) &&
    other.deletedAt == deletedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (attachmentIds.hashCode) +
    (deletedAt.hashCode);

  @override
  String toString() => 'Purge[attachmentIds=$attachmentIds, deletedAt=$deletedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'attachment_ids'] = this.attachmentIds.toList(growable: false);
      json[r'deleted_at'] = this.deletedAt;
    return json;
  }

  /// Returns a new [Purge] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Purge? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'deleted_at'), 'Required key "Purge[deleted_at]" is missing from JSON.');
        assert(json[r'deleted_at'] != null, 'Required key "Purge[deleted_at]" has a null value in JSON.');
        return true;
      }());

      return Purge(
        attachmentIds: json[r'attachment_ids'] is Iterable
            ? (json[r'attachment_ids'] as Iterable).cast<String>().toSet()
            : const {},
        deletedAt: mapValueOfType<String>(json, r'deleted_at')!,
      );
    }
    return null;
  }

  static List<Purge> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Purge>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Purge.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Purge> mapFromJson(dynamic json) {
    final map = <String, Purge>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Purge.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Purge-objects as value to a dart map
  static Map<String, List<Purge>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Purge>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Purge.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'deleted_at',
  };
}

