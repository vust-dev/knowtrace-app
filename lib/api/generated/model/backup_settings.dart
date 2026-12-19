//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class BackupSettings {
  /// Returns a new [BackupSettings] instance.
  BackupSettings({
    required this.allowHttp,
    this.certificatePin,
    required this.enabled,
    this.encrypted,
    this.encryptionPassword,
    required this.keep,
    this.password,
    required this.runTime,
    required this.url,
    required this.username,
    required this.weekday,
  });

  bool allowHttp;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? certificatePin;

  bool enabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? encrypted;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? encryptionPassword;

  /// Minimum value: 0
  /// Maximum value: 10000
  int keep;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? password;

  String runTime;

  String url;

  String username;

  /// Minimum value: 0
  /// Maximum value: 7
  int weekday;

  @override
  bool operator ==(Object other) => identical(this, other) || other is BackupSettings &&
    other.allowHttp == allowHttp &&
    other.certificatePin == certificatePin &&
    other.enabled == enabled &&
    other.encrypted == encrypted &&
    other.encryptionPassword == encryptionPassword &&
    other.keep == keep &&
    other.password == password &&
    other.runTime == runTime &&
    other.url == url &&
    other.username == username &&
    other.weekday == weekday;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (allowHttp.hashCode) +
    (certificatePin == null ? 0 : certificatePin!.hashCode) +
    (enabled.hashCode) +
    (encrypted == null ? 0 : encrypted!.hashCode) +
    (encryptionPassword == null ? 0 : encryptionPassword!.hashCode) +
    (keep.hashCode) +
    (password == null ? 0 : password!.hashCode) +
    (runTime.hashCode) +
    (url.hashCode) +
    (username.hashCode) +
    (weekday.hashCode);

  @override
  String toString() => 'BackupSettings[allowHttp=$allowHttp, certificatePin=$certificatePin, enabled=$enabled, encrypted=$encrypted, encryptionPassword=$encryptionPassword, keep=$keep, password=$password, runTime=$runTime, url=$url, username=$username, weekday=$weekday]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'allow_http'] = this.allowHttp;
    if (this.certificatePin != null) {
      json[r'certificate_pin'] = this.certificatePin;
    } else {
      json[r'certificate_pin'] = null;
    }
      json[r'enabled'] = this.enabled;
    if (this.encrypted != null) {
      json[r'encrypted'] = this.encrypted;
    } else {
      json[r'encrypted'] = null;
    }
    if (this.encryptionPassword != null) {
      json[r'encryption_password'] = this.encryptionPassword;
    } else {
      json[r'encryption_password'] = null;
    }
      json[r'keep'] = this.keep;
    if (this.password != null) {
      json[r'password'] = this.password;
    } else {
      json[r'password'] = null;
    }
      json[r'run_time'] = this.runTime;
      json[r'url'] = this.url;
      json[r'username'] = this.username;
      json[r'weekday'] = this.weekday;
    return json;
  }

  /// Returns a new [BackupSettings] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BackupSettings? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'allow_http'), 'Required key "BackupSettings[allow_http]" is missing from JSON.');
        assert(json[r'allow_http'] != null, 'Required key "BackupSettings[allow_http]" has a null value in JSON.');
        assert(json.containsKey(r'enabled'), 'Required key "BackupSettings[enabled]" is missing from JSON.');
        assert(json[r'enabled'] != null, 'Required key "BackupSettings[enabled]" has a null value in JSON.');
        assert(json.containsKey(r'keep'), 'Required key "BackupSettings[keep]" is missing from JSON.');
        assert(json[r'keep'] != null, 'Required key "BackupSettings[keep]" has a null value in JSON.');
        assert(json.containsKey(r'run_time'), 'Required key "BackupSettings[run_time]" is missing from JSON.');
        assert(json[r'run_time'] != null, 'Required key "BackupSettings[run_time]" has a null value in JSON.');
        assert(json.containsKey(r'url'), 'Required key "BackupSettings[url]" is missing from JSON.');
        assert(json[r'url'] != null, 'Required key "BackupSettings[url]" has a null value in JSON.');
        assert(json.containsKey(r'username'), 'Required key "BackupSettings[username]" is missing from JSON.');
        assert(json[r'username'] != null, 'Required key "BackupSettings[username]" has a null value in JSON.');
        assert(json.containsKey(r'weekday'), 'Required key "BackupSettings[weekday]" is missing from JSON.');
        assert(json[r'weekday'] != null, 'Required key "BackupSettings[weekday]" has a null value in JSON.');
        return true;
      }());

      return BackupSettings(
        allowHttp: mapValueOfType<bool>(json, r'allow_http')!,
        certificatePin: mapValueOfType<String>(json, r'certificate_pin'),
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        encrypted: mapValueOfType<bool>(json, r'encrypted'),
        encryptionPassword: mapValueOfType<String>(json, r'encryption_password'),
        keep: mapValueOfType<int>(json, r'keep')!,
        password: mapValueOfType<String>(json, r'password'),
        runTime: mapValueOfType<String>(json, r'run_time')!,
        url: mapValueOfType<String>(json, r'url')!,
        username: mapValueOfType<String>(json, r'username')!,
        weekday: mapValueOfType<int>(json, r'weekday')!,
      );
    }
    return null;
  }

  static List<BackupSettings> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BackupSettings>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BackupSettings.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BackupSettings> mapFromJson(dynamic json) {
    final map = <String, BackupSettings>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BackupSettings.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BackupSettings-objects as value to a dart map
  static Map<String, List<BackupSettings>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<BackupSettings>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BackupSettings.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'allow_http',
    'enabled',
    'keep',
    'run_time',
    'url',
    'username',
    'weekday',
  };
}

