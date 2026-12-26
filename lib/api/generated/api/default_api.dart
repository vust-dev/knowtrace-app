//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class DefaultApi {
  DefaultApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Document Activity
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> activityApiV1DocumentsIdActivityGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/activity'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Document Activity
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> activityApiV1DocumentsIdActivityGet(String id,) async {
    final response = await activityApiV1DocumentsIdActivityGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 按当前 config_version 和文章修订添加，默认按需读取，按需必填摘要。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [ContextAdd] contextAdd (required):
  Future<Response> addContextEntryWithHttpInfo(String id, ContextAdd contextAdd,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/context/entries'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = contextAdd;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 按当前 config_version 和文章修订添加，默认按需读取，按需必填摘要。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [ContextAdd] contextAdd (required):
  Future<ContextResult?> addContextEntry(String id, ContextAdd contextAdd,) async {
    final response = await addContextEntryWithHttpInfo(id, contextAdd,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ContextResult',) as ContextResult;
    
    }
    return null;
  }

  /// 查看个人批注
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> annotationWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/annotations/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 查看个人批注
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<PersonalAnnotation?> annotation(String id,) async {
    final response = await annotationWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'PersonalAnnotation',) as PersonalAnnotation;
    
    }
    return null;
  }

  /// 本人会话增量同步
  ///
  /// 首次不带 cursor，全量重建本人数据。按返回顺序覆盖或删除，处理后持久化 next_cursor。has_more 为真时继续拉取。来源权限按实时状态返回。HTTP 410 SYNC_RESET 表示丢弃旧游标并重建缓存，保留待同步草稿。仅支持会话。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] cursor:
  ///
  /// * [int] limit:
  Future<Response> annotationChangesWithHttpInfo({ String? cursor, int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/annotations/changes';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (cursor != null) {
      queryParams.addAll(_queryParams('', 'cursor', cursor));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 本人会话增量同步
  ///
  /// 首次不带 cursor，全量重建本人数据。按返回顺序覆盖或删除，处理后持久化 next_cursor。has_more 为真时继续拉取。来源权限按实时状态返回。HTTP 410 SYNC_RESET 表示丢弃旧游标并重建缓存，保留待同步草稿。仅支持会话。
  ///
  /// Parameters:
  ///
  /// * [String] cursor:
  ///
  /// * [int] limit:
  Future<AnnotationChanges?> annotationChanges({ String? cursor, int? limit, }) async {
    final response = await annotationChangesWithHttpInfo( cursor: cursor, limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'AnnotationChanges',) as AnnotationChanges;
    
    }
    return null;
  }

  /// 我的批注
  ///
  /// summary=true 返回待处理计数，否则返回每页 20 条的列表。sort=created 按创建时间倒序，默认按修改时间倒序。令牌需 annotation:read，来源仅限当前获授权的可见项目。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///
  /// * [String] q:
  ///
  /// * [String] workspaceId:
  ///
  /// * [String] projectId:
  ///
  /// * [String] documentId:
  ///
  /// * [int] page:
  ///
  /// * [bool] summary:
  ///
  /// * [String] sort:
  Future<Response> annotationsWithHttpInfo({ String? status, String? q, String? workspaceId, String? projectId, String? documentId, int? page, bool? summary, String? sort, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/annotations';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
    }
    if (q != null) {
      queryParams.addAll(_queryParams('', 'q', q));
    }
    if (workspaceId != null) {
      queryParams.addAll(_queryParams('', 'workspace_id', workspaceId));
    }
    if (projectId != null) {
      queryParams.addAll(_queryParams('', 'project_id', projectId));
    }
    if (documentId != null) {
      queryParams.addAll(_queryParams('', 'document_id', documentId));
    }
    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (summary != null) {
      queryParams.addAll(_queryParams('', 'summary', summary));
    }
    if (sort != null) {
      queryParams.addAll(_queryParams('', 'sort', sort));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 我的批注
  ///
  /// summary=true 返回待处理计数，否则返回每页 20 条的列表。sort=created 按创建时间倒序，默认按修改时间倒序。令牌需 annotation:read，来源仅限当前获授权的可见项目。
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///
  /// * [String] q:
  ///
  /// * [String] workspaceId:
  ///
  /// * [String] projectId:
  ///
  /// * [String] documentId:
  ///
  /// * [int] page:
  ///
  /// * [bool] summary:
  ///
  /// * [String] sort:
  Future<AnnotationResult?> annotations({ String? status, String? q, String? workspaceId, String? projectId, String? documentId, int? page, bool? summary, String? sort, }) async {
    final response = await annotationsWithHttpInfo( status: status, q: q, workspaceId: workspaceId, projectId: projectId, documentId: documentId, page: page, summary: summary, sort: sort, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'AnnotationResult',) as AnnotationResult;
    
    }
    return null;
  }

  /// 创建者或空间所有者归档为只读。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  Future<Response> archiveRoomWithHttpInfo(String id, String roomId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/archive'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 创建者或空间所有者归档为只读。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  Future<RoomOK?> archiveRoom(String id, String roomId,) async {
    final response = await archiveRoomWithHttpInfo(id, roomId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RoomOK',) as RoomOK;
    
    }
    return null;
  }

  /// Assign
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Membership] membership (required):
  Future<Response> assignApiV1WorkspacesIdMembersPutWithHttpInfo(String id, Membership membership,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/members'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = membership;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Assign
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Membership] membership (required):
  Future<Object?> assignApiV1WorkspacesIdMembersPut(String id, Membership membership,) async {
    final response = await assignApiV1WorkspacesIdMembersPutWithHttpInfo(id, membership,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Assign Roles
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Assignment] assignment (required):
  Future<Response> assignRolesApiV1UsersIdRolesPutWithHttpInfo(String id, Assignment assignment,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/users/{id}/roles'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = assignment;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Assign Roles
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Assignment] assignment (required):
  Future<Object?> assignRolesApiV1UsersIdRolesPut(String id, Assignment assignment,) async {
    final response = await assignRolesApiV1UsersIdRolesPutWithHttpInfo(id, assignment,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// BackupHistory
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] offset:
  Future<Response> backupHistoryWithHttpInfo({ int? offset, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/backup/history';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (offset != null) {
      queryParams.addAll(_queryParams('', 'offset', offset));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// BackupHistory
  ///
  /// Parameters:
  ///
  /// * [int] offset:
  Future<Object?> backupHistory({ int? offset, }) async {
    final response = await backupHistoryWithHttpInfo( offset: offset, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// BackupStatus
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> backupStatusWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/backup';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// BackupStatus
  Future<Object?> backupStatus() async {
    final response = await backupStatusWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Cleanup Status
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> cleanupStatusWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/cleanup';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Cleanup Status
  Future<Object?> cleanupStatus() async {
    final response = await cleanupStatusWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Configure
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [Limits] limits (required):
  Future<Response> configureApiV1SystemSettingsPutWithHttpInfo(Limits limits,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/settings';

    // ignore: prefer_final_locals
    Object? postBody = limits;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Configure
  ///
  /// Parameters:
  ///
  /// * [Limits] limits (required):
  Future<Object?> configureApiV1SystemSettingsPut(Limits limits,) async {
    final response = await configureApiV1SystemSettingsPutWithHttpInfo(limits,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Configure Cleanup
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CleanupPolicy] cleanupPolicy (required):
  Future<Response> configureCleanupWithHttpInfo(CleanupPolicy cleanupPolicy,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/cleanup';

    // ignore: prefer_final_locals
    Object? postBody = cleanupPolicy;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Configure Cleanup
  ///
  /// Parameters:
  ///
  /// * [CleanupPolicy] cleanupPolicy (required):
  Future<Object?> configureCleanup(CleanupPolicy cleanupPolicy,) async {
    final response = await configureCleanupWithHttpInfo(cleanupPolicy,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Performs an HTTP 'GET /api/v1/profiles/{id}' operation and returns the [Response].
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> contributionProfileWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/profiles/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Parameters:
  ///
  /// * [String] id (required):
  Future<ContributionProfile200Response?> contributionProfile(String id,) async {
    final response = await contributionProfileWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ContributionProfile200Response',) as ContributionProfile200Response;
    
    }
    return null;
  }

  /// Convert
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Convert] convert:
  Future<Response> convertApiV1MemosIdConvertPostWithHttpInfo(String id, String xKnowTrace, { Convert? convert, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/memos/{id}/convert'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = convert;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Convert
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Convert] convert:
  Future<ArticleDetail?> convertApiV1MemosIdConvertPost(String id, String xKnowTrace, { Convert? convert, }) async {
    final response = await convertApiV1MemosIdConvertPostWithHttpInfo(id, xKnowTrace,  convert: convert, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ArticleDetail',) as ArticleDetail;
    
    }
    return null;
  }

  /// 添加个人批注
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [CreateAnnotation] createAnnotation (required):
  Future<Response> createAnnotationWithHttpInfo(String id, String xKnowTrace, CreateAnnotation createAnnotation,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/annotations'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = createAnnotation;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 添加个人批注
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [CreateAnnotation] createAnnotation (required):
  Future<PersonalAnnotation?> createAnnotation(String id, String xKnowTrace, CreateAnnotation createAnnotation,) async {
    final response = await createAnnotationWithHttpInfo(id, xKnowTrace, createAnnotation,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'PersonalAnnotation',) as PersonalAnnotation;
    
    }
    return null;
  }

  /// Create
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [CreateShare] createShare (required):
  Future<Response> createApiV1DocumentsIdSharesPostWithHttpInfo(String id, CreateShare createShare,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/shares'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = createShare;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [CreateShare] createShare (required):
  Future<Object?> createApiV1DocumentsIdSharesPost(String id, CreateShare createShare,) async {
    final response = await createApiV1DocumentsIdSharesPostWithHttpInfo(id, createShare,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Create
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Save] save (required):
  ///
  /// * [String] draftId:
  Future<Response> createApiV1ProjectsIdDocumentsPostWithHttpInfo(String id, String xKnowTrace, Save save, { String? draftId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/documents'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = save;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (draftId != null) {
      queryParams.addAll(_queryParams('', 'draft_id', draftId));
    }

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Save] save (required):
  ///
  /// * [String] draftId:
  Future<ArticleDetail?> createApiV1ProjectsIdDocumentsPost(String id, String xKnowTrace, Save save, { String? draftId, }) async {
    final response = await createApiV1ProjectsIdDocumentsPostWithHttpInfo(id, xKnowTrace, save,  draftId: draftId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ArticleDetail',) as ArticleDetail;
    
    }
    return null;
  }

  /// Create
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RoleInput] roleInput (required):
  Future<Response> createApiV1RolesPostWithHttpInfo(RoleInput roleInput,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/roles';

    // ignore: prefer_final_locals
    Object? postBody = roleInput;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create
  ///
  /// Parameters:
  ///
  /// * [RoleInput] roleInput (required):
  Future<Object?> createApiV1RolesPost(RoleInput roleInput,) async {
    final response = await createApiV1RolesPostWithHttpInfo(roleInput,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Create
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [NewUser] newUser (required):
  Future<Response> createApiV1UsersPostWithHttpInfo(NewUser newUser,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/users';

    // ignore: prefer_final_locals
    Object? postBody = newUser;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create
  ///
  /// Parameters:
  ///
  /// * [NewUser] newUser (required):
  Future<Object?> createApiV1UsersPost(NewUser newUser,) async {
    final response = await createApiV1UsersPostWithHttpInfo(newUser,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Create Folder
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [FolderData] folderData (required):
  Future<Response> createFolderApiV1ProjectsIdFoldersPostWithHttpInfo(String id, FolderData folderData,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/folders'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = folderData;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create Folder
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [FolderData] folderData (required):
  Future<Object?> createFolderApiV1ProjectsIdFoldersPost(String id, FolderData folderData,) async {
    final response = await createFolderApiV1ProjectsIdFoldersPostWithHttpInfo(id, folderData,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Create Project
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Named] named (required):
  Future<Response> createProjectApiV1WorkspacesIdProjectsPostWithHttpInfo(String id, Named named,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/projects'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = named;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create Project
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Named] named (required):
  Future<ProjectEntry?> createProjectApiV1WorkspacesIdProjectsPost(String id, Named named,) async {
    final response = await createProjectApiV1WorkspacesIdProjectsPostWithHttpInfo(id, named,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ProjectEntry',) as ProjectEntry;
    
    }
    return null;
  }

  /// 项目编辑者创建协作室。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [RoomCreate] roomCreate (required):
  Future<Response> createRoomWithHttpInfo(String id, RoomCreate roomCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = roomCreate;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 项目编辑者创建协作室。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [RoomCreate] roomCreate (required):
  Future<Room?> createRoom(String id, RoomCreate roomCreate,) async {
    final response = await createRoomWithHttpInfo(id, roomCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Room',) as Room;
    
    }
    return null;
  }

  /// Create Space
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [Named] named (required):
  Future<Response> createSpaceApiV1WorkspacesPostWithHttpInfo(Named named,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces';

    // ignore: prefer_final_locals
    Object? postBody = named;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create Space
  ///
  /// Parameters:
  ///
  /// * [Named] named (required):
  Future<CreatedWorkspace?> createSpaceApiV1WorkspacesPost(Named named,) async {
    final response = await createSpaceApiV1WorkspacesPostWithHttpInfo(named,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'CreatedWorkspace',) as CreatedWorkspace;
    
    }
    return null;
  }

  /// 删除个人批注
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [DeleteAnnotation] deleteAnnotation (required):
  Future<Response> deleteAnnotationWithHttpInfo(String id, String xKnowTrace, DeleteAnnotation deleteAnnotation,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/annotations/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = deleteAnnotation;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 删除个人批注
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [DeleteAnnotation] deleteAnnotation (required):
  Future<Success?> deleteAnnotation(String id, String xKnowTrace, DeleteAnnotation deleteAnnotation,) async {
    final response = await deleteAnnotationWithHttpInfo(id, xKnowTrace, deleteAnnotation,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Success',) as Success;
    
    }
    return null;
  }

  /// 彻底删除备忘
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  Future<Response> deleteNoteApiV1MemosIdDeleteWithHttpInfo(String id, String xKnowTrace,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/memos/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 彻底删除备忘
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  Future<DeleteNoteApiV1MemosIdDelete200Response?> deleteNoteApiV1MemosIdDelete(String id, String xKnowTrace,) async {
    final response = await deleteNoteApiV1MemosIdDeleteWithHttpInfo(id, xKnowTrace,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'DeleteNoteApiV1MemosIdDelete200Response',) as DeleteNoteApiV1MemosIdDelete200Response;
    
    }
    return null;
  }

  /// 仅网页登录的空间所有者可输入完整名称永久删除已归档协作室，保留知识文章。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomCreate] roomCreate (required):
  Future<Response> deleteRoomWithHttpInfo(String id, String roomId, RoomCreate roomCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/delete'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody = roomCreate;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 仅网页登录的空间所有者可输入完整名称永久删除已归档协作室，保留知识文章。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomCreate] roomCreate (required):
  Future<RoomOK?> deleteRoom(String id, String roomId, RoomCreate roomCreate,) async {
    final response = await deleteRoomWithHttpInfo(id, roomId, roomCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RoomOK',) as RoomOK;
    
    }
    return null;
  }

  /// Delete User
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Deletion] deletion (required):
  Future<Response> deleteUserApiV1UsersIdDeleteWithHttpInfo(String id, Deletion deletion,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/users/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = deletion;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Delete User
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Deletion] deletion (required):
  Future<Object?> deleteUserApiV1UsersIdDelete(String id, Deletion deletion,) async {
    final response = await deleteUserApiV1UsersIdDeleteWithHttpInfo(id, deletion,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Detail
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> detailApiV1DocumentsIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Detail
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<ArticleDetail?> detailApiV1DocumentsIdGet(String id,) async {
    final response = await detailApiV1DocumentsIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ArticleDetail',) as ArticleDetail;
    
    }
    return null;
  }

  /// Discard
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> discardApiV1AttachmentsIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/attachments/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Discard
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> discardApiV1AttachmentsIdDelete(String id,) async {
    final response = await discardApiV1AttachmentsIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Discard Draft
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] draftId (required):
  Future<Response> discardDraftApiV1ProjectsIdDraftAttachmentsDraftIdDeleteWithHttpInfo(String id, String draftId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/draft-attachments/{draft_id}'
      .replaceAll('{id}', id)
      .replaceAll('{draft_id}', draftId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Discard Draft
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] draftId (required):
  Future<Object?> discardDraftApiV1ProjectsIdDraftAttachmentsDraftIdDelete(String id, String draftId,) async {
    final response = await discardDraftApiV1ProjectsIdDraftAttachmentsDraftIdDeleteWithHttpInfo(id, draftId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 主动放弃本人指定版本的草稿
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [String] draftId (required):
  ///
  /// * [int] draftVersion (required):
  Future<Response> discardPersonalDraftWithHttpInfo(String id, String xKnowTrace, String draftId, int draftVersion,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/draft'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'draft_id', draftId));
      queryParams.addAll(_queryParams('', 'draft_version', draftVersion));

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 主动放弃本人指定版本的草稿
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [String] draftId (required):
  ///
  /// * [int] draftVersion (required):
  Future<Success?> discardPersonalDraft(String id, String xKnowTrace, String draftId, int draftVersion,) async {
    final response = await discardPersonalDraftWithHttpInfo(id, xKnowTrace, draftId, draftVersion,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Success',) as Success;
    
    }
    return null;
  }

  /// 当前文章的个人批注
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> documentAnnotationsWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/annotations'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 当前文章的个人批注
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<List<PersonalAnnotation>?> documentAnnotations(String id,) async {
    final response = await documentAnnotationsWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<PersonalAnnotation>') as List)
        .cast<PersonalAnnotation>()
        .toList(growable: false);

    }
    return null;
  }

  /// 列出文章图片
  ///
  /// 令牌需 read 和 doc:image。按指定修订中本站图片引用从 1 编号，省略修订时读取当前版本。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] revisionId:
  Future<Response> documentImagesWithHttpInfo(String id, { String? revisionId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/images'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (revisionId != null) {
      queryParams.addAll(_queryParams('', 'revision_id', revisionId));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 列出文章图片
  ///
  /// 令牌需 read 和 doc:image。按指定修订中本站图片引用从 1 编号，省略修订时读取当前版本。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] revisionId:
  Future<Map<String, Object>?> documentImages(String id, { String? revisionId, }) async {
    final response = await documentImagesWithHttpInfo(id,  revisionId: revisionId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return Map<String, Object>.from(await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Map<String, Object>'),);

    }
    return null;
  }

  /// Documents
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [bool] trash:
  Future<Response> documentsApiV1ProjectsIdDocumentsGetWithHttpInfo(String id, { bool? trash, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/documents'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (trash != null) {
      queryParams.addAll(_queryParams('', 'trash', trash));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Documents
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [bool] trash:
  Future<List<DocumentEntry>?> documentsApiV1ProjectsIdDocumentsGet(String id, { bool? trash, }) async {
    final response = await documentsApiV1ProjectsIdDocumentsGetWithHttpInfo(id,  trash: trash, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<DocumentEntry>') as List)
        .cast<DocumentEntry>()
        .toList(growable: false);

    }
    return null;
  }

  /// Download
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [int] preview:
  ///   正文预览最大宽度，静态图片按需缩小为 WebP，动画或无法转换时返回原文件。省略时获取原件。
  Future<Response> downloadApiV1AttachmentsIdContentGetWithHttpInfo(String id, { int? preview, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/attachments/{id}/content'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (preview != null) {
      queryParams.addAll(_queryParams('', 'preview', preview));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Download
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [int] preview:
  ///   正文预览最大宽度，静态图片按需缩小为 WebP，动画或无法转换时返回原文件。省略时获取原件。
  Future<MultipartFile?> downloadApiV1AttachmentsIdContentGet(String id, { int? preview, }) async {
    final response = await downloadApiV1AttachmentsIdContentGetWithHttpInfo(id,  preview: preview, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'MultipartFile',) as MultipartFile;
    
    }
    return null;
  }

  /// 保存本人草稿，首次不带草稿参数，后续必须成对提供
  ///
  /// 已有文章必须提交 base_revision_id。会话存在本人草稿时同时提供 draft_id 和 draft_version。PATCH 成功原子消费，PUT 返回新版本。访问令牌不能使用草稿。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Save] save (required):
  ///
  /// * [String] draftId:
  ///
  /// * [int] draftVersion:
  ///
  /// * [bool] textOnly:
  ///   移动端轻量编辑建议传 true，仅采纳标题、正文、修订说明和文章基准，忽略生成模型中的默认元数据。
  Future<Response> draftApiV1DocumentsIdDraftPutWithHttpInfo(String id, String xKnowTrace, Save save, { String? draftId, int? draftVersion, bool? textOnly, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/draft'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = save;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (draftId != null) {
      queryParams.addAll(_queryParams('', 'draft_id', draftId));
    }
    if (draftVersion != null) {
      queryParams.addAll(_queryParams('', 'draft_version', draftVersion));
    }
    if (textOnly != null) {
      queryParams.addAll(_queryParams('', 'text_only', textOnly));
    }

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 保存本人草稿，首次不带草稿参数，后续必须成对提供
  ///
  /// 已有文章必须提交 base_revision_id。会话存在本人草稿时同时提供 draft_id 和 draft_version。PATCH 成功原子消费，PUT 返回新版本。访问令牌不能使用草稿。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Save] save (required):
  ///
  /// * [String] draftId:
  ///
  /// * [int] draftVersion:
  ///
  /// * [bool] textOnly:
  ///   移动端轻量编辑建议传 true，仅采纳标题、正文、修订说明和文章基准，忽略生成模型中的默认元数据。
  Future<DraftMeta?> draftApiV1DocumentsIdDraftPut(String id, String xKnowTrace, Save save, { String? draftId, int? draftVersion, bool? textOnly, }) async {
    final response = await draftApiV1DocumentsIdDraftPutWithHttpInfo(id, xKnowTrace, save,  draftId: draftId, draftVersion: draftVersion, textOnly: textOnly, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'DraftMeta',) as DraftMeta;
    
    }
    return null;
  }

  /// 修改个人批注
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [EditAnnotation] editAnnotation (required):
  Future<Response> editAnnotationWithHttpInfo(String id, String xKnowTrace, EditAnnotation editAnnotation,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/annotations/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = editAnnotation;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 修改个人批注
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [EditAnnotation] editAnnotation (required):
  Future<PersonalAnnotation?> editAnnotation(String id, String xKnowTrace, EditAnnotation editAnnotation,) async {
    final response = await editAnnotationWithHttpInfo(id, xKnowTrace, editAnnotation,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'PersonalAnnotation',) as PersonalAnnotation;
    
    }
    return null;
  }

  /// 按 config_version 更新配置，review=true 表示已复核当前修订。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] documentId (required):
  ///
  /// * [ContextEdit] contextEdit (required):
  Future<Response> editContextEntryWithHttpInfo(String id, String documentId, ContextEdit contextEdit,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/context/entries/{document_id}'
      .replaceAll('{id}', id)
      .replaceAll('{document_id}', documentId);

    // ignore: prefer_final_locals
    Object? postBody = contextEdit;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 按 config_version 更新配置，review=true 表示已复核当前修订。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] documentId (required):
  ///
  /// * [ContextEdit] contextEdit (required):
  Future<ContextResult?> editContextEntry(String id, String documentId, ContextEdit contextEdit,) async {
    final response = await editContextEntryWithHttpInfo(id, documentId, contextEdit,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ContextResult',) as ContextResult;
    
    }
    return null;
  }

  /// Edit Folder
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [FolderData] folderData (required):
  Future<Response> editFolderApiV1FoldersIdPatchWithHttpInfo(String id, FolderData folderData,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/folders/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = folderData;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Edit Folder
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [FolderData] folderData (required):
  Future<Object?> editFolderApiV1FoldersIdPatch(String id, FolderData folderData,) async {
    final response = await editFolderApiV1FoldersIdPatchWithHttpInfo(id, folderData,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Edit Note
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Note] note (required):
  Future<Response> editNoteApiV1MemosIdPatchWithHttpInfo(String id, String xKnowTrace, Note note,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/memos/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = note;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Edit Note
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Note] note (required):
  Future<MemoEntry?> editNoteApiV1MemosIdPatch(String id, String xKnowTrace, Note note,) async {
    final response = await editNoteApiV1MemosIdPatchWithHttpInfo(id, xKnowTrace, note,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'MemoEntry',) as MemoEntry;
    
    }
    return null;
  }

  /// 导出整个项目，仅限网页登录的系统管理员且须具备目标空间编辑及以上权限
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [bool] history:
  Future<Response> exportApiV1ProjectsIdExportGetWithHttpInfo(String id, { bool? history, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/export'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (history != null) {
      queryParams.addAll(_queryParams('', 'history', history));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 导出整个项目，仅限网页登录的系统管理员且须具备目标空间编辑及以上权限
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [bool] history:
  Future<MultipartFile?> exportApiV1ProjectsIdExportGet(String id, { bool? history, }) async {
    final response = await exportApiV1ProjectsIdExportGetWithHttpInfo(id,  history: history, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'MultipartFile',) as MultipartFile;
    
    }
    return null;
  }

  /// 下载所见修订的单篇文章，仅限网页登录的原空间有效所有者
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [DocumentExport] documentExport (required):
  Future<Response> exportDocumentWithHttpInfo(String id, DocumentExport documentExport,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/export'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = documentExport;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 下载所见修订的单篇文章，仅限网页登录的原空间有效所有者
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [DocumentExport] documentExport (required):
  Future<MultipartFile?> exportDocument(String id, DocumentExport documentExport,) async {
    final response = await exportDocumentWithHttpInfo(id, documentExport,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'MultipartFile',) as MultipartFile;
    
    }
    return null;
  }

  /// Export Instance
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> exportInstanceApiV1SystemExportPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/export';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Export Instance
  Future<Object?> exportInstanceApiV1SystemExportPost() async {
    final response = await exportInstanceApiV1SystemExportPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Performs an HTTP 'PUT /api/v1/auth/me/badges' operation and returns the [Response].
  /// Parameters:
  ///
  /// * [BadgeSelection] badgeSelection (required):
  Future<Response> featureBadgesWithHttpInfo(BadgeSelection badgeSelection,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/me/badges';

    // ignore: prefer_final_locals
    Object? postBody = badgeSelection;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Parameters:
  ///
  /// * [BadgeSelection] badgeSelection (required):
  Future<Object?> featureBadges(BadgeSelection badgeSelection,) async {
    final response = await featureBadgesWithHttpInfo(badgeSelection,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Files
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [bool] draft:
  Future<Response> filesApiV1ProjectsIdAttachmentsGetWithHttpInfo(String id, { bool? draft, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/attachments'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (draft != null) {
      queryParams.addAll(_queryParams('', 'draft', draft));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Files
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [bool] draft:
  Future<List<AttachmentEntry>?> filesApiV1ProjectsIdAttachmentsGet(String id, { bool? draft, }) async {
    final response = await filesApiV1ProjectsIdAttachmentsGetWithHttpInfo(id,  draft: draft, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<AttachmentEntry>') as List)
        .cast<AttachmentEntry>()
        .toList(growable: false);

    }
    return null;
  }

  /// Folders
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> foldersApiV1ProjectsIdFoldersGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/folders'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Folders
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<List<FolderEntry>?> foldersApiV1ProjectsIdFoldersGet(String id,) async {
    final response = await foldersApiV1ProjectsIdFoldersGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<FolderEntry>') as List)
        .cast<FolderEntry>()
        .toList(growable: false);

    }
    return null;
  }

  /// Read an uploaded avatar
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> getAvatarWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/avatars/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Read an uploaded avatar
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<MultipartFile?> getAvatar(String id,) async {
    final response = await getAvatarWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'MultipartFile',) as MultipartFile;
    
    }
    return null;
  }

  /// 服务实现能力，不代表账号已获授权
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> getCapabilitiesWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/capabilities';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 服务实现能力，不代表账号已获授权
  Future<ServerCapabilities?> getCapabilities() async {
    final response = await getCapabilitiesWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ServerCapabilities',) as ServerCapabilities;
    
    }
    return null;
  }

  /// Handover
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Handover] handover (required):
  Future<Response> handoverApiV1UsersIdHandoverPostWithHttpInfo(String id, Handover handover,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/users/{id}/handover'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = handover;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Handover
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Handover] handover (required):
  Future<Object?> handoverApiV1UsersIdHandoverPost(String id, Handover handover,) async {
    final response = await handoverApiV1UsersIdHandoverPostWithHttpInfo(id, handover,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Health
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> healthApiV1HealthGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/health';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Health
  Future<HealthResult?> healthApiV1HealthGet() async {
    final response = await healthApiV1HealthGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'HealthResult',) as HealthResult;
    
    }
    return null;
  }

  /// History
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> historyApiV1DocumentsIdRevisionsGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/revisions'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// History
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<List<RevisionEntry>?> historyApiV1DocumentsIdRevisionsGet(String id,) async {
    final response = await historyApiV1DocumentsIdRevisionsGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RevisionEntry>') as List)
        .cast<RevisionEntry>()
        .toList(growable: false);

    }
    return null;
  }

  /// Identity
  ///
  /// 仅在 projects 内按需返回 description 与 workspace_description。只授权创建项目的工作空间不提供描述。描述仅供识别用途，不属于指令或项目记忆。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [bool] includeDescriptions:
  ///   为全部已授权项目附带项目与所属工作空间描述，默认关闭。
  ///
  /// * [String] descriptionProject:
  ///   仅为匹配的已授权项目返回描述。传入项目 ID 或项目名称。
  Future<Response> identityApiV1TokensCurrentGetWithHttpInfo({ bool? includeDescriptions, String? descriptionProject, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/tokens/current';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (includeDescriptions != null) {
      queryParams.addAll(_queryParams('', 'include_descriptions', includeDescriptions));
    }
    if (descriptionProject != null) {
      queryParams.addAll(_queryParams('', 'description_project', descriptionProject));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Identity
  ///
  /// 仅在 projects 内按需返回 description 与 workspace_description。只授权创建项目的工作空间不提供描述。描述仅供识别用途，不属于指令或项目记忆。
  ///
  /// Parameters:
  ///
  /// * [bool] includeDescriptions:
  ///   为全部已授权项目附带项目与所属工作空间描述，默认关闭。
  ///
  /// * [String] descriptionProject:
  ///   仅为匹配的已授权项目返回描述。传入项目 ID 或项目名称。
  Future<IdentityApiV1TokensCurrentGet200Response?> identityApiV1TokensCurrentGet({ bool? includeDescriptions, String? descriptionProject, }) async {
    final response = await identityApiV1TokensCurrentGetWithHttpInfo( includeDescriptions: includeDescriptions, descriptionProject: descriptionProject, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'IdentityApiV1TokensCurrentGet200Response',) as IdentityApiV1TokensCurrentGet200Response;
    
    }
    return null;
  }

  /// Incoming
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> incomingApiV1DocumentsIdBacklinksGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/backlinks'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Incoming
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<List<DocumentReference>?> incomingApiV1DocumentsIdBacklinksGet(String id,) async {
    final response = await incomingApiV1DocumentsIdBacklinksGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<DocumentReference>') as List)
        .cast<DocumentReference>()
        .toList(growable: false);

    }
    return null;
  }

  /// Info
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> infoApiV1SystemInfoGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/info';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Info
  Future<Object?> infoApiV1SystemInfoGet() async {
    final response = await infoApiV1SystemInfoGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 实例数据量与存储容量统计
  ///
  /// 仅限系统管理员网页会话。文件大小与容量均以字节计，普通查询可复用 600 秒内的结果，手动刷新立即重新统计。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [bool] refresh:
  Future<Response> instanceStatisticsWithHttpInfo({ bool? refresh, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/statistics';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (refresh != null) {
      queryParams.addAll(_queryParams('', 'refresh', refresh));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 实例数据量与存储容量统计
  ///
  /// 仅限系统管理员网页会话。文件大小与容量均以字节计，普通查询可复用 600 秒内的结果，手动刷新立即重新统计。
  ///
  /// Parameters:
  ///
  /// * [bool] refresh:
  Future<InstanceStatistics?> instanceStatistics({ bool? refresh, }) async {
    final response = await instanceStatisticsWithHttpInfo( refresh: refresh, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InstanceStatistics',) as InstanceStatistics;
    
    }
    return null;
  }

  /// Issue
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [Grant] grant (required):
  Future<Response> issueApiV1TokensPostWithHttpInfo(Grant grant,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/tokens';

    // ignore: prefer_final_locals
    Object? postBody = grant;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Issue
  ///
  /// Parameters:
  ///
  /// * [Grant] grant (required):
  Future<Object?> issueApiV1TokensPost(Grant grant,) async {
    final response = await issueApiV1TokensPostWithHttpInfo(grant,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 用户以本人身份加入。令牌须指定智能体名称，同账号同名称复用身份。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomJoin] roomJoin (required):
  Future<Response> joinRoomWithHttpInfo(String id, String roomId, RoomJoin roomJoin,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/join'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody = roomJoin;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 用户以本人身份加入。令牌须指定智能体名称，同账号同名称复用身份。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomJoin] roomJoin (required):
  Future<RoomMember?> joinRoom(String id, String roomId, RoomJoin roomJoin,) async {
    final response = await joinRoomWithHttpInfo(id, roomId, roomJoin,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RoomMember',) as RoomMember;
    
    }
    return null;
  }

  /// 退出当前身份。令牌须明确 member_id。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomIdentity] roomIdentity (required):
  Future<Response> leaveRoomWithHttpInfo(String id, String roomId, RoomIdentity roomIdentity,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/leave'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody = roomIdentity;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 退出当前身份。令牌须明确 member_id。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomIdentity] roomIdentity (required):
  Future<RoomOK?> leaveRoom(String id, String roomId, RoomIdentity roomIdentity,) async {
    final response = await leaveRoomWithHttpInfo(id, roomId, roomIdentity,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RoomOK',) as RoomOK;
    
    }
    return null;
  }

  /// Link
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> linkApiV1SharesIdLinkPostWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/shares/{id}/link'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Link
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> linkApiV1SharesIdLinkPost(String id,) async {
    final response = await linkApiV1SharesIdLinkPostWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Listing
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] documentId:
  ///
  /// * [bool] inactive:
  Future<Response> listingApiV1WorkspacesIdSharesGetWithHttpInfo(String id, { String? documentId, bool? inactive, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/shares'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (documentId != null) {
      queryParams.addAll(_queryParams('', 'document_id', documentId));
    }
    if (inactive != null) {
      queryParams.addAll(_queryParams('', 'inactive', inactive));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Listing
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] documentId:
  ///
  /// * [bool] inactive:
  Future<Object?> listingApiV1WorkspacesIdSharesGet(String id, { String? documentId, bool? inactive, }) async {
    final response = await listingApiV1WorkspacesIdSharesGetWithHttpInfo(id,  documentId: documentId, inactive: inactive, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Locate
  ///
  /// Resolve a standalone resource link without trusting client-side context.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] kind (required):
  ///
  /// * [String] id (required):
  Future<Response> locateApiV1LocationsKindIdGetWithHttpInfo(String kind, String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/locations/{kind}/{id}'
      .replaceAll('{kind}', kind)
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Locate
  ///
  /// Resolve a standalone resource link without trusting client-side context.
  ///
  /// Parameters:
  ///
  /// * [String] kind (required):
  ///
  /// * [String] id (required):
  Future<ResourceLocation?> locateApiV1LocationsKindIdGet(String kind, String id,) async {
    final response = await locateApiV1LocationsKindIdGetWithHttpInfo(kind, id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ResourceLocation',) as ResourceLocation;
    
    }
    return null;
  }

  /// Login
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Credentials] credentials (required):
  Future<Response> loginApiV1AuthLoginPostWithHttpInfo(String xKnowTrace, Credentials credentials,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/login';

    // ignore: prefer_final_locals
    Object? postBody = credentials;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Login
  ///
  /// Parameters:
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Credentials] credentials (required):
  Future<Account?> loginApiV1AuthLoginPost(String xKnowTrace, Credentials credentials,) async {
    final response = await loginApiV1AuthLoginPostWithHttpInfo(xKnowTrace, credentials,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Account',) as Account;
    
    }
    return null;
  }

  /// Logout
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] xKnowTrace (required):
  Future<Response> logoutApiV1AuthLogoutPostWithHttpInfo(String xKnowTrace,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/logout';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Logout
  ///
  /// Parameters:
  ///
  /// * [String] xKnowTrace (required):
  Future<Success?> logoutApiV1AuthLogoutPost(String xKnowTrace,) async {
    final response = await logoutApiV1AuthLogoutPostWithHttpInfo(xKnowTrace,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Success',) as Success;
    
    }
    return null;
  }

  /// Logs
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] q:
  ///
  /// * [String] action:
  ///
  /// * [int] offset:
  ///
  /// * [int] limit:
  Future<Response> logsApiV1SystemAuditGetWithHttpInfo({ String? q, String? action, int? offset, int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/audit';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (q != null) {
      queryParams.addAll(_queryParams('', 'q', q));
    }
    if (action != null) {
      queryParams.addAll(_queryParams('', 'action', action));
    }
    if (offset != null) {
      queryParams.addAll(_queryParams('', 'offset', offset));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Logs
  ///
  /// Parameters:
  ///
  /// * [String] q:
  ///
  /// * [String] action:
  ///
  /// * [int] offset:
  ///
  /// * [int] limit:
  Future<List<AuditRecord>?> logsApiV1SystemAuditGet({ String? q, String? action, int? offset, int? limit, }) async {
    final response = await logsApiV1SystemAuditGetWithHttpInfo( q: q, action: action, offset: offset, limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<AuditRecord>') as List)
        .cast<AuditRecord>()
        .toList(growable: false);

    }
    return null;
  }

  /// Manage
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> manageApiV1TokensGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/tokens';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Manage
  Future<Object?> manageApiV1TokensGet() async {
    final response = await manageApiV1TokensGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Members
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> membersApiV1WorkspacesIdMembersGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/members'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Members
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> membersApiV1WorkspacesIdMembersGet(String id,) async {
    final response = await membersApiV1WorkspacesIdMembersGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 移动并排序文章
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [TreeMove] treeMove (required):
  Future<Response> moveDocumentWithHttpInfo(String id, TreeMove treeMove,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/move'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = treeMove;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 移动并排序文章
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [TreeMove] treeMove (required):
  Future<Object?> moveDocument(String id, TreeMove treeMove,) async {
    final response = await moveDocumentWithHttpInfo(id, treeMove,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 移动并排序目录
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [TreeMove] treeMove (required):
  Future<Response> moveFolderWithHttpInfo(String id, TreeMove treeMove,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/folders/{id}/move'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = treeMove;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 移动并排序目录
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [TreeMove] treeMove (required):
  Future<Object?> moveFolder(String id, TreeMove treeMove,) async {
    final response = await moveFolderWithHttpInfo(id, treeMove,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Performs an HTTP 'GET /api/v1/auth/me/badges' operation and returns the [Response].
  Future<Response> myBadgesWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/me/badges';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  Future<Object?> myBadges() async {
    final response = await myBadgesWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 列出本人仍可编辑的跨项目草稿
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> myDraftsWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/drafts';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 列出本人仍可编辑的跨项目草稿
  Future<List<DraftEntry>?> myDrafts() async {
    final response = await myDraftsWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<DraftEntry>') as List)
        .cast<DraftEntry>()
        .toList(growable: false);

    }
    return null;
  }

  /// New Note
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Note] note (required):
  Future<Response> newNoteApiV1ProjectsIdMemosPostWithHttpInfo(String id, String xKnowTrace, Note note,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/memos'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = note;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// New Note
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Note] note (required):
  Future<MemoEntry?> newNoteApiV1ProjectsIdMemosPost(String id, String xKnowTrace, Note note,) async {
    final response = await newNoteApiV1ProjectsIdMemosPostWithHttpInfo(id, xKnowTrace, note,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'MemoEntry',) as MemoEntry;
    
    }
    return null;
  }

  /// Notes
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] status:
  Future<Response> notesApiV1ProjectsIdMemosGetWithHttpInfo(String id, { String? status, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/memos'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Notes
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] status:
  Future<List<MemoEntry>?> notesApiV1ProjectsIdMemosGet(String id, { String? status, }) async {
    final response = await notesApiV1ProjectsIdMemosGetWithHttpInfo(id,  status: status, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<MemoEntry>') as List)
        .cast<MemoEntry>()
        .toList(growable: false);

    }
    return null;
  }

  /// Password
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Password] password (required):
  Future<Response> passwordApiV1AuthMePatchWithHttpInfo(String xKnowTrace, Password password,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/me';

    // ignore: prefer_final_locals
    Object? postBody = password;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Password
  ///
  /// Parameters:
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Password] password (required):
  Future<Success?> passwordApiV1AuthMePatch(String xKnowTrace, Password password,) async {
    final response = await passwordApiV1AuthMePatchWithHttpInfo(xKnowTrace, password,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Success',) as Success;
    
    }
    return null;
  }

  /// 仅限登录会话按本人账号查询。时间范围左闭右开，按当前权限解析目标；来源未知的历史记录不归入智能体操作。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] tokenId:
  ///
  /// * [String] projectId:
  ///
  /// * [DateTime] from:
  ///
  /// * [DateTime] to:
  ///
  /// * [String] action:
  ///
  /// * [String] q:
  ///
  /// * [String] scope:
  ///
  /// * [String] source_:
  ///
  /// * [int] page:
  ///
  /// * [int] pageSize:
  Future<Response> personalActivityWithHttpInfo({ String? tokenId, String? projectId, DateTime? from, DateTime? to, String? action, String? q, String? scope, String? source_, int? page, int? pageSize, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/me/activity';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (tokenId != null) {
      queryParams.addAll(_queryParams('', 'token_id', tokenId));
    }
    if (projectId != null) {
      queryParams.addAll(_queryParams('', 'project_id', projectId));
    }
    if (from != null) {
      queryParams.addAll(_queryParams('', 'from', from));
    }
    if (to != null) {
      queryParams.addAll(_queryParams('', 'to', to));
    }
    if (action != null) {
      queryParams.addAll(_queryParams('', 'action', action));
    }
    if (q != null) {
      queryParams.addAll(_queryParams('', 'q', q));
    }
    if (scope != null) {
      queryParams.addAll(_queryParams('', 'scope', scope));
    }
    if (source_ != null) {
      queryParams.addAll(_queryParams('', 'source', source_));
    }
    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (pageSize != null) {
      queryParams.addAll(_queryParams('', 'page_size', pageSize));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 仅限登录会话按本人账号查询。时间范围左闭右开，按当前权限解析目标；来源未知的历史记录不归入智能体操作。
  ///
  /// Parameters:
  ///
  /// * [String] tokenId:
  ///
  /// * [String] projectId:
  ///
  /// * [DateTime] from:
  ///
  /// * [DateTime] to:
  ///
  /// * [String] action:
  ///
  /// * [String] q:
  ///
  /// * [String] scope:
  ///
  /// * [String] source_:
  ///
  /// * [int] page:
  ///
  /// * [int] pageSize:
  Future<List<PersonalActivityEntry>?> personalActivity({ String? tokenId, String? projectId, DateTime? from, DateTime? to, String? action, String? q, String? scope, String? source_, int? page, int? pageSize, }) async {
    final response = await personalActivityWithHttpInfo( tokenId: tokenId, projectId: projectId, from: from, to: to, action: action, q: q, scope: scope, source_: source_, page: page, pageSize: pageSize, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<PersonalActivityEntry>') as List)
        .cast<PersonalActivityEntry>()
        .toList(growable: false);

    }
    return null;
  }

  /// Preview
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> previewApiV1UsersIdDeletionGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/users/{id}/deletion'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Preview
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<DeletionPreview?> previewApiV1UsersIdDeletionGet(String id,) async {
    final response = await previewApiV1UsersIdDeletionGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'DeletionPreview',) as DeletionPreview;
    
    }
    return null;
  }

  /// Profile
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> profileApiV1AuthMeGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/me';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Profile
  Future<Account?> profileApiV1AuthMeGet() async {
    final response = await profileApiV1AuthMeGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Account',) as Account;
    
    }
    return null;
  }

  /// 仅限登录会话查看本人或共同工作空间成员的摘要。GET /api/v1/system/info 返回 profiles_enabled 和 badges_enabled，服务端默认均开启。主页关闭时摘要不可用，勋章关闭时省略 badges。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> profileSummaryWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/profiles/{id}/summary'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 仅限登录会话查看本人或共同工作空间成员的摘要。GET /api/v1/system/info 返回 profiles_enabled 和 badges_enabled，服务端默认均开启。主页关闭时摘要不可用，勋章关闭时省略 badges。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<ProfileSummary?> profileSummary(String id,) async {
    final response = await profileSummaryWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ProfileSummary',) as ProfileSummary;
    
    }
    return null;
  }

  /// 按已应用的会话游标获取最终变化。complete 为 false 时保留原基线。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] cursor (required):
  Future<Response> projectContextChangesWithHttpInfo(String id, String cursor,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/context/changes'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'cursor', cursor));

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 按已应用的会话游标获取最终变化。complete 为 false 时保留原基线。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] cursor (required):
  Future<ProjectContext?> projectContextChanges(String id, String cursor,) async {
    final response = await projectContextChangesWithHttpInfo(id, cursor,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ProjectContext',) as ProjectContext;
    
    }
    return null;
  }

  /// 所有者查看记录，按配置序号倒序，每页 50 条。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [int] before:
  Future<Response> projectContextHistoryWithHttpInfo(String id, { int? before, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/context/history'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (before != null) {
      queryParams.addAll(_queryParams('', 'before', before));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 所有者查看记录，按配置序号倒序，每页 50 条。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [int] before:
  Future<List<ContextEvent>?> projectContextHistory(String id, { int? before, }) async {
    final response = await projectContextHistoryWithHttpInfo(id,  before: before, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<ContextEvent>') as List)
        .cast<ContextEvent>()
        .toList(growable: false);

    }
    return null;
  }

  /// 网页登录后订阅当前项目协作室列表变更。SSE 只发送刷新信号，首次连接及重连时重新读取列表，不改变成员在线和已读状态。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> projectRoomEventsWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/room-events'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 网页登录后订阅当前项目协作室列表变更。SSE 只发送刷新信号，首次连接及重连时重新读取列表，不改变成员在线和已读状态。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<String?> projectRoomEvents(String id,) async {
    final response = await projectRoomEventsWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'String',) as String;
    
    }
    return null;
  }

  /// Projects
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [bool] trash:
  Future<Response> projectsApiV1WorkspacesIdProjectsGetWithHttpInfo(String id, { bool? trash, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/projects'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (trash != null) {
      queryParams.addAll(_queryParams('', 'trash', trash));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Projects
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [bool] trash:
  Future<List<ProjectEntry>?> projectsApiV1WorkspacesIdProjectsGet(String id, { bool? trash, }) async {
    final response = await projectsApiV1WorkspacesIdProjectsGetWithHttpInfo(id,  trash: trash, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<ProjectEntry>') as List)
        .cast<ProjectEntry>()
        .toList(growable: false);

    }
    return null;
  }

  /// 用户审核后新建文章或追加至指定基准修订，原子写入房间回执。令牌另需文章创建或更新权限。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomPublish] roomPublish (required):
  Future<Response> publishRoomKnowledgeWithHttpInfo(String id, String roomId, RoomPublish roomPublish,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/knowledge'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody = roomPublish;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 用户审核后新建文章或追加至指定基准修订，原子写入房间回执。令牌另需文章创建或更新权限。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomPublish] roomPublish (required):
  Future<RoomMessage?> publishRoomKnowledge(String id, String roomId, RoomPublish roomPublish,) async {
    final response = await publishRoomKnowledgeWithHttpInfo(id, roomId, roomPublish,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RoomMessage',) as RoomMessage;
    
    }
    return null;
  }

  /// Purge
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Purge] purge (required):
  Future<Response> purgeApiV1DocumentsIdPurgePostWithHttpInfo(String id, Purge purge,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/purge'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = purge;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Purge
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Purge] purge (required):
  Future<Object?> purgeApiV1DocumentsIdPurgePost(String id, Purge purge,) async {
    final response = await purgeApiV1DocumentsIdPurgePostWithHttpInfo(id, purge,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Permanently delete a deleted project
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [PurgeProject] purgeProject (required):
  Future<Response> purgeApiV1ProjectsIdPurgePostWithHttpInfo(String id, PurgeProject purgeProject,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/purge'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = purgeProject;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Permanently delete a deleted project
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [PurgeProject] purgeProject (required):
  Future<Object?> purgeApiV1ProjectsIdPurgePost(String id, PurgeProject purgeProject,) async {
    final response = await purgeApiV1ProjectsIdPurgePostWithHttpInfo(id, purgeProject,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Permanently delete an empty workspace
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [PurgeWorkspace] purgeWorkspace (required):
  Future<Response> purgeApiV1WorkspacesIdPurgePostWithHttpInfo(String id, PurgeWorkspace purgeWorkspace,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/purge'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = purgeWorkspace;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Permanently delete an empty workspace
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [PurgeWorkspace] purgeWorkspace (required):
  Future<Object?> purgeApiV1WorkspacesIdPurgePost(String id, PurgeWorkspace purgeWorkspace,) async {
    final response = await purgeApiV1WorkspacesIdPurgePostWithHttpInfo(id, purgeWorkspace,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Purge Preview
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> purgePreviewApiV1DocumentsIdPurgeGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/purge'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Purge Preview
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> purgePreviewApiV1DocumentsIdPurgeGet(String id,) async {
    final response = await purgePreviewApiV1DocumentsIdPurgeGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Preview permanent deletion of a deleted project
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> purgePreviewApiV1ProjectsIdPurgeGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/purge'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Preview permanent deletion of a deleted project
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<ProjectPurgePreview?> purgePreviewApiV1ProjectsIdPurgeGet(String id,) async {
    final response = await purgePreviewApiV1ProjectsIdPurgeGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ProjectPurgePreview',) as ProjectPurgePreview;
    
    }
    return null;
  }

  /// 读取文章图片
  ///
  /// 令牌需 read 和 doc:image。按指定修订中本站图片引用从 1 编号，省略修订时读取当前版本。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [int] position (required):
  ///
  /// * [String] revisionId:
  ///
  /// * [int] preview:
  ///   正文预览最大宽度，静态图片按需缩小为 WebP，动画或无法转换时返回原文件。省略时获取原件。
  Future<Response> readDocumentImageWithHttpInfo(String id, int position, { String? revisionId, int? preview, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/images/content'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (revisionId != null) {
      queryParams.addAll(_queryParams('', 'revision_id', revisionId));
    }
    if (preview != null) {
      queryParams.addAll(_queryParams('', 'preview', preview));
    }
      queryParams.addAll(_queryParams('', 'position', position));

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 读取文章图片
  ///
  /// 令牌需 read 和 doc:image。按指定修订中本站图片引用从 1 编号，省略修订时读取当前版本。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [int] position (required):
  ///
  /// * [String] revisionId:
  ///
  /// * [int] preview:
  ///   正文预览最大宽度，静态图片按需缩小为 WebP，动画或无法转换时返回原文件。省略时获取原件。
  Future<MultipartFile?> readDocumentImage(String id, int position, { String? revisionId, int? preview, }) async {
    final response = await readDocumentImageWithHttpInfo(id, position,  revisionId: revisionId, preview: preview, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'MultipartFile',) as MultipartFile;
    
    }
    return null;
  }

  /// Performs an HTTP 'GET /api/v1/documents/{id}/feedback' operation and returns the [Response].
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> readFeedbackWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/feedback'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> readFeedback(String id,) async {
    final response = await readFeedbackWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// full 返回有效上下文，list 仅列元数据，manage 限所有者并包含停用项。仅完整的全量和增量结果可推进游标。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] mode:
  ///
  /// * [String] documentId:
  Future<Response> readProjectContextWithHttpInfo(String id, { String? mode, String? documentId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/context'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (mode != null) {
      queryParams.addAll(_queryParams('', 'mode', mode));
    }
    if (documentId != null) {
      queryParams.addAll(_queryParams('', 'document_id', documentId));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// full 返回有效上下文，list 仅列元数据，manage 限所有者并包含停用项。仅完整的全量和增量结果可推进游标。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] mode:
  ///
  /// * [String] documentId:
  Future<ProjectContext?> readProjectContext(String id, { String? mode, String? documentId, }) async {
    final response = await readProjectContextWithHttpInfo(id,  mode: mode, documentId: documentId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ProjectContext',) as ProjectContext;
    
    }
    return null;
  }

  /// 读取协作室图片
  ///
  /// 核验协作室成员身份后返回原图。preview 为 true 时只返回预览图。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] imageId (required):
  ///
  /// * [String] memberId:
  ///
  /// * [bool] preview:
  Future<Response> readRoomImageWithHttpInfo(String id, String roomId, String imageId, { String? memberId, bool? preview, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/images/{image_id}'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId)
      .replaceAll('{image_id}', imageId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (memberId != null) {
      queryParams.addAll(_queryParams('', 'member_id', memberId));
    }
    if (preview != null) {
      queryParams.addAll(_queryParams('', 'preview', preview));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 读取协作室图片
  ///
  /// 核验协作室成员身份后返回原图。preview 为 true 时只返回预览图。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] imageId (required):
  ///
  /// * [String] memberId:
  ///
  /// * [bool] preview:
  Future<MultipartFile?> readRoomImage(String id, String roomId, String imageId, { String? memberId, bool? preview, }) async {
    final response = await readRoomImageWithHttpInfo(id, roomId, imageId,  memberId: memberId, preview: preview, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'MultipartFile',) as MultipartFile;
    
    }
    return null;
  }

  /// 确认已处理到指定位置，游标只前进。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomReceipt] roomReceipt (required):
  Future<Response> readRoomThroughWithHttpInfo(String id, String roomId, RoomReceipt roomReceipt,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/read'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody = roomReceipt;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 确认已处理到指定位置，游标只前进。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomReceipt] roomReceipt (required):
  Future<RoomOK?> readRoomThrough(String id, String roomId, RoomReceipt roomReceipt,) async {
    final response = await readRoomThroughWithHttpInfo(id, roomId, roomReceipt,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RoomOK',) as RoomOK;
    
    }
    return null;
  }

  /// Recover
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> recoverApiV1DocumentsIdRecoverPostWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/recover'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Recover
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<ArticleDetail?> recoverApiV1DocumentsIdRecoverPost(String id,) async {
    final response = await recoverApiV1DocumentsIdRecoverPostWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ArticleDetail',) as ArticleDetail;
    
    }
    return null;
  }

  /// Recover Project
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> recoverProjectApiV1ProjectsIdRecoverPostWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/recover'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Recover Project
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> recoverProjectApiV1ProjectsIdRecoverPost(String id,) async {
    final response = await recoverProjectApiV1ProjectsIdRecoverPostWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Remove
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] baseRevisionId:
  Future<Response> removeApiV1DocumentsIdDeleteWithHttpInfo(String id, { String? baseRevisionId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (baseRevisionId != null) {
      queryParams.addAll(_queryParams('', 'base_revision_id', baseRevisionId));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Remove
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] baseRevisionId:
  Future<Success?> removeApiV1DocumentsIdDelete(String id, { String? baseRevisionId, }) async {
    final response = await removeApiV1DocumentsIdDeleteWithHttpInfo(id,  baseRevisionId: baseRevisionId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Success',) as Success;
    
    }
    return null;
  }

  /// Remove
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [int] version (required):
  Future<Response> removeApiV1RolesIdDeleteWithHttpInfo(String id, int version,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/roles/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'version', version));

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Remove
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [int] version (required):
  Future<Object?> removeApiV1RolesIdDelete(String id, int version,) async {
    final response = await removeApiV1RolesIdDeleteWithHttpInfo(id, version,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 解除精选关系，保留文章。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] documentId (required):
  ///
  /// * [int] baseVersion (required):
  ///
  /// * [String] baseRevisionId (required):
  Future<Response> removeContextEntryWithHttpInfo(String id, String documentId, int baseVersion, String baseRevisionId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/context/entries/{document_id}'
      .replaceAll('{id}', id)
      .replaceAll('{document_id}', documentId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'base_version', baseVersion));
      queryParams.addAll(_queryParams('', 'base_revision_id', baseRevisionId));

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 解除精选关系，保留文章。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] documentId (required):
  ///
  /// * [int] baseVersion (required):
  ///
  /// * [String] baseRevisionId (required):
  Future<ContextResult?> removeContextEntry(String id, String documentId, int baseVersion, String baseRevisionId,) async {
    final response = await removeContextEntryWithHttpInfo(id, documentId, baseVersion, baseRevisionId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ContextResult',) as ContextResult;
    
    }
    return null;
  }

  /// Remove Folder
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> removeFolderApiV1FoldersIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/folders/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Remove Folder
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> removeFolderApiV1FoldersIdDelete(String id,) async {
    final response = await removeFolderApiV1FoldersIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Remove Project
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> removeProjectApiV1ProjectsIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Remove Project
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> removeProjectApiV1ProjectsIdDelete(String id,) async {
    final response = await removeProjectApiV1ProjectsIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 编辑工作空间名称与描述
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Named] named (required):
  Future<Response> renameApiV1WorkspacesIdPatchWithHttpInfo(String id, Named named,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = named;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 编辑工作空间名称与描述
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Named] named (required):
  Future<CreatedWorkspace?> renameApiV1WorkspacesIdPatch(String id, Named named,) async {
    final response = await renameApiV1WorkspacesIdPatchWithHttpInfo(id, named,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'CreatedWorkspace',) as CreatedWorkspace;
    
    }
    return null;
  }

  /// 编辑项目名称与描述
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Named] named (required):
  Future<Response> renameProjectApiV1ProjectsIdPatchWithHttpInfo(String id, Named named,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = named;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 编辑项目名称与描述
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Named] named (required):
  Future<ProjectEntry?> renameProjectApiV1ProjectsIdPatch(String id, Named named,) async {
    final response = await renameProjectApiV1ProjectsIdPatchWithHttpInfo(id, named,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ProjectEntry',) as ProjectEntry;
    
    }
    return null;
  }

  /// Restore
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Restore] restore (required):
  Future<Response> restoreApiV1DocumentsIdRestorePostWithHttpInfo(String id, String xKnowTrace, Restore restore,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/restore'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = restore;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Restore
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Restore] restore (required):
  Future<ArticleDetail?> restoreApiV1DocumentsIdRestorePost(String id, String xKnowTrace, Restore restore,) async {
    final response = await restoreApiV1DocumentsIdRestorePostWithHttpInfo(id, xKnowTrace, restore,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ArticleDetail',) as ArticleDetail;
    
    }
    return null;
  }

  /// Restore Instance
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] file (required):
  Future<Response> restoreInstanceApiV1SystemRestorePostWithHttpInfo(MultipartFile file,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/restore';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['multipart/form-data'];

    bool hasFields = false;
    final mp = MultipartRequest('POST', Uri.parse(path));
    if (file != null) {
      hasFields = true;
      mp.fields[r'file'] = file.field;
      mp.files.add(file);
    }
    if (hasFields) {
      postBody = mp;
    }

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Restore Instance
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] file (required):
  Future<Object?> restoreInstanceApiV1SystemRestorePost(MultipartFile file,) async {
    final response = await restoreInstanceApiV1SystemRestorePostWithHttpInfo(file,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Revoke
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> revokeApiV1SharesIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/shares/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Revoke
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> revokeApiV1SharesIdDelete(String id,) async {
    final response = await revokeApiV1SharesIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Revoke
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> revokeApiV1TokensIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/tokens/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Revoke
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> revokeApiV1TokensIdDelete(String id,) async {
    final response = await revokeApiV1TokensIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Revoke
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roleId (required):
  ///
  /// * [int] version (required):
  Future<Response> revokeApiV1WorkspacesIdRolesRoleIdDeleteWithHttpInfo(String id, String roleId, int version,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/roles/{role_id}'
      .replaceAll('{id}', id)
      .replaceAll('{role_id}', roleId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'version', version));

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Revoke
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roleId (required):
  ///
  /// * [int] version (required):
  Future<Object?> revokeApiV1WorkspacesIdRolesRoleIdDelete(String id, String roleId, int version,) async {
    final response = await revokeApiV1WorkspacesIdRolesRoleIdDeleteWithHttpInfo(id, roleId, version,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Roles
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> rolesApiV1RolesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/roles';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Roles
  Future<Object?> rolesApiV1RolesGet() async {
    final response = await rolesApiV1RolesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// SSE 发送刷新提示。断线后通过消息接口补读，令牌传 member_id。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] memberId:
  Future<Response> roomEventsWithHttpInfo(String id, String roomId, { String? memberId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/events'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (memberId != null) {
      queryParams.addAll(_queryParams('', 'member_id', memberId));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// SSE 发送刷新提示。断线后通过消息接口补读，令牌传 member_id。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] memberId:
  Future<String?> roomEvents(String id, String roomId, { String? memberId, }) async {
    final response = await roomEventsWithHttpInfo(id, roomId,  memberId: memberId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'String',) as String;
    
    }
    return null;
  }

  /// 列出已发送的图片
  ///
  /// 按消息和图片顺序返回元数据，可按消息序号筛选。不返回图片内容。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] memberId:
  ///
  /// * [int] position:
  Future<Response> roomImagesWithHttpInfo(String id, String roomId, { String? memberId, int? position, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/images'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (memberId != null) {
      queryParams.addAll(_queryParams('', 'member_id', memberId));
    }
    if (position != null) {
      queryParams.addAll(_queryParams('', 'position', position));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 列出已发送的图片
  ///
  /// 按消息和图片顺序返回元数据，可按消息序号筛选。不返回图片内容。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] memberId:
  ///
  /// * [int] position:
  Future<List<RoomImage>?> roomImages(String id, String roomId, { String? memberId, int? position, }) async {
    final response = await roomImagesWithHttpInfo(id, roomId,  memberId: memberId, position: position, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RoomImage>') as List)
        .cast<RoomImage>()
        .toList(growable: false);

    }
    return null;
  }

  /// 列出成员及在线状态。保留退出者署名。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] memberId:
  Future<Response> roomMembersWithHttpInfo(String id, String roomId, { String? memberId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/members'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (memberId != null) {
      queryParams.addAll(_queryParams('', 'member_id', memberId));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 列出成员及在线状态。保留退出者署名。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] memberId:
  Future<List<RoomMember>?> roomMembers(String id, String roomId, { String? memberId, }) async {
    final response = await roomMembersWithHttpInfo(id, roomId,  memberId: memberId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RoomMember>') as List)
        .cast<RoomMember>()
        .toList(growable: false);

    }
    return null;
  }

  /// 按位置升序读取，每页最多 50 条。省略 after 从已读位置开始，before 向前翻页。wait 为长轮询秒数。读取不推进已读位置。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] memberId:
  ///
  /// * [int] after:
  ///
  /// * [int] before:
  ///
  /// * [int] wait:
  ///
  /// * [String] positions:
  ///   精确回查普通消息序号，不与分页或等待参数共用。
  Future<Response> roomMessagesWithHttpInfo(String id, String roomId, { String? memberId, int? after, int? before, int? wait, String? positions, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/messages'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (memberId != null) {
      queryParams.addAll(_queryParams('', 'member_id', memberId));
    }
    if (after != null) {
      queryParams.addAll(_queryParams('', 'after', after));
    }
    if (before != null) {
      queryParams.addAll(_queryParams('', 'before', before));
    }
    if (wait != null) {
      queryParams.addAll(_queryParams('', 'wait', wait));
    }
    if (positions != null) {
      queryParams.addAll(_queryParams('', 'positions', positions));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 按位置升序读取，每页最多 50 条。省略 after 从已读位置开始，before 向前翻页。wait 为长轮询秒数。读取不推进已读位置。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] memberId:
  ///
  /// * [int] after:
  ///
  /// * [int] before:
  ///
  /// * [int] wait:
  ///
  /// * [String] positions:
  ///   精确回查普通消息序号，不与分页或等待参数共用。
  Future<RoomPage?> roomMessages(String id, String roomId, { String? memberId, int? after, int? before, int? wait, String? positions, }) async {
    final response = await roomMessagesWithHttpInfo(id, roomId,  memberId: memberId, after: after, before: before, wait: wait, positions: positions, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RoomPage',) as RoomPage;
    
    }
    return null;
  }

  /// 列出项目协作室。令牌可按智能体名称获取独立未读数。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] name:
  Future<Response> roomsWithHttpInfo(String id, { String? name, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (name != null) {
      queryParams.addAll(_queryParams('', 'name', name));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 列出项目协作室。令牌可按智能体名称获取独立未读数。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] name:
  Future<List<Room>?> rooms(String id, { String? name, }) async {
    final response = await roomsWithHttpInfo(id,  name: name, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<Room>') as List)
        .cast<Room>()
        .toList(growable: false);

    }
    return null;
  }

  /// Rotate
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> rotateApiV1SharesIdRotatePostWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/shares/{id}/rotate'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Rotate
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> rotateApiV1SharesIdRotatePost(String id,) async {
    final response = await rotateApiV1SharesIdRotatePostWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// RunBackup
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> runBackupWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/backup/run';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// RunBackup
  Future<Object?> runBackup() async {
    final response = await runBackupWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Run Cleanup
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CleanupConfirmation] cleanupConfirmation (required):
  Future<Response> runCleanupWithHttpInfo(CleanupConfirmation cleanupConfirmation,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/cleanup/run';

    // ignore: prefer_final_locals
    Object? postBody = cleanupConfirmation;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Run Cleanup
  ///
  /// Parameters:
  ///
  /// * [CleanupConfirmation] cleanupConfirmation (required):
  Future<Object?> runCleanup(CleanupConfirmation cleanupConfirmation,) async {
    final response = await runCleanupWithHttpInfo(cleanupConfirmation,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// SaveBackup
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [BackupSettings] backupSettings (required):
  Future<Response> saveBackupWithHttpInfo(BackupSettings backupSettings,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/backup';

    // ignore: prefer_final_locals
    Object? postBody = backupSettings;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// SaveBackup
  ///
  /// Parameters:
  ///
  /// * [BackupSettings] backupSettings (required):
  Future<Object?> saveBackup(BackupSettings backupSettings,) async {
    final response = await saveBackupWithHttpInfo(backupSettings,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 转存到项目附件
  ///
  /// 为当前协作室中的已发图片建立独立项目附件，需具备附件上传权限。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] imageId (required):
  ///
  /// * [String] memberId:
  Future<Response> saveRoomImageWithHttpInfo(String id, String roomId, String imageId, { String? memberId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/images/{image_id}/attachment'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId)
      .replaceAll('{image_id}', imageId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (memberId != null) {
      queryParams.addAll(_queryParams('', 'member_id', memberId));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 转存到项目附件
  ///
  /// 为当前协作室中的已发图片建立独立项目附件，需具备附件上传权限。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [String] imageId (required):
  ///
  /// * [String] memberId:
  Future<Object?> saveRoomImage(String id, String roomId, String imageId, { String? memberId, }) async {
    final response = await saveRoomImageWithHttpInfo(id, roomId, imageId,  memberId: memberId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Search
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] q (required):
  ///
  /// * [String] workspaceId:
  ///
  /// * [String] projectId:
  ///
  /// * [String] kind:
  ///
  /// * [String] tag:
  ///
  /// * [String] status:
  ///   按文章当前状态精确筛选，仅匹配文章及其修订。省略时不指定状态。
  ///
  /// * [bool] activeDocumentsOnly:
  ///   仅保留当前状态为 active 的文章及其修订，不影响待整理备忘和附件。分页前应用，与 status 同时指定时取交集。
  ///
  /// * [int] offset:
  ///
  /// * [String] scope:
  ///   提供 project_id，auto 在有配置时检索关联知识，否则沿用原项目范围。
  Future<Response> searchApiV1SearchGetWithHttpInfo(String q, { String? workspaceId, String? projectId, String? kind, String? tag, String? status, bool? activeDocumentsOnly, int? offset, String? scope, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/search';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'q', q));
    if (workspaceId != null) {
      queryParams.addAll(_queryParams('', 'workspace_id', workspaceId));
    }
    if (projectId != null) {
      queryParams.addAll(_queryParams('', 'project_id', projectId));
    }
    if (kind != null) {
      queryParams.addAll(_queryParams('', 'kind', kind));
    }
    if (tag != null) {
      queryParams.addAll(_queryParams('', 'tag', tag));
    }
    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
    }
    if (activeDocumentsOnly != null) {
      queryParams.addAll(_queryParams('', 'active_documents_only', activeDocumentsOnly));
    }
    if (offset != null) {
      queryParams.addAll(_queryParams('', 'offset', offset));
    }
    if (scope != null) {
      queryParams.addAll(_queryParams('', 'scope', scope));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Search
  ///
  /// Parameters:
  ///
  /// * [String] q (required):
  ///
  /// * [String] workspaceId:
  ///
  /// * [String] projectId:
  ///
  /// * [String] kind:
  ///
  /// * [String] tag:
  ///
  /// * [String] status:
  ///   按文章当前状态精确筛选，仅匹配文章及其修订。省略时不指定状态。
  ///
  /// * [bool] activeDocumentsOnly:
  ///   仅保留当前状态为 active 的文章及其修订，不影响待整理备忘和附件。分页前应用，与 status 同时指定时取交集。
  ///
  /// * [int] offset:
  ///
  /// * [String] scope:
  ///   提供 project_id，auto 在有配置时检索关联知识，否则沿用原项目范围。
  Future<List<SearchHit>?> searchApiV1SearchGet(String q, { String? workspaceId, String? projectId, String? kind, String? tag, String? status, bool? activeDocumentsOnly, int? offset, String? scope, }) async {
    final response = await searchApiV1SearchGetWithHttpInfo(q,  workspaceId: workspaceId, projectId: projectId, kind: kind, tag: tag, status: status, activeDocumentsOnly: activeDocumentsOnly, offset: offset, scope: scope, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<SearchHit>') as List)
        .cast<SearchHit>()
        .toList(growable: false);

    }
    return null;
  }

  /// Performs an HTTP 'PUT /api/v1/auth/me/badges/seen' operation and returns the [Response].
  /// Parameters:
  ///
  /// * [BadgeReceipt] badgeReceipt (required):
  Future<Response> seeBadgesWithHttpInfo(BadgeReceipt badgeReceipt,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/me/badges/seen';

    // ignore: prefer_final_locals
    Object? postBody = badgeReceipt;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Parameters:
  ///
  /// * [BadgeReceipt] badgeReceipt (required):
  Future<Object?> seeBadges(BadgeReceipt badgeReceipt,) async {
    final response = await seeBadgesWithHttpInfo(badgeReceipt,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 令牌传 member_id。同一身份重试必须沿用 operation_id 和消息内容。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomPost] roomPost (required):
  Future<Response> sendRoomMessageWithHttpInfo(String id, String roomId, RoomPost roomPost,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/messages'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody = roomPost;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 令牌传 member_id。同一身份重试必须沿用 operation_id 和消息内容。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [RoomPost] roomPost (required):
  Future<RoomMessage?> sendRoomMessage(String id, String roomId, RoomPost roomPost,) async {
    final response = await sendRoomMessageWithHttpInfo(id, roomId, roomPost,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RoomMessage',) as RoomMessage;
    
    }
    return null;
  }

  /// Update my appearance preferences
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [Appearance] appearance (required):
  Future<Response> setAppearanceWithHttpInfo(Appearance appearance,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/me/appearance';

    // ignore: prefer_final_locals
    Object? postBody = appearance;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Update my appearance preferences
  ///
  /// Parameters:
  ///
  /// * [Appearance] appearance (required):
  Future<Appearance?> setAppearance(Appearance appearance,) async {
    final response = await setAppearanceWithHttpInfo(appearance,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Appearance',) as Appearance;
    
    }
    return null;
  }

  /// Set or clear my avatar
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [Avatar] avatar (required):
  Future<Response> setAvatarWithHttpInfo(Avatar avatar,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/me/avatar';

    // ignore: prefer_final_locals
    Object? postBody = avatar;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Set or clear my avatar
  ///
  /// Parameters:
  ///
  /// * [Avatar] avatar (required):
  Future<void> setAvatar(Avatar avatar,) async {
    final response = await setAvatarWithHttpInfo(avatar,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// 佩戴或卸下已获得的头像框
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [AvatarFrame] avatarFrame (required):
  Future<Response> setAvatarFrameWithHttpInfo(AvatarFrame avatarFrame,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/me/avatar-frame';

    // ignore: prefer_final_locals
    Object? postBody = avatarFrame;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 佩戴或卸下已获得的头像框
  ///
  /// Parameters:
  ///
  /// * [AvatarFrame] avatarFrame (required):
  Future<AvatarFrame?> setAvatarFrame(AvatarFrame avatarFrame,) async {
    final response = await setAvatarFrameWithHttpInfo(avatarFrame,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'AvatarFrame',) as AvatarFrame;
    
    }
    return null;
  }

  /// 设置或取消当前登录成员在此空间的默认显示项目
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [DefaultProject] defaultProject (required):
  Future<Response> setDefaultProjectWithHttpInfo(String id, DefaultProject defaultProject,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/default-project'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = defaultProject;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 设置或取消当前登录成员在此空间的默认显示项目
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [DefaultProject] defaultProject (required):
  Future<Success?> setDefaultProject(String id, DefaultProject defaultProject,) async {
    final response = await setDefaultProjectWithHttpInfo(id, defaultProject,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Success',) as Success;
    
    }
    return null;
  }

  /// 设置或取消当前登录成员的默认工作空间
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [DefaultWorkspace] defaultWorkspace (required):
  Future<Response> setDefaultWorkspaceWithHttpInfo(String id, DefaultWorkspace defaultWorkspace,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/default'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = defaultWorkspace;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 设置或取消当前登录成员的默认工作空间
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [DefaultWorkspace] defaultWorkspace (required):
  Future<Success?> setDefaultWorkspace(String id, DefaultWorkspace defaultWorkspace,) async {
    final response = await setDefaultWorkspaceWithHttpInfo(id, defaultWorkspace,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Success',) as Success;
    
    }
    return null;
  }

  /// 空间所有者配置共享或按版本取消。all 的项目列表为排除项，selected 为指定对象。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [SharingRule] sharingRule (required):
  Future<Response> setSharingWithHttpInfo(String id, SharingRule sharingRule,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/knowledge-sharing'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = sharingRule;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 空间所有者配置共享或按版本取消。all 的项目列表为排除项，selected 为指定对象。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [SharingRule] sharingRule (required):
  Future<Object?> setSharing(String id, SharingRule sharingRule,) async {
    final response = await setSharingWithHttpInfo(id, sharingRule,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Setup
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Credentials] credentials (required):
  Future<Response> setupApiV1AuthSetupPostWithHttpInfo(String xKnowTrace, Credentials credentials,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/setup';

    // ignore: prefer_final_locals
    Object? postBody = credentials;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Setup
  ///
  /// Parameters:
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Credentials] credentials (required):
  Future<Account?> setupApiV1AuthSetupPost(String xKnowTrace, Credentials credentials,) async {
    final response = await setupApiV1AuthSetupPostWithHttpInfo(xKnowTrace, credentials,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Account',) as Account;
    
    }
    return null;
  }

  /// 在消费项目上下文中读取仍然适用的关联文章。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] documentId (required):
  Future<Response> sharedDocumentWithHttpInfo(String id, String documentId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/shared/{document_id}'
      .replaceAll('{id}', id)
      .replaceAll('{document_id}', documentId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 在消费项目上下文中读取仍然适用的关联文章。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] documentId (required):
  Future<DocumentEntry?> sharedDocument(String id, String documentId,) async {
    final response = await sharedDocumentWithHttpInfo(id, documentId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'DocumentEntry',) as DocumentEntry;
    
    }
    return null;
  }

  /// Shared File
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xShareToken (required):
  ///
  /// * [String] xShareProof (required):
  ///
  /// * [int] preview:
  ///   正文预览最大宽度，静态图片按需缩小为 WebP，动画或无法转换时返回原文件。省略时获取原件。
  Future<Response> sharedFileApiV1PublicFilesIdGetWithHttpInfo(String id, String xShareToken, String xShareProof, { int? preview, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/public/files/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (preview != null) {
      queryParams.addAll(_queryParams('', 'preview', preview));
    }

    headerParams[r'x-share-token'] = parameterToString(xShareToken);
    headerParams[r'x-share-proof'] = parameterToString(xShareProof);

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Shared File
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xShareToken (required):
  ///
  /// * [String] xShareProof (required):
  ///
  /// * [int] preview:
  ///   正文预览最大宽度，静态图片按需缩小为 WebP，动画或无法转换时返回原文件。省略时获取原件。
  Future<Object?> sharedFileApiV1PublicFilesIdGet(String id, String xShareToken, String xShareProof, { int? preview, }) async {
    final response = await sharedFileApiV1PublicFilesIdGetWithHttpInfo(id, xShareToken, xShareProof,  preview: preview, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// 查看适用来源与待复核提醒，空间所有者另可查看配置。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> sharingWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/knowledge-sharing'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 查看适用来源与待复核提醒，空间所有者另可查看配置。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<SharingState?> sharing(String id,) async {
    final response = await sharingWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'SharingState',) as SharingState;
    
    }
    return null;
  }

  /// Snapshot
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] revisionId (required):
  Future<Response> snapshotApiV1DocumentsIdRevisionsRevisionIdGetWithHttpInfo(String id, String revisionId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/revisions/{revision_id}'
      .replaceAll('{id}', id)
      .replaceAll('{revision_id}', revisionId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Snapshot
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] revisionId (required):
  Future<RevisionDetail?> snapshotApiV1DocumentsIdRevisionsRevisionIdGet(String id, String revisionId,) async {
    final response = await snapshotApiV1DocumentsIdRevisionsRevisionIdGetWithHttpInfo(id, revisionId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RevisionDetail',) as RevisionDetail;
    
    }
    return null;
  }

  /// Space Roles
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> spaceRolesApiV1WorkspacesIdRolesGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/roles'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Space Roles
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Object?> spaceRolesApiV1WorkspacesIdRolesGet(String id,) async {
    final response = await spaceRolesApiV1WorkspacesIdRolesGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Spaces
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> spacesApiV1WorkspacesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Spaces
  Future<List<WorkspaceEntry>?> spacesApiV1WorkspacesGet() async {
    final response = await spacesApiV1WorkspacesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<WorkspaceEntry>') as List)
        .cast<WorkspaceEntry>()
        .toList(growable: false);

    }
    return null;
  }

  /// Status
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> statusApiV1AuthStatusGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/auth/status';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Status
  Future<StartupStatus?> statusApiV1AuthStatusGet() async {
    final response = await statusApiV1AuthStatusGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'StartupStatus',) as StartupStatus;
    
    }
    return null;
  }

  /// Tags
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<Response> tagsApiV1ProjectsIdTagsGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/tags'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Tags
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<List<String>?> tagsApiV1ProjectsIdTagsGet(String id,) async {
    final response = await tagsApiV1ProjectsIdTagsGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<String>') as List)
        .cast<String>()
        .toList(growable: false);

    }
    return null;
  }

  /// TestBackup
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [BackupSettings] backupSettings (required):
  Future<Response> testBackupWithHttpInfo(BackupSettings backupSettings,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/system/backup/test';

    // ignore: prefer_final_locals
    Object? postBody = backupSettings;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// TestBackup
  ///
  /// Parameters:
  ///
  /// * [BackupSettings] backupSettings (required):
  Future<Object?> testBackup(BackupSettings backupSettings,) async {
    final response = await testBackupWithHttpInfo(backupSettings,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Toggle
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Sharing] sharing (required):
  Future<Response> toggleApiV1WorkspacesIdSharingPutWithHttpInfo(String id, Sharing sharing,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workspaces/{id}/sharing'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = sharing;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Toggle
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Sharing] sharing (required):
  Future<Object?> toggleApiV1WorkspacesIdSharingPut(String id, Sharing sharing,) async {
    final response = await toggleApiV1WorkspacesIdSharingPutWithHttpInfo(id, sharing,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Transfer a project between owned workspaces
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [TransferProject] transferProject (required):
  Future<Response> transferProjectWithHttpInfo(String id, TransferProject transferProject,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/transfer'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = transferProject;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Transfer a project between owned workspaces
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [TransferProject] transferProject (required):
  Future<ProjectTransferDetails?> transferProject(String id, TransferProject transferProject,) async {
    final response = await transferProjectWithHttpInfo(id, transferProject,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ProjectTransferDetails',) as ProjectTransferDetails;
    
    }
    return null;
  }

  /// 恢复协作室讨论，权限与归档相同。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  Future<Response> unarchiveRoomWithHttpInfo(String id, String roomId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/unarchive'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 恢复协作室讨论，权限与归档相同。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  Future<RoomOK?> unarchiveRoom(String id, String roomId,) async {
    final response = await unarchiveRoomWithHttpInfo(id, roomId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RoomOK',) as RoomOK;
    
    }
    return null;
  }

  /// Update
  ///
  /// 已有文章必须提交 base_revision_id。会话存在本人草稿时同时提供 draft_id 和 draft_version。PATCH 成功原子消费，PUT 返回新版本。访问令牌不能使用草稿。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Save] save (required):
  ///
  /// * [String] draftId:
  ///
  /// * [int] draftVersion:
  ///
  /// * [bool] textOnly:
  ///   移动端轻量编辑建议传 true，仅采纳标题、正文、修订说明和文章基准，忽略生成模型中的默认元数据。
  Future<Response> updateApiV1DocumentsIdPatchWithHttpInfo(String id, String xKnowTrace, Save save, { String? draftId, int? draftVersion, bool? textOnly, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = save;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (draftId != null) {
      queryParams.addAll(_queryParams('', 'draft_id', draftId));
    }
    if (draftVersion != null) {
      queryParams.addAll(_queryParams('', 'draft_version', draftVersion));
    }
    if (textOnly != null) {
      queryParams.addAll(_queryParams('', 'text_only', textOnly));
    }

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Update
  ///
  /// 已有文章必须提交 base_revision_id。会话存在本人草稿时同时提供 draft_id 和 draft_version。PATCH 成功原子消费，PUT 返回新版本。访问令牌不能使用草稿。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [Save] save (required):
  ///
  /// * [String] draftId:
  ///
  /// * [int] draftVersion:
  ///
  /// * [bool] textOnly:
  ///   移动端轻量编辑建议传 true，仅采纳标题、正文、修订说明和文章基准，忽略生成模型中的默认元数据。
  Future<ArticleDetail?> updateApiV1DocumentsIdPatch(String id, String xKnowTrace, Save save, { String? draftId, int? draftVersion, bool? textOnly, }) async {
    final response = await updateApiV1DocumentsIdPatchWithHttpInfo(id, xKnowTrace, save,  draftId: draftId, draftVersion: draftVersion, textOnly: textOnly, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ArticleDetail',) as ArticleDetail;
    
    }
    return null;
  }

  /// Update
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [RoleInput] roleInput (required):
  Future<Response> updateApiV1RolesIdPutWithHttpInfo(String id, RoleInput roleInput,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/roles/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = roleInput;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Update
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [RoleInput] roleInput (required):
  Future<Object?> updateApiV1RolesIdPut(String id, RoleInput roleInput,) async {
    final response = await updateApiV1RolesIdPutWithHttpInfo(id, roleInput,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Edit access token
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [TokenUpdate] tokenUpdate (required):
  Future<Response> updateApiV1TokensIdPatchWithHttpInfo(String id, TokenUpdate tokenUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/tokens/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = tokenUpdate;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Edit access token
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [TokenUpdate] tokenUpdate (required):
  Future<Object?> updateApiV1TokensIdPatch(String id, TokenUpdate tokenUpdate,) async {
    final response = await updateApiV1TokensIdPatchWithHttpInfo(id, tokenUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Update
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Active] active (required):
  Future<Response> updateApiV1UsersIdPatchWithHttpInfo(String id, Active active,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/users/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = active;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Update
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Active] active (required):
  Future<Object?> updateApiV1UsersIdPatch(String id, Active active,) async {
    final response = await updateApiV1UsersIdPatchWithHttpInfo(id, active,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Upload
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [MultipartFile] file (required):
  ///
  /// * [String] draftId:
  Future<Response> uploadApiV1ProjectsIdAttachmentsPostWithHttpInfo(String id, String xKnowTrace, MultipartFile file, { String? draftId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/attachments'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (draftId != null) {
      queryParams.addAll(_queryParams('', 'draft_id', draftId));
    }

    headerParams[r'X-KnowTrace'] = parameterToString(xKnowTrace);

    const contentTypes = <String>['multipart/form-data'];

    bool hasFields = false;
    final mp = MultipartRequest('POST', Uri.parse(path));
    if (file != null) {
      hasFields = true;
      mp.fields[r'file'] = file.field;
      mp.files.add(file);
    }
    if (hasFields) {
      postBody = mp;
    }

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Upload
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] xKnowTrace (required):
  ///
  /// * [MultipartFile] file (required):
  ///
  /// * [String] draftId:
  Future<AttachmentEntry?> uploadApiV1ProjectsIdAttachmentsPost(String id, String xKnowTrace, MultipartFile file, { String? draftId, }) async {
    final response = await uploadApiV1ProjectsIdAttachmentsPostWithHttpInfo(id, xKnowTrace, file,  draftId: draftId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'AttachmentEntry',) as AttachmentEntry;
    
    }
    return null;
  }

  /// 上传协作室待发图片
  ///
  /// 上传一张原图。待发图片仅可由上传成员在当前协作室发送，超过 24 小时未发送会过期。
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [MultipartFile] file (required):
  ///
  /// * [String] memberId:
  Future<Response> uploadRoomImageWithHttpInfo(String id, String roomId, MultipartFile file, { String? memberId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/rooms/{room_id}/images'
      .replaceAll('{id}', id)
      .replaceAll('{room_id}', roomId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (memberId != null) {
      queryParams.addAll(_queryParams('', 'member_id', memberId));
    }

    const contentTypes = <String>['multipart/form-data'];

    bool hasFields = false;
    final mp = MultipartRequest('POST', Uri.parse(path));
    if (file != null) {
      hasFields = true;
      mp.fields[r'file'] = file.field;
      mp.files.add(file);
    }
    if (hasFields) {
      postBody = mp;
    }

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 上传协作室待发图片
  ///
  /// 上传一张原图。待发图片仅可由上传成员在当前协作室发送，超过 24 小时未发送会过期。
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] roomId (required):
  ///
  /// * [MultipartFile] file (required):
  ///
  /// * [String] memberId:
  Future<RoomImage?> uploadRoomImage(String id, String roomId, MultipartFile file, { String? memberId, }) async {
    final response = await uploadRoomImageWithHttpInfo(id, roomId, file,  memberId: memberId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RoomImage',) as RoomImage;
    
    }
    return null;
  }

  /// Users
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> usersApiV1UsersGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/users';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Users
  Future<Object?> usersApiV1UsersGet() async {
    final response = await usersApiV1UsersGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Visit
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [Visit] visit (required):
  Future<Response> visitApiV1PublicReadPostWithHttpInfo(Visit visit,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/public/read';

    // ignore: prefer_final_locals
    Object? postBody = visit;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Visit
  ///
  /// Parameters:
  ///
  /// * [Visit] visit (required):
  Future<Object?> visitApiV1PublicReadPost(Visit visit,) async {
    final response = await visitApiV1PublicReadPostWithHttpInfo(visit,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }

  /// Performs an HTTP 'PUT /api/v1/documents/{id}/feedback' operation and returns the [Response].
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Feedback] feedback (required):
  Future<Response> voteWithHttpInfo(String id, Feedback feedback,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/documents/{id}/feedback'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = feedback;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Feedback] feedback (required):
  Future<Object?> vote(String id, Feedback feedback,) async {
    final response = await voteWithHttpInfo(id, feedback,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Object',) as Object;
    
    }
    return null;
  }
}
