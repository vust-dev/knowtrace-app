//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class TokenScope {
  /// Instantiate a new enum with the provided [value].
  const TokenScope._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const read = TokenScope._(r'read');
  static const workspaceColonCreate = TokenScope._(r'workspace:create');
  static const projectColonCreate = TokenScope._(r'project:create');
  static const docColonCreate = TokenScope._(r'doc:create');
  static const docColonUpdate = TokenScope._(r'doc:update');
  static const docColonDelete = TokenScope._(r'doc:delete');
  static const folderColonManage = TokenScope._(r'folder:manage');
  static const memoColonManage = TokenScope._(r'memo:manage');
  static const memoColonDelete = TokenScope._(r'memo:delete');
  static const docColonImage = TokenScope._(r'doc:image');
  static const attachmentColonUpload = TokenScope._(r'attachment:upload');
  static const annotationColonRead = TokenScope._(r'annotation:read');
  static const annotationColonManage = TokenScope._(r'annotation:manage');
  static const contextColonManage = TokenScope._(r'context:manage');
  static const roomColonRead = TokenScope._(r'room:read');
  static const roomColonSend = TokenScope._(r'room:send');
  static const roomColonManage = TokenScope._(r'room:manage');

  /// List of all possible values in this [enum][TokenScope].
  static const values = <TokenScope>[
    read,
    workspaceColonCreate,
    projectColonCreate,
    docColonCreate,
    docColonUpdate,
    docColonDelete,
    folderColonManage,
    memoColonManage,
    memoColonDelete,
    docColonImage,
    attachmentColonUpload,
    annotationColonRead,
    annotationColonManage,
    contextColonManage,
    roomColonRead,
    roomColonSend,
    roomColonManage,
  ];

  static TokenScope? fromJson(dynamic value) => TokenScopeTypeTransformer().decode(value);

  static List<TokenScope> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TokenScope>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TokenScope.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [TokenScope] to String,
/// and [decode] dynamic data back to [TokenScope].
class TokenScopeTypeTransformer {
  factory TokenScopeTypeTransformer() => _instance ??= const TokenScopeTypeTransformer._();

  const TokenScopeTypeTransformer._();

  String encode(TokenScope data) => data.value;

  /// Decodes a [dynamic value][data] to a TokenScope.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  TokenScope? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'read': return TokenScope.read;
        case r'workspace:create': return TokenScope.workspaceColonCreate;
        case r'project:create': return TokenScope.projectColonCreate;
        case r'doc:create': return TokenScope.docColonCreate;
        case r'doc:update': return TokenScope.docColonUpdate;
        case r'doc:delete': return TokenScope.docColonDelete;
        case r'folder:manage': return TokenScope.folderColonManage;
        case r'memo:manage': return TokenScope.memoColonManage;
        case r'memo:delete': return TokenScope.memoColonDelete;
        case r'doc:image': return TokenScope.docColonImage;
        case r'attachment:upload': return TokenScope.attachmentColonUpload;
        case r'annotation:read': return TokenScope.annotationColonRead;
        case r'annotation:manage': return TokenScope.annotationColonManage;
        case r'context:manage': return TokenScope.contextColonManage;
        case r'room:read': return TokenScope.roomColonRead;
        case r'room:send': return TokenScope.roomColonSend;
        case r'room:manage': return TokenScope.roomColonManage;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [TokenScopeTypeTransformer] instance.
  static TokenScopeTypeTransformer? _instance;
}

