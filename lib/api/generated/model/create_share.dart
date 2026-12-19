//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CreateShare {
  /// Returns a new [CreateShare] instance.
  CreateShare({
    this.downloads = false,
    required this.hours,
    this.password,
    required this.revisionId,
  });

  bool downloads;

  /// Minimum value: 1
  /// Maximum value: 8760
  int hours;

  String? password;

  String revisionId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreateShare &&
    other.downloads == downloads &&
    other.hours == hours &&
    other.password == password &&
    other.revisionId == revisionId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (downloads.hashCode) +
    (hours.hashCode) +
    (password == null ? 0 : password!.hashCode) +
    (revisionId.hashCode);

  @override
  String toString() => 'CreateShare[downloads=$downloads, hours=$hours, password=$password, revisionId=$revisionId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'downloads'] = this.downloads;
      json[r'hours'] = this.hours;
    if (this.password != null) {
      json[r'password'] = this.password;
    } else {
      json[r'password'] = null;
    }
      json[r'revision_id'] = this.revisionId;
    return json;
  }

  /// Returns a new [CreateShare] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreateShare? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'hours'), 'Required key "CreateShare[hours]" is missing from JSON.');
        assert(json[r'hours'] != null, 'Required key "CreateShare[hours]" has a null value in JSON.');
        assert(json.containsKey(r'revision_id'), 'Required key "CreateShare[revision_id]" is missing from JSON.');
        assert(json[r'revision_id'] != null, 'Required key "CreateShare[revision_id]" has a null value in JSON.');
        return true;
      }());

      return CreateShare(
        downloads: mapValueOfType<bool>(json, r'downloads') ?? false,
        hours: mapValueOfType<int>(json, r'hours')!,
        password: mapValueOfType<String>(json, r'password'),
        revisionId: mapValueOfType<String>(json, r'revision_id')!,
      );
    }
    return null;
  }

  static List<CreateShare> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateShare>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateShare.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreateShare> mapFromJson(dynamic json) {
    final map = <String, CreateShare>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreateShare.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreateShare-objects as value to a dart map
  static Map<String, List<CreateShare>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreateShare>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreateShare.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'hours',
    'revision_id',
  };
}

