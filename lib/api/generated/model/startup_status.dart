//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class StartupStatus {
  /// Returns a new [StartupStatus] instance.
  StartupStatus({
    this.deletedAccount,
    required this.festivalsEnabled,
    required this.initialized,
    required this.serverTime,
    required this.shareBrandingEnabled,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? deletedAccount;

  bool festivalsEnabled;

  bool initialized;

  DateTime serverTime;

  bool shareBrandingEnabled;

  @override
  bool operator ==(Object other) => identical(this, other) || other is StartupStatus &&
    other.deletedAccount == deletedAccount &&
    other.festivalsEnabled == festivalsEnabled &&
    other.initialized == initialized &&
    other.serverTime == serverTime &&
    other.shareBrandingEnabled == shareBrandingEnabled;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (deletedAccount == null ? 0 : deletedAccount!.hashCode) +
    (festivalsEnabled.hashCode) +
    (initialized.hashCode) +
    (serverTime.hashCode) +
    (shareBrandingEnabled.hashCode);

  @override
  String toString() => 'StartupStatus[deletedAccount=$deletedAccount, festivalsEnabled=$festivalsEnabled, initialized=$initialized, serverTime=$serverTime, shareBrandingEnabled=$shareBrandingEnabled]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.deletedAccount != null) {
      json[r'deleted_account'] = this.deletedAccount;
    } else {
      json[r'deleted_account'] = null;
    }
      json[r'festivals_enabled'] = this.festivalsEnabled;
      json[r'initialized'] = this.initialized;
      json[r'server_time'] = this.serverTime.toUtc().toIso8601String();
      json[r'share_branding_enabled'] = this.shareBrandingEnabled;
    return json;
  }

  /// Returns a new [StartupStatus] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static StartupStatus? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'festivals_enabled'), 'Required key "StartupStatus[festivals_enabled]" is missing from JSON.');
        assert(json[r'festivals_enabled'] != null, 'Required key "StartupStatus[festivals_enabled]" has a null value in JSON.');
        assert(json.containsKey(r'initialized'), 'Required key "StartupStatus[initialized]" is missing from JSON.');
        assert(json[r'initialized'] != null, 'Required key "StartupStatus[initialized]" has a null value in JSON.');
        assert(json.containsKey(r'server_time'), 'Required key "StartupStatus[server_time]" is missing from JSON.');
        assert(json[r'server_time'] != null, 'Required key "StartupStatus[server_time]" has a null value in JSON.');
        assert(json.containsKey(r'share_branding_enabled'), 'Required key "StartupStatus[share_branding_enabled]" is missing from JSON.');
        assert(json[r'share_branding_enabled'] != null, 'Required key "StartupStatus[share_branding_enabled]" has a null value in JSON.');
        return true;
      }());

      return StartupStatus(
        deletedAccount: mapValueOfType<String>(json, r'deleted_account'),
        festivalsEnabled: mapValueOfType<bool>(json, r'festivals_enabled')!,
        initialized: mapValueOfType<bool>(json, r'initialized')!,
        serverTime: mapDateTime(json, r'server_time', r'')!,
        shareBrandingEnabled: mapValueOfType<bool>(json, r'share_branding_enabled')!,
      );
    }
    return null;
  }

  static List<StartupStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <StartupStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = StartupStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, StartupStatus> mapFromJson(dynamic json) {
    final map = <String, StartupStatus>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = StartupStatus.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of StartupStatus-objects as value to a dart map
  static Map<String, List<StartupStatus>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<StartupStatus>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = StartupStatus.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'festivals_enabled',
    'initialized',
    'server_time',
    'share_branding_enabled',
  };
}

