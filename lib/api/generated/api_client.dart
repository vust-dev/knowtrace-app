//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApiClient {
  ApiClient({this.basePath = 'http://localhost', this.authentication,});

  final String basePath;
  final Authentication? authentication;

  var _client = Client();
  final _defaultHeaderMap = <String, String>{};

  /// Returns the current HTTP [Client] instance to use in this class.
  ///
  /// The return value is guaranteed to never be null.
  Client get client => _client;

  /// Requests to use a new HTTP [Client] in this class.
  set client(Client newClient) {
    _client = newClient;
  }

  Map<String, String> get defaultHeaderMap => _defaultHeaderMap;

  void addDefaultHeader(String key, String value) {
     _defaultHeaderMap[key] = value;
  }

  // We don't use a Map<String, String> for queryParams.
  // If collectionFormat is 'multi', a key might appear multiple times.
  Future<Response> invokeAPI(
    String path,
    String method,
    List<QueryParam> queryParams,
    Object? body,
    Map<String, String> headerParams,
    Map<String, String> formParams,
    String? contentType,
  ) async {
    await authentication?.applyToParams(queryParams, headerParams);

    headerParams.addAll(_defaultHeaderMap);
    if (contentType != null) {
      headerParams['Content-Type'] = contentType;
    }

    final urlEncodedQueryParams = queryParams.map((param) => '$param');
    final queryString = urlEncodedQueryParams.isNotEmpty ? '?${urlEncodedQueryParams.join('&')}' : '';
    final uri = Uri.parse('$basePath$path$queryString');

    try {
      // Special case for uploading a single file which isn't a 'multipart/form-data'.
      if (
        body is MultipartFile && (contentType == null ||
        !contentType.toLowerCase().startsWith('multipart/form-data'))
      ) {
        final request = StreamedRequest(method, uri);
        request.headers.addAll(headerParams);
        request.contentLength = body.length;
        body.finalize().listen(
          request.sink.add,
          onDone: request.sink.close,
          // ignore: avoid_types_on_closure_parameters
          onError: (Object error, StackTrace trace) => request.sink.close(),
          cancelOnError: true,
        );
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      if (body is MultipartRequest) {
        final request = MultipartRequest(method, uri);
        request.fields.addAll(body.fields);
        request.files.addAll(body.files);
        request.headers.addAll(body.headers);
        request.headers.addAll(headerParams);
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      final msgBody = contentType == 'application/x-www-form-urlencoded'
        ? formParams
        : await serializeAsync(body);
      final nullableHeaderParams = headerParams.isEmpty ? null : headerParams;

      switch(method) {
        case 'POST': return await _client.post(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'PUT': return await _client.put(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'DELETE': return await _client.delete(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'PATCH': return await _client.patch(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'HEAD': return await _client.head(uri, headers: nullableHeaderParams,);
        case 'GET': return await _client.get(uri, headers: nullableHeaderParams,);
      }
    } on SocketException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Socket operation failed: $method $path',
        error,
        trace,
      );
    } on TlsException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'TLS/SSL communication failed: $method $path',
        error,
        trace,
      );
    } on IOException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'I/O operation failed: $method $path',
        error,
        trace,
      );
    } on ClientException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'HTTP connection failed: $method $path',
        error,
        trace,
      );
    } on Exception catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Exception occurred: $method $path',
        error,
        trace,
      );
    }

    throw ApiException(
      HttpStatus.badRequest,
      'Invalid HTTP operation: $method $path',
    );
  }

  Future<dynamic> deserializeAsync(String value, String targetType, {bool growable = false,}) async =>
    // ignore: deprecated_member_use_from_same_package
    deserialize(value, targetType, growable: growable);

  @Deprecated('Scheduled for removal in OpenAPI Generator 6.x. Use deserializeAsync() instead.')
  dynamic deserialize(String value, String targetType, {bool growable = false,}) {
    // Remove all spaces. Necessary for regular expressions as well.
    targetType = targetType.replaceAll(' ', ''); // ignore: parameter_assignments

    // If the expected target type is String, nothing to do...
    return targetType == 'String'
      ? value
      : fromJson(json.decode(value), targetType, growable: growable);
  }

  // ignore: deprecated_member_use_from_same_package
  Future<String> serializeAsync(Object? value) async => serialize(value);

  @Deprecated('Scheduled for removal in OpenAPI Generator 6.x. Use serializeAsync() instead.')
  String serialize(Object? value) => value == null ? '' : json.encode(value);

  /// Returns a native instance of an OpenAPI class matching the [specified type][targetType].
  static dynamic fromJson(dynamic value, String targetType, {bool growable = false,}) {
    try {
      switch (targetType) {
        case 'String':
          return value is String ? value : value.toString();
        case 'int':
          return value is int ? value : int.parse('$value');
        case 'double':
          return value is double ? value : double.parse('$value');
        case 'bool':
          if (value is bool) {
            return value;
          }
          final valueString = '$value'.toLowerCase();
          return valueString == 'true' || valueString == '1';
        case 'DateTime':
          return value is DateTime ? value : DateTime.tryParse(value);
        case 'Account':
          return Account.fromJson(value);
        case 'Active':
          return Active.fromJson(value);
        case 'AnnotationChange':
          return AnnotationChange.fromJson(value);
        case 'AnnotationChanges':
          return AnnotationChanges.fromJson(value);
        case 'AnnotationResult':
          return AnnotationResult.fromJson(value);
        case 'AnnotationSource':
          return AnnotationSource.fromJson(value);
        case 'ApiError':
          return ApiError.fromJson(value);
        case 'Appearance':
          return Appearance.fromJson(value);
        case 'ArticleDetail':
          return ArticleDetail.fromJson(value);
        case 'Assignment':
          return Assignment.fromJson(value);
        case 'AttachmentEntry':
          return AttachmentEntry.fromJson(value);
        case 'AuditRecord':
          return AuditRecord.fromJson(value);
        case 'AuditRecordContext':
          return AuditRecordContext.fromJson(value);
        case 'AuthorizedProject':
          return AuthorizedProject.fromJson(value);
        case 'Avatar':
          return Avatar.fromJson(value);
        case 'AvatarFrame':
          return AvatarFrame.fromJson(value);
        case 'BackupSettings':
          return BackupSettings.fromJson(value);
        case 'BadgeReceipt':
          return BadgeReceipt.fromJson(value);
        case 'BadgeSelection':
          return BadgeSelection.fromJson(value);
        case 'CleanupConfirmation':
          return CleanupConfirmation.fromJson(value);
        case 'CleanupPolicy':
          return CleanupPolicy.fromJson(value);
        case 'ContextAdd':
          return ContextAdd.fromJson(value);
        case 'ContextEdit':
          return ContextEdit.fromJson(value);
        case 'ContextEntry':
          return ContextEntry.fromJson(value);
        case 'ContextEvent':
          return ContextEvent.fromJson(value);
        case 'ContextResult':
          return ContextResult.fromJson(value);
        case 'ContributionProfile200Response':
          return ContributionProfile200Response.fromJson(value);
        case 'Convert':
          return Convert.fromJson(value);
        case 'CreateAnnotation':
          return CreateAnnotation.fromJson(value);
        case 'CreateShare':
          return CreateShare.fromJson(value);
        case 'CreatedWorkspace':
          return CreatedWorkspace.fromJson(value);
        case 'Credentials':
          return Credentials.fromJson(value);
        case 'DefaultProject':
          return DefaultProject.fromJson(value);
        case 'DefaultWorkspace':
          return DefaultWorkspace.fromJson(value);
        case 'DeleteAnnotation':
          return DeleteAnnotation.fromJson(value);
        case 'DeleteNoteApiV1MemosIdDelete200Response':
          return DeleteNoteApiV1MemosIdDelete200Response.fromJson(value);
        case 'Deletion':
          return Deletion.fromJson(value);
        case 'DeletionPreview':
          return DeletionPreview.fromJson(value);
        case 'DocumentEntry':
          return DocumentEntry.fromJson(value);
        case 'DocumentEntryReferenceImpactInner':
          return DocumentEntryReferenceImpactInner.fromJson(value);
        case 'DocumentExport':
          return DocumentExport.fromJson(value);
        case 'DocumentReference':
          return DocumentReference.fromJson(value);
        case 'DraftEntry':
          return DraftEntry.fromJson(value);
        case 'DraftMeta':
          return DraftMeta.fromJson(value);
        case 'EditAnnotation':
          return EditAnnotation.fromJson(value);
        case 'Feedback':
          return Feedback.fromJson(value);
        case 'FolderData':
          return FolderData.fromJson(value);
        case 'FolderEntry':
          return FolderEntry.fromJson(value);
        case 'Grant':
          return Grant.fromJson(value);
        case 'Handover':
          return Handover.fromJson(value);
        case 'HandoverSpace':
          return HandoverSpace.fromJson(value);
        case 'HealthResult':
          return HealthResult.fromJson(value);
        case 'IdentityApiV1TokensCurrentGet200Response':
          return IdentityApiV1TokensCurrentGet200Response.fromJson(value);
        case 'IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner':
          return IdentityApiV1TokensCurrentGet200ResponseWorkspacesInner.fromJson(value);
        case 'InstanceStatistics':
          return InstanceStatistics.fromJson(value);
        case 'InstanceStatisticsCounts':
          return InstanceStatisticsCounts.fromJson(value);
        case 'InstanceStatisticsProjectsInner':
          return InstanceStatisticsProjectsInner.fromJson(value);
        case 'InstanceStatisticsStorage':
          return InstanceStatisticsStorage.fromJson(value);
        case 'KnowledgeSource':
          return KnowledgeSource.fromJson(value);
        case 'Limits':
          return Limits.fromJson(value);
        case 'Link':
          return Link.fromJson(value);
        case 'Membership':
          return Membership.fromJson(value);
        case 'MemoEntry':
          return MemoEntry.fromJson(value);
        case 'Named':
          return Named.fromJson(value);
        case 'NewUser':
          return NewUser.fromJson(value);
        case 'Note':
          return Note.fromJson(value);
        case 'Password':
          return Password.fromJson(value);
        case 'PersonalActivityEntry':
          return PersonalActivityEntry.fromJson(value);
        case 'PersonalAnnotation':
          return PersonalAnnotation.fromJson(value);
        case 'ProfileSummary':
          return ProfileSummary.fromJson(value);
        case 'ProfileSummaryBadge':
          return ProfileSummaryBadge.fromJson(value);
        case 'ProfileSummaryStats':
          return ProfileSummaryStats.fromJson(value);
        case 'ProjectContext':
          return ProjectContext.fromJson(value);
        case 'ProjectEntry':
          return ProjectEntry.fromJson(value);
        case 'ProjectPurgePreview':
          return ProjectPurgePreview.fromJson(value);
        case 'ProjectTransferDetails':
          return ProjectTransferDetails.fromJson(value);
        case 'Purge':
          return Purge.fromJson(value);
        case 'PurgeProject':
          return PurgeProject.fromJson(value);
        case 'PurgeWorkspace':
          return PurgeWorkspace.fromJson(value);
        case 'ResourceLocation':
          return ResourceLocation.fromJson(value);
        case 'Restore':
          return Restore.fromJson(value);
        case 'RevisionDetail':
          return RevisionDetail.fromJson(value);
        case 'RevisionEntry':
          return RevisionEntry.fromJson(value);
        case 'RoleInput':
          return RoleInput.fromJson(value);
        case 'Room':
          return Room.fromJson(value);
        case 'RoomCreate':
          return RoomCreate.fromJson(value);
        case 'RoomIdentity':
          return RoomIdentity.fromJson(value);
        case 'RoomImage':
          return RoomImage.fromJson(value);
        case 'RoomJoin':
          return RoomJoin.fromJson(value);
        case 'RoomMember':
          return RoomMember.fromJson(value);
        case 'RoomMessage':
          return RoomMessage.fromJson(value);
        case 'RoomOK':
          return RoomOK.fromJson(value);
        case 'RoomPage':
          return RoomPage.fromJson(value);
        case 'RoomPost':
          return RoomPost.fromJson(value);
        case 'RoomPublish':
          return RoomPublish.fromJson(value);
        case 'RoomReceipt':
          return RoomReceipt.fromJson(value);
        case 'RoomReference':
          return RoomReference.fromJson(value);
        case 'RoomReferenceInput':
          return RoomReferenceInput.fromJson(value);
        case 'Save':
          return Save.fromJson(value);
        case 'SearchHit':
          return SearchHit.fromJson(value);
        case 'ServerCapabilities':
          return ServerCapabilities.fromJson(value);
        case 'ShareAuditContext':
          return ShareAuditContext.fromJson(value);
        case 'Sharing':
          return Sharing.fromJson(value);
        case 'SharingRule':
          return SharingRule.fromJson(value);
        case 'SharingState':
          return SharingState.fromJson(value);
        case 'SharingStateNoticesInner':
          return SharingStateNoticesInner.fromJson(value);
        case 'StartupStatus':
          return StartupStatus.fromJson(value);
        case 'Success':
          return Success.fromJson(value);
        case 'TokenAuditContext':
          return TokenAuditContext.fromJson(value);
        case 'TokenScope':
          return TokenScopeTypeTransformer().decode(value);
        case 'TokenUpdate':
          return TokenUpdate.fromJson(value);
        case 'TransferProject':
          return TransferProject.fromJson(value);
        case 'TreeMove':
          return TreeMove.fromJson(value);
        case 'Visit':
          return Visit.fromJson(value);
        case 'WorkspaceEntry':
          return WorkspaceEntry.fromJson(value);
        default:
          dynamic match;
          if (value is List && (match = _regList.firstMatch(targetType)?.group(1)) != null) {
            return value
              .map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,))
              .toList(growable: growable);
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)?.group(1)) != null) {
            return value
              .map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,))
              .toSet();
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)?.group(1)) != null) {
            return Map<String, dynamic>.fromIterables(
              value.keys.cast<String>(),
              value.values.map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,)),
            );
          }
      }
    } on Exception catch (error, trace) {
      throw ApiException.withInner(HttpStatus.internalServerError, 'Exception during deserialization.', error, trace,);
    }
    throw ApiException(HttpStatus.internalServerError, 'Could not find a suitable class for deserialization',);
  }
}

/// Primarily intended for use in an isolate.
class DeserializationMessage {
  const DeserializationMessage({
    required this.json,
    required this.targetType,
    this.growable = false,
  });

  /// The JSON value to deserialize.
  final String json;

  /// Target type to deserialize to.
  final String targetType;

  /// Whether to make deserialized lists or maps growable.
  final bool growable;
}

/// Primarily intended for use in an isolate.
Future<dynamic> decodeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
    ? message.json
    : json.decode(message.json);
}

/// Primarily intended for use in an isolate.
Future<dynamic> deserializeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
    ? message.json
    : ApiClient.fromJson(
        json.decode(message.json),
        targetType,
        growable: message.growable,
      );
}

/// Primarily intended for use in an isolate.
Future<String> serializeAsync(Object? value) async => value == null ? '' : json.encode(value);
