//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RoomImage {
  /// Returns a new [RoomImage] instance.
  RoomImage({
    required this.height,
    required this.id,
    required this.name,
    this.ordinal,
    this.position,
    required this.size,
    required this.width,
  });

  int height;

  String id;

  String name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? ordinal;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? position;

  int size;

  int width;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RoomImage &&
    other.height == height &&
    other.id == id &&
    other.name == name &&
    other.ordinal == ordinal &&
    other.position == position &&
    other.size == size &&
    other.width == width;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (height.hashCode) +
    (id.hashCode) +
    (name.hashCode) +
    (ordinal == null ? 0 : ordinal!.hashCode) +
    (position == null ? 0 : position!.hashCode) +
    (size.hashCode) +
    (width.hashCode);

  @override
  String toString() => 'RoomImage[height=$height, id=$id, name=$name, ordinal=$ordinal, position=$position, size=$size, width=$width]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'height'] = this.height;
      json[r'id'] = this.id;
      json[r'name'] = this.name;
    if (this.ordinal != null) {
      json[r'ordinal'] = this.ordinal;
    } else {
      json[r'ordinal'] = null;
    }
    if (this.position != null) {
      json[r'position'] = this.position;
    } else {
      json[r'position'] = null;
    }
      json[r'size'] = this.size;
      json[r'width'] = this.width;
    return json;
  }

  /// Returns a new [RoomImage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RoomImage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'height'), 'Required key "RoomImage[height]" is missing from JSON.');
        assert(json[r'height'] != null, 'Required key "RoomImage[height]" has a null value in JSON.');
        assert(json.containsKey(r'id'), 'Required key "RoomImage[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "RoomImage[id]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "RoomImage[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "RoomImage[name]" has a null value in JSON.');
        assert(json.containsKey(r'size'), 'Required key "RoomImage[size]" is missing from JSON.');
        assert(json[r'size'] != null, 'Required key "RoomImage[size]" has a null value in JSON.');
        assert(json.containsKey(r'width'), 'Required key "RoomImage[width]" is missing from JSON.');
        assert(json[r'width'] != null, 'Required key "RoomImage[width]" has a null value in JSON.');
        return true;
      }());

      return RoomImage(
        height: mapValueOfType<int>(json, r'height')!,
        id: mapValueOfType<String>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        ordinal: mapValueOfType<int>(json, r'ordinal'),
        position: mapValueOfType<int>(json, r'position'),
        size: mapValueOfType<int>(json, r'size')!,
        width: mapValueOfType<int>(json, r'width')!,
      );
    }
    return null;
  }

  static List<RoomImage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoomImage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoomImage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RoomImage> mapFromJson(dynamic json) {
    final map = <String, RoomImage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RoomImage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RoomImage-objects as value to a dart map
  static Map<String, List<RoomImage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RoomImage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RoomImage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'height',
    'id',
    'name',
    'size',
    'width',
  };
}

