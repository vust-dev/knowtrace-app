/// 统一读取当前用户可见的知识库和修订。
library;

import 'dart:convert';
import 'dart:typed_data';

import '../api/adapters/service.dart';
import '../api/generated/api.dart';

/// 目录行只携带阅读入口所需的字段。
typedef Entry = ({String id, String title, String? folder});

/// 封装生成器方法名与搜索分页规则。
class LibraryRepository {
  LibraryRepository(this.api);
  final DefaultApi api;
  final updates = <String, String>{};

  /// 只使用服务端授权的空间列表。
  Future<List<WorkspaceEntry>> spaces() =>
      api.spacesApiV1WorkspacesGet().requiredData;

  /// 项目只能从选定空间读取。
  Future<List<ProjectEntry>> projects(String id) =>
      api.projectsApiV1WorkspacesIdProjectsGet(id).requiredData;

  /// 目录树和文章列表独立返回。
  Future<List<FolderEntry>> folders(String id) =>
      api.foldersApiV1ProjectsIdFoldersGet(id).requiredData;

  /// 搜索结果与目录条目使用相同的阅读入口。
  Future<List<Entry>> entries(
    String project,
    String query, {
    int offset = 0,
  }) async {
    if (query.isEmpty) {
      final docs = await api
          .documentsApiV1ProjectsIdDocumentsGet(project)
          .requiredData;
      for (final d in docs) {
        updates[d.id] = d.updatedAt;
      }
      return [
        for (final d in docs) (id: d.id, title: d.title, folder: d.folderId),
      ];
    }
    return [
      for (final d
          in await api
              .searchApiV1SearchGet(
                query,
                projectId: project,
                kind: 'document',
                offset: offset,
              )
              .requiredData)
        (id: d.documentId ?? d.id, title: d.title, folder: null),
    ];
  }

  /// 旧实例可能没有开关，仅在服务端明确开启时提供入口。
  Future<({bool profiles, bool badges})> profileFeatures() async {
    final response = await api.infoApiV1SystemInfoGetWithHttpInfo();
    if (response.statusCode != 200) throw ApiException(response.statusCode, '');
    final info = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
    return (
      profiles: info['profiles_enabled'] == true,
      badges: info['badges_enabled'] == true,
    );
  }

  /// 仅获取本次点击的可见摘要，不跨用户缓存。
  Future<ProfileSummary> summary(String id) async {
    final result = await api
        .profileSummary(Uri.encodeComponent(id))
        .requiredData;
    if (result.id != id) throw const FormatException('用户信息不匹配');
    return result;
  }

  /// 自定义头像只通过当前登录会话向同一实例请求。
  Future<Uint8List> avatar(String id) async {
    final response = await api.getAvatarWithHttpInfo(Uri.encodeComponent(id));
    if (response.statusCode != 200) throw ApiException(response.statusCode, '');
    return response.bodyBytes;
  }

  /// 正文和历史快照以修订号区分。
  Future<ArticleDetail> article(String id) =>
      api.detailApiV1DocumentsIdGet(id).requiredData;

  /// 历史列表不加载所有正文。
  Future<List<RevisionEntry>> history(String id) =>
      api.historyApiV1DocumentsIdRevisionsGet(id).requiredData;

  /// 固定修订不回退到最新版。
  Future<RevisionDetail> revision(String id, String rev) =>
      api.snapshotApiV1DocumentsIdRevisionsRevisionIdGet(id, rev).requiredData;
}
