//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Limits {
  /// Returns a new [Limits] instance.
  Limits({
    this.attachmentExtensions = const [],
    this.badgesEnabled,
    this.feedbackEnabled,
    this.festivalsEnabled,
    this.maxShareDays,
    this.maxUploadSizeMb,
    this.minPasswordLength,
    this.profilesEnabled,
    this.publicUrl,
    this.referenceNewTab,
    this.rejectWeakPasswords,
    this.sessionExpireHours,
    this.shareBrandingEnabled,
  });

  List<String> attachmentExtensions;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? badgesEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? feedbackEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? festivalsEnabled;

  /// Minimum value: 1
  /// Maximum value: 365
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? maxShareDays;

  /// Minimum value: 1
  /// Maximum value: 1024
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? maxUploadSizeMb;

  /// Minimum value: 5
  /// Maximum value: 128
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? minPasswordLength;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? profilesEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? publicUrl;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? referenceNewTab;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? rejectWeakPasswords;

  /// Minimum value: 1
  /// Maximum value: 8760
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? sessionExpireHours;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? shareBrandingEnabled;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Limits &&
    _deepEquality.equals(other.attachmentExtensions, attachmentExtensions) &&
    other.badgesEnabled == badgesEnabled &&
    other.feedbackEnabled == feedbackEnabled &&
    other.festivalsEnabled == festivalsEnabled &&
    other.maxShareDays == maxShareDays &&
    other.maxUploadSizeMb == maxUploadSizeMb &&
    other.minPasswordLength == minPasswordLength &&
    other.profilesEnabled == profilesEnabled &&
    other.publicUrl == publicUrl &&
    other.referenceNewTab == referenceNewTab &&
    other.rejectWeakPasswords == rejectWeakPasswords &&
    other.sessionExpireHours == sessionExpireHours &&
    other.shareBrandingEnabled == shareBrandingEnabled;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (attachmentExtensions.hashCode) +
    (badgesEnabled == null ? 0 : badgesEnabled!.hashCode) +
    (feedbackEnabled == null ? 0 : feedbackEnabled!.hashCode) +
    (festivalsEnabled == null ? 0 : festivalsEnabled!.hashCode) +
    (maxShareDays == null ? 0 : maxShareDays!.hashCode) +
    (maxUploadSizeMb == null ? 0 : maxUploadSizeMb!.hashCode) +
    (minPasswordLength == null ? 0 : minPasswordLength!.hashCode) +
    (profilesEnabled == null ? 0 : profilesEnabled!.hashCode) +
    (publicUrl == null ? 0 : publicUrl!.hashCode) +
    (referenceNewTab == null ? 0 : referenceNewTab!.hashCode) +
    (rejectWeakPasswords == null ? 0 : rejectWeakPasswords!.hashCode) +
    (sessionExpireHours == null ? 0 : sessionExpireHours!.hashCode) +
    (shareBrandingEnabled == null ? 0 : shareBrandingEnabled!.hashCode);

  @override
  String toString() => 'Limits[attachmentExtensions=$attachmentExtensions, badgesEnabled=$badgesEnabled, feedbackEnabled=$feedbackEnabled, festivalsEnabled=$festivalsEnabled, maxShareDays=$maxShareDays, maxUploadSizeMb=$maxUploadSizeMb, minPasswordLength=$minPasswordLength, profilesEnabled=$profilesEnabled, publicUrl=$publicUrl, referenceNewTab=$referenceNewTab, rejectWeakPasswords=$rejectWeakPasswords, sessionExpireHours=$sessionExpireHours, shareBrandingEnabled=$shareBrandingEnabled]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'attachment_extensions'] = this.attachmentExtensions;
    if (this.badgesEnabled != null) {
      json[r'badges_enabled'] = this.badgesEnabled;
    } else {
      json[r'badges_enabled'] = null;
    }
    if (this.feedbackEnabled != null) {
      json[r'feedback_enabled'] = this.feedbackEnabled;
    } else {
      json[r'feedback_enabled'] = null;
    }
    if (this.festivalsEnabled != null) {
      json[r'festivals_enabled'] = this.festivalsEnabled;
    } else {
      json[r'festivals_enabled'] = null;
    }
    if (this.maxShareDays != null) {
      json[r'max_share_days'] = this.maxShareDays;
    } else {
      json[r'max_share_days'] = null;
    }
    if (this.maxUploadSizeMb != null) {
      json[r'max_upload_size_mb'] = this.maxUploadSizeMb;
    } else {
      json[r'max_upload_size_mb'] = null;
    }
    if (this.minPasswordLength != null) {
      json[r'min_password_length'] = this.minPasswordLength;
    } else {
      json[r'min_password_length'] = null;
    }
    if (this.profilesEnabled != null) {
      json[r'profiles_enabled'] = this.profilesEnabled;
    } else {
      json[r'profiles_enabled'] = null;
    }
    if (this.publicUrl != null) {
      json[r'public_url'] = this.publicUrl;
    } else {
      json[r'public_url'] = null;
    }
    if (this.referenceNewTab != null) {
      json[r'reference_new_tab'] = this.referenceNewTab;
    } else {
      json[r'reference_new_tab'] = null;
    }
    if (this.rejectWeakPasswords != null) {
      json[r'reject_weak_passwords'] = this.rejectWeakPasswords;
    } else {
      json[r'reject_weak_passwords'] = null;
    }
    if (this.sessionExpireHours != null) {
      json[r'session_expire_hours'] = this.sessionExpireHours;
    } else {
      json[r'session_expire_hours'] = null;
    }
    if (this.shareBrandingEnabled != null) {
      json[r'share_branding_enabled'] = this.shareBrandingEnabled;
    } else {
      json[r'share_branding_enabled'] = null;
    }
    return json;
  }

  /// Returns a new [Limits] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Limits? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return Limits(
        attachmentExtensions: json[r'attachment_extensions'] is Iterable
            ? (json[r'attachment_extensions'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        badgesEnabled: mapValueOfType<bool>(json, r'badges_enabled'),
        feedbackEnabled: mapValueOfType<bool>(json, r'feedback_enabled'),
        festivalsEnabled: mapValueOfType<bool>(json, r'festivals_enabled'),
        maxShareDays: mapValueOfType<int>(json, r'max_share_days'),
        maxUploadSizeMb: mapValueOfType<int>(json, r'max_upload_size_mb'),
        minPasswordLength: mapValueOfType<int>(json, r'min_password_length'),
        profilesEnabled: mapValueOfType<bool>(json, r'profiles_enabled'),
        publicUrl: mapValueOfType<String>(json, r'public_url'),
        referenceNewTab: mapValueOfType<bool>(json, r'reference_new_tab'),
        rejectWeakPasswords: mapValueOfType<bool>(json, r'reject_weak_passwords'),
        sessionExpireHours: mapValueOfType<int>(json, r'session_expire_hours'),
        shareBrandingEnabled: mapValueOfType<bool>(json, r'share_branding_enabled'),
      );
    }
    return null;
  }

  static List<Limits> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Limits>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Limits.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Limits> mapFromJson(dynamic json) {
    final map = <String, Limits>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Limits.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Limits-objects as value to a dart map
  static Map<String, List<Limits>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Limits>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Limits.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

