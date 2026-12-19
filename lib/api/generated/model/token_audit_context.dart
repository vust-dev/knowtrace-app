//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class TokenAuditContext {
  /// Returns a new [TokenAuditContext] instance.
  TokenAuditContext({
    this.added = const [],
    this.removed = const [],
  });

  List<String> added;

  List<String> removed;

  @override
  bool operator ==(Object other) => identical(this, other) || other is TokenAuditContext &&
    _deepEquality.equals(other.added, added) &&
    _deepEquality.equals(other.removed, removed);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (added.hashCode) +
    (removed.hashCode);

  @override
  String toString() => 'TokenAuditContext[added=$added, removed=$removed]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'added'] = this.added;
      json[r'removed'] = this.removed;
    return json;
  }

  /// Returns a new [TokenAuditContext] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static TokenAuditContext? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'added'), 'Required key "TokenAuditContext[added]" is missing from JSON.');
        assert(json[r'added'] != null, 'Required key "TokenAuditContext[added]" has a null value in JSON.');
        assert(json.containsKey(r'removed'), 'Required key "TokenAuditContext[removed]" is missing from JSON.');
        assert(json[r'removed'] != null, 'Required key "TokenAuditContext[removed]" has a null value in JSON.');
        return true;
      }());

      return TokenAuditContext(
        added: json[r'added'] is Iterable
            ? (json[r'added'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        removed: json[r'removed'] is Iterable
            ? (json[r'removed'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<TokenAuditContext> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TokenAuditContext>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TokenAuditContext.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, TokenAuditContext> mapFromJson(dynamic json) {
    final map = <String, TokenAuditContext>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = TokenAuditContext.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of TokenAuditContext-objects as value to a dart map
  static Map<String, List<TokenAuditContext>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<TokenAuditContext>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = TokenAuditContext.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'added',
    'removed',
  };
}

