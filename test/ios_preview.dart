/// 模拟器专用目录样本，仅由手动指定的测试入口加载。
library;

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/api/adapters/service.dart';
import 'package:knowtrace_app/api/generated/api.dart'
    show
        Account,
        ServerCapabilities,
        PersonalAnnotation,
        AnnotationResult,
        PersonalAnnotationSource_Enum,
        PersonalAnnotationStatusEnum;
import 'package:knowtrace_app/app/knowtrace.dart';
import 'package:knowtrace_app/core/connection.dart';
import 'package:knowtrace_app/features/library/library_page.dart';
import 'package:knowtrace_app/sync/notes.dart';
import 'package:knowtrace_app/data/reading_visit.dart';

/// 只模拟最近一次阅读，不访问本机账号数据。
class PreviewNotes extends Notes {
  PreviewNotes(super.service);
  double font = 16;

  /// 仅读取固定的示例批注，避免模拟器预览触发实际同步。
  @override
  Future<void> sync() async {}
  @override
  Future<List<PersonalAnnotation>> list(String doc) async => [
    PersonalAnnotation(
      anchorFormat: null,
      content: '试试在单手阅读时切换主题，确认翻页后仍能回到这里。',
      createdAt: '',
      documentId: doc,
      endOffset: null,
      id: 'demo',
      ownerId: 'preview',
      prefix: null,
      projectId: 'p',
      projectName: 'KnowTrace',
      quote: null,
      resolvedAt: null,
      revisionId: 'r',
      revisionNumber: 1,
      source_: PersonalAnnotationSource_Enum.visible,
      startOffset: null,
      status: PersonalAnnotationStatusEnum.pending,
      suffix: null,
      title: '移动端阅读体验设计指南',
      updatedAt: '',
      version: 1,
      workspaceId: 'w',
      workspaceName: '设计团队',
    ),
  ];
  @override
  Future<AnnotationResult> page(int page) async =>
      AnnotationResult(items: await list('0'), total: 1);

  @override
  Future<double> position(String id) async => id == 'font' ? font : 0;
  @override
  Future<void> remember(String id, double value) async {
    if (id == 'font') font = value;
  }

  @override
  Future<List<String>> localEdits() async => [];
  @override
  Future<List<Map<String, Object?>>> pending() async => [];
  @override
  Future<void> store(String key, List<String> ids) async {
    values[key] = List.of(ids);
  }

  final values = <String, List<String>>{};
  @override
  Future<List<String>> history(String key) async => values[key] ?? [];

  List<ReadingVisit> visits = [];
  @override
  Future<List<ReadingVisit>> readingHistory() async => visits;
  @override
  Future<void> clearReadingHistory() async => visits = [];
  @override
  Future<void> visited(String project, String doc) async {
    visits = ReadingVisit(doc, project, DateTime.now()).prependTo(visits);
  }
}

/// 为真实目录页提供固定的工作空间、目录和文章。
Service previewService() {
  final service = Service(SessionClient(serviceUri('https://example.invalid')))
    ..account = Account(
      id: 'preview',
      username: 'Lin',
      createdAt: '',
      deletedAt: null,
      isActive: true,
      isAdmin: false,
    )
    ..capabilities = ServerCapabilities(
      anchorFormat: 1,
      annotationSync: false,
      annotations: true,
      personalDrafts: true,
      annotationTokens: false,
      voiceAnnotations: false,
      apiVersion: 'v1',
      serverVersion: '0.1.0',
    );
  const titles = [
    '移动端阅读体验设计指南',
    '跨端协作与版本管理',
    '如何整理项目知识库',
    '离线阅读与草稿保护',
    '产品更新日志',
    '个人批注使用手册',
    '团队文档写作规范',
    '交互设计检查清单',
    '新成员入门指南',
    '项目复盘与下一步计划',
    '年度阅读清单',
    '工作空间管理指南',
    '文章历史与版本恢复',
    '文档分享与访问权限',
    '快捷操作指南',
    '常见问题与解答',
  ];
  service.api.apiClient.client = MockClient((request) async {
    const base = {'created_at': '', 'project_id': 'p'};
    final id = request.url.pathSegments.last;
    final index = int.tryParse(id);
    final data = switch (id) {
      _ when index != null && request.url.path.contains('/documents/') => {
        ...base,
        'id': id,
        'title': titles[index],
        'author': 'Lin',
        'created_by': 'preview',
        'current_revision_id': 'r',
        'revision_number': 1,
        'status': 'active',
        'product_version': '0.1',
        'updated_at': '',
        'links': [],
        'tags': [],
        'avatar': null,
        'folder_id': null,
        'deleted_at': null,
        'effective_at': null,
        'change_summary': '更新阅读建议',
        'content': '''# 阅读，从一段文字开始

把手指停在一句话上，选中想要记住的部分。轻点「添加批注」，就能把想法留在原文旁。

## 保持阅读的节奏

目录、正文和个人批注分别保留自己的位置。切换页面后，仍可以沿着上次的思路继续阅读。

> 好的阅读界面让人专注于内容，也让重要的操作随手可及。

## 在不同设备上阅读

| 设备 | 布局 | 操作 |
| --- | --- | --- |
| iPhone | 单栏阅读 | 左缘返回目录 |
| iPad | 并排显示目录与正文 | 选择文章 |

## 记录自己的想法

全文想法适合记录对整篇文章的理解。划词批注则会保留一段原文，以便日后核对上下文。

## 版本与草稿

编辑文章时可以先预览排版，再决定是否提交新修订。个人批注不会改变共享正文。''',
      },
      'revisions' => [
        {
          ...base,
          'id': 'r',
          'document_id': '0',
          'title': titles.first,
          'revision_number': 1,
          'author': 'Lin',
          'avatar': null,
          'created_by': 'preview',
          'change_summary': '更新阅读建议',
          'effective_at': null,
          'product_version': '0.1',
          'restored_from_revision_id': null,
        },
      ],

      'workspaces' => [
        {
          ...base,
          'id': 'w',
          'role': 'editor',
          'name': '设计团队',
          'sharing_enabled': false,
        },
      ],
      'projects' => [
        {
          ...base,
          'id': 'p',
          'workspace_id': 'w',
          'name': 'KnowTrace',
          'deleted_at': null,
        },
      ],
      'folders' => [
        for (final name in ['产品设计', '研发与测试', '团队协作'])
          {
            ...base,
            'id': name,
            'name': name,
            'parent_id': null,
            'sort_order': 0,
          },
      ],
      'documents' => [
        for (final (i, title) in titles.indexed)
          {
            ...base,
            'id': '$i',
            'title': title,
            'author': 'A',
            'created_by': 'u',
            'current_revision_id': 'r',
            'revision_number': 1,
            'status': 'active',
            'product_version': '0.1',
            'updated_at': '',
            'links': [],
            'tags': [],
            'last_action': null,
            'last_actor': null,
            'last_actor_id': null,
            'last_actor_avatar': null,
            'avatar': null,
            'folder_id': null,
            'deleted_at': null,
          },
      ],
      _ => [],
    };
    return http.Response.bytes(
      utf8.encode(jsonEncode(data)),
      200,
      headers: {'content-type': 'application/json'},
    );
  });
  return service;
}

/// 手动启动时复用组件测试的本地服务，不向外部发送请求。
void main() {
  final service = previewService();
  const app = KnowTrace();
  final notes = PreviewNotes(service);
  runApp(
    ValueListenableBuilder(
      valueListenable: appTheme,
      builder: (_, mode, _) => MaterialApp(
        themeMode: mode,
        debugShowCheckedModeBanner: false,
        theme: app.theme(Brightness.light),
        darkTheme: app.theme(Brightness.dark),
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        supportedLocales: const [Locale('zh', 'CN')],
        home: LibraryPage(
          service: service,
          storage: notes,
          onLogout: () async {},
        ),
      ),
    ),
  );
}
