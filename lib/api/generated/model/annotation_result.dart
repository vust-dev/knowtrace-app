//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AnnotationResult {
  /// Returns a new [AnnotationResult] instance.
  AnnotationResult({
    this.items = const [],
    this.page,
    this.pending,
    this.sources = const [],
    this.total,
  });

  List<PersonalAnnotation> items;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? page;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? pending;

  List<AnnotationSource> sources;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? total;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AnnotationResult &&
    _deepEquality.equals(other.items, items) &&
    other.page == page &&
    other.pending == pending &&
    _deepEquality.equals(other.sources, sources) &&
    other.total == total;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (items.hashCode) +
    (page == null ? 0 : page!.hashCode) +
    (pending == null ? 0 : pending!.hashCode) +
    (sources.hashCode) +
    (total == null ? 0 : total!.hashCode);

  @override
  String toString() => 'AnnotationResult[items=$items, page=$page, pending=$pending, sources=$sources, total=$total]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'items'] = this.items;
    if (this.page != null) {
      json[r'page'] = this.page;
    } else {
      json[r'page'] = null;
    }
    if (this.pending != null) {
      json[r'pending'] = this.pending;
    } else {
      json[r'pending'] = null;
    }
      json[r'sources'] = this.sources;
    if (this.total != null) {
      json[r'total'] = this.total;
    } else {
      json[r'total'] = null;
    }
    return json;
  }

  /// Returns a new [AnnotationResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AnnotationResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return AnnotationResult(
        items: PersonalAnnotation.listFromJson(json[r'items']),
        page: mapValueOfType<int>(json, r'page'),
        pending: mapValueOfType<int>(json, r'pending'),
        sources: AnnotationSource.listFromJson(json[r'sources']),
        total: mapValueOfType<int>(json, r'total'),
      );
    }
    return null;
  }

  static List<AnnotationResult> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AnnotationResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AnnotationResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AnnotationResult> mapFromJson(dynamic json) {
    final map = <String, AnnotationResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AnnotationResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AnnotationResult-objects as value to a dart map
  static Map<String, List<AnnotationResult>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AnnotationResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AnnotationResult.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

