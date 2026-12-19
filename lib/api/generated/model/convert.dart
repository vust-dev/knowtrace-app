//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Convert {
  /// Returns a new [Convert] instance.
  Convert({
    this.baseRevisionId,
    this.documentId,
    this.folderId,
  });

  String? baseRevisionId;

  String? documentId;

  String? folderId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Convert &&
    other.baseRevisionId == baseRevisionId &&
    other.documentId == documentId &&
    other.folderId == folderId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (baseRevisionId == null ? 0 : baseRevisionId!.hashCode) +
    (documentId == null ? 0 : documentId!.hashCode) +
    (folderId == null ? 0 : folderId!.hashCode);

  @override
  String toString() => 'Convert[baseRevisionId=$baseRevisionId, documentId=$documentId, folderId=$folderId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.baseRevisionId != null) {
      json[r'base_revision_id'] = this.baseRevisionId;
    } else {
      json[r'base_revision_id'] = null;
    }
    if (this.documentId != null) {
      json[r'document_id'] = this.documentId;
    } else {
      json[r'document_id'] = null;
    }
    if (this.folderId != null) {
      json[r'folder_id'] = this.folderId;
    } else {
      json[r'folder_id'] = null;
    }
    return json;
  }

  /// Returns a new [Convert] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Convert? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return Convert(
        baseRevisionId: mapValueOfType<String>(json, r'base_revision_id'),
        documentId: mapValueOfType<String>(json, r'document_id'),
        folderId: mapValueOfType<String>(json, r'folder_id'),
      );
    }
    return null;
  }

  static List<Convert> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Convert>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Convert.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Convert> mapFromJson(dynamic json) {
    final map = <String, Convert>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Convert.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Convert-objects as value to a dart map
  static Map<String, List<Convert>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Convert>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Convert.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

