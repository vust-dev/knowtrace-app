//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AvatarFrame {
  /// Returns a new [AvatarFrame] instance.
  AvatarFrame({
    required this.avatarFrame,
  });

  /// 佩戴的勋章标识，null 表示卸下
  String? avatarFrame;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AvatarFrame &&
    other.avatarFrame == avatarFrame;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (avatarFrame == null ? 0 : avatarFrame!.hashCode);

  @override
  String toString() => 'AvatarFrame[avatarFrame=$avatarFrame]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.avatarFrame != null) {
      json[r'avatar_frame'] = this.avatarFrame;
    } else {
      json[r'avatar_frame'] = null;
    }
    return json;
  }

  /// Returns a new [AvatarFrame] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AvatarFrame? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'avatar_frame'), 'Required key "AvatarFrame[avatar_frame]" is missing from JSON.');
        return true;
      }());

      return AvatarFrame(
        avatarFrame: mapValueOfType<String>(json, r'avatar_frame'),
      );
    }
    return null;
  }

  static List<AvatarFrame> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AvatarFrame>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AvatarFrame.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AvatarFrame> mapFromJson(dynamic json) {
    final map = <String, AvatarFrame>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AvatarFrame.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AvatarFrame-objects as value to a dart map
  static Map<String, List<AvatarFrame>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AvatarFrame>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AvatarFrame.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'avatar_frame',
  };
}

