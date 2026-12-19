//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ProfileSummaryBadge {
  /// Returns a new [ProfileSummaryBadge] instance.
  ProfileSummaryBadge({
    required this.badge,
    required this.featured,
  });

  /// 勋章标识，客户端可跳过未知标识。
  String badge;

  /// 展示位次，未置顶时为 null。
  ///
  /// Minimum value: 1
  /// Maximum value: 3
  int? featured;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ProfileSummaryBadge &&
    other.badge == badge &&
    other.featured == featured;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (badge.hashCode) +
    (featured == null ? 0 : featured!.hashCode);

  @override
  String toString() => 'ProfileSummaryBadge[badge=$badge, featured=$featured]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'badge'] = this.badge;
    if (this.featured != null) {
      json[r'featured'] = this.featured;
    } else {
      json[r'featured'] = null;
    }
    return json;
  }

  /// Returns a new [ProfileSummaryBadge] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ProfileSummaryBadge? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'badge'), 'Required key "ProfileSummaryBadge[badge]" is missing from JSON.');
        assert(json[r'badge'] != null, 'Required key "ProfileSummaryBadge[badge]" has a null value in JSON.');
        assert(json.containsKey(r'featured'), 'Required key "ProfileSummaryBadge[featured]" is missing from JSON.');
        return true;
      }());

      return ProfileSummaryBadge(
        badge: mapValueOfType<String>(json, r'badge')!,
        featured: mapValueOfType<int>(json, r'featured'),
      );
    }
    return null;
  }

  static List<ProfileSummaryBadge> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ProfileSummaryBadge>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ProfileSummaryBadge.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ProfileSummaryBadge> mapFromJson(dynamic json) {
    final map = <String, ProfileSummaryBadge>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ProfileSummaryBadge.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ProfileSummaryBadge-objects as value to a dart map
  static Map<String, List<ProfileSummaryBadge>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ProfileSummaryBadge>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ProfileSummaryBadge.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'badge',
    'featured',
  };
}

