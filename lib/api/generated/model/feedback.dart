//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Feedback {
  /// Returns a new [Feedback] instance.
  Feedback({
    required this.revisionId,
    required this.vote,
  });

  String revisionId;

  FeedbackVoteEnum? vote;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Feedback &&
    other.revisionId == revisionId &&
    other.vote == vote;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (revisionId.hashCode) +
    (vote == null ? 0 : vote!.hashCode);

  @override
  String toString() => 'Feedback[revisionId=$revisionId, vote=$vote]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'revision_id'] = this.revisionId;
    if (this.vote != null) {
      json[r'vote'] = this.vote;
    } else {
      json[r'vote'] = null;
    }
    return json;
  }

  /// Returns a new [Feedback] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Feedback? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'revision_id'), 'Required key "Feedback[revision_id]" is missing from JSON.');
        assert(json[r'revision_id'] != null, 'Required key "Feedback[revision_id]" has a null value in JSON.');
        assert(json.containsKey(r'vote'), 'Required key "Feedback[vote]" is missing from JSON.');
        return true;
      }());

      return Feedback(
        revisionId: mapValueOfType<String>(json, r'revision_id')!,
        vote: FeedbackVoteEnum.fromJson(json[r'vote']),
      );
    }
    return null;
  }

  static List<Feedback> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Feedback>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Feedback.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Feedback> mapFromJson(dynamic json) {
    final map = <String, Feedback>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Feedback.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Feedback-objects as value to a dart map
  static Map<String, List<Feedback>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Feedback>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Feedback.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'revision_id',
    'vote',
  };
}


class FeedbackVoteEnum {
  /// Instantiate a new enum with the provided [value].
  const FeedbackVoteEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const helpful = FeedbackVoteEnum._(r'helpful');
  static const improve = FeedbackVoteEnum._(r'improve');

  /// List of all possible values in this [enum][FeedbackVoteEnum].
  static const values = <FeedbackVoteEnum>[
    helpful,
    improve,
  ];

  static FeedbackVoteEnum? fromJson(dynamic value) => FeedbackVoteEnumTypeTransformer().decode(value);

  static List<FeedbackVoteEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <FeedbackVoteEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FeedbackVoteEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [FeedbackVoteEnum] to String,
/// and [decode] dynamic data back to [FeedbackVoteEnum].
class FeedbackVoteEnumTypeTransformer {
  factory FeedbackVoteEnumTypeTransformer() => _instance ??= const FeedbackVoteEnumTypeTransformer._();

  const FeedbackVoteEnumTypeTransformer._();

  String encode(FeedbackVoteEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a FeedbackVoteEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  FeedbackVoteEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'helpful': return FeedbackVoteEnum.helpful;
        case r'improve': return FeedbackVoteEnum.improve;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [FeedbackVoteEnumTypeTransformer] instance.
  static FeedbackVoteEnumTypeTransformer? _instance;
}


