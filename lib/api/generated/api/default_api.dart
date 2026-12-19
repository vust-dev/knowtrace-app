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
  Future<Object?> contributionProfile(String id,) async {
    final response = await contributionProfileWithHttpInfo(id,);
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
  Future<Response> downloadApiV1AttachmentsIdContentGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/attachments/{id}/content'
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

  /// Download
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<MultipartFile?> downloadApiV1AttachmentsIdContentGet(String id,) async {
    final response = await downloadApiV1AttachmentsIdContentGetWithHttpInfo(id,);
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

  /// Export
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

  /// Export
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [bool] history:
  Future<Object?> exportApiV1ProjectsIdExportGet(String id, { bool? history, }) async {
    final response = await exportApiV1ProjectsIdExportGetWithHttpInfo(id,  history: history, );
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
  /// Note: This method returns the HTTP [Response].
  Future<Response> identityApiV1TokensCurrentGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/tokens/current';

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

  /// Identity
  Future<Object?> identityApiV1TokensCurrentGet() async {
    final response = await identityApiV1TokensCurrentGetWithHttpInfo();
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
  Future<Response> notesApiV1ProjectsIdMemosGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/projects/{id}/memos'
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

  /// Notes
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  Future<List<MemoEntry>?> notesApiV1ProjectsIdMemosGet(String id,) async {
    final response = await notesApiV1ProjectsIdMemosGetWithHttpInfo(id,);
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

  /// Rename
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

  /// Rename
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Named] named (required):
  Future<Object?> renameApiV1WorkspacesIdPatch(String id, Named named,) async {
    final response = await renameApiV1WorkspacesIdPatchWithHttpInfo(id, named,);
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

  /// Rename Project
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

  /// Rename Project
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [Named] named (required):
  Future<Object?> renameProjectApiV1ProjectsIdPatch(String id, Named named,) async {
    final response = await renameProjectApiV1ProjectsIdPatchWithHttpInfo(id, named,);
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
  ///
  /// * [int] offset:
  Future<Response> searchApiV1SearchGetWithHttpInfo(String q, { String? workspaceId, String? projectId, String? kind, String? tag, String? status, int? offset, }) async {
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
  ///
  /// * [int] offset:
  Future<List<SearchHit>?> searchApiV1SearchGet(String q, { String? workspaceId, String? projectId, String? kind, String? tag, String? status, int? offset, }) async {
    final response = await searchApiV1SearchGetWithHttpInfo(q,  workspaceId: workspaceId, projectId: projectId, kind: kind, tag: tag, status: status, offset: offset, );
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
  Future<Response> sharedFileApiV1PublicFilesIdGetWithHttpInfo(String id, String xShareToken, String xShareProof,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/public/files/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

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
  Future<Object?> sharedFileApiV1PublicFilesIdGet(String id, String xShareToken, String xShareProof,) async {
    final response = await sharedFileApiV1PublicFilesIdGetWithHttpInfo(id, xShareToken, xShareProof,);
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
