/// 轻量正文编辑。草稿代次与正式修订分别校验，提交前等待在途保存。
library;

import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../ui/ios/ios_actions.dart';

import '../../ui/platform_controls.dart';

import '../../api/generated/api.dart';
import '../../api/adapters/service.dart';
import '../../core/connection.dart';
import '../../core/server_link.dart';
import '../../sync/notes.dart';
import '../../ui/ios/ios_reading.dart';
import '../connection/confirm.dart';
import '../reader/anchors.dart';
import '../reader/blocks.dart';

/// 历史列表和冲突核对共用展示文案，空值提示不参与保存。
String formatChangeSummary(String value) =>
    '变更摘要：${value.trim().isEmpty ? "未填写" : value}';

/// 保留服务端确实返回的字段，避免生成模型中的默认空值掩盖字段缺失。
class EditSnapshot {
  EditSnapshot(this.raw) : article = ArticleDetail.fromJson(raw)!;
  final Map<String, dynamic> raw;
  final ArticleDetail article;
  Map<String, dynamic> get draft => raw['draft'] ?? <String, dynamic>{};
  String get title => draft['title'] ?? article.title;
  String get content => draft['content'] ?? article.content;
  String get summary => draft['change_summary'] ?? '';
  String? get base => article.draftMeta == null
      ? article.currentRevisionId
      : draft['base_revision_id'];
  String get extra => [
    for (final k in draft.keys)
      if (![
            'title',
            'content',
            'change_summary',
            'base_revision_id',
          ].contains(k) &&
          jsonEncode(draft[k]) != jsonEncode(raw[k]))
        '$k：${jsonEncode(raw[k])} → ${jsonEncode(draft[k])}',
  ].join('\n');

  /// 通过已绑定会话读取当前可见内容。
  static Future<EditSnapshot> read(Notes notes, String id) async {
    final r = await notes.api.detailApiV1DocumentsIdGetWithHttpInfo(id);
    if (r.statusCode != 200) throw ApiException(r.statusCode, '');
    return EditSnapshot(jsonDecode(utf8.decode(r.bodyBytes)));
  }
}

/// 显式限制轻量编辑的序列化字段。
class TextChange extends Save {
  TextChange({
    required super.title,
    required super.content,
    required super.changeSummary,
    required super.baseRevisionId,
  });
  @override
  Map<String, dynamic> toJson() => {
    'title': title,
    'content': content,
    'change_summary': changeSummary,
    'base_revision_id': baseRevisionId,
  };
}

/// 仅从可编辑项目及本人草稿列表进入。
Future<bool> editArticle(BuildContext context, Notes notes, String id) async {
  if (notes.service.capabilities.personalDrafts != true) return false;
  try {
    final snap = await EditSnapshot.read(notes, id);
    if (!context.mounted || snap.article.deletedAt != null) return false;
    return await Navigator.push<bool>(
          context,
          MaterialPageRoute(builder: (_) => ArticleEditor(notes, snap)),
        ) ??
        false;
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(describeError(e))));
    }
    return false;
  }
}

/// 同一时刻只允许一项写入，冲突后停止并要求核对。
class ArticleEditor extends StatefulWidget {
  const ArticleEditor(this.notes, this.initial, {super.key});
  final Notes notes;
  final EditSnapshot initial;
  @override
  State<ArticleEditor> createState() => _EditorState();
}

/// 编辑输入与正式阅读分离。未确认输入保存在当前账号的私有存储。
class _EditorState extends State<ArticleEditor> {
  late EditSnapshot snap = widget.initial;
  String get id => widget.initial.article.id;
  String get keyName => 'edit:$id';
  late DraftMeta? meta = snap.article.draftMeta;
  late final title = TextEditingController(text: snap.title);
  late final content = TextEditingController(text: snap.content);
  late final summary = TextEditingController(text: snap.summary);
  Timer? timer;
  Future<void>? writing;
  bool busy = false,
      dirty = false,
      paused = false,
      preview = false,
      denied = false,
      ready = false;
  int generation = 0;
  String status = '';
  Notes get notes => widget.notes;
  late final link = notes.service.client.link;
  bool checking = false;
  bool get writable => link.available && !checking && !denied;
  List<String> get fields => [title.text, content.text, summary.text];
  TextChange get change => TextChange(
    title: title.text,
    content: content.text,
    changeSummary: summary.text,
    baseRevisionId: snap.base,
  );
  @override
  void initState() {
    super.initState();
    link.addListener(connectionChanged);
    recover();
  }

  /// 异常退出后的本机文字不能覆盖已经被其他端消费的草稿。
  Future<void> recover() async {
    late final List<String> local;
    try {
      local = await notes.history(keyName);
    } catch (e) {
      if (mounted) {
        setState(() {
          ready = true;
          denied = true;
          status = '无法读取本机草稿，已暂停编辑';
        });
      }
      return;
    }
    if (!mounted) return;
    paused = snap.base != snap.article.currentRevisionId;
    if (local.length == 3 && jsonEncode(local) != jsonEncode(fields)) {
      title.text = local[0];
      content.text = local[1];
      summary.text = local[2];
      paused = dirty = true;
    }
    setState(() {
      ready = true;
      status = paused
          ? '需核对本机输入与服务器版本'
          : meta == null
          ? '编辑后自动保存个人草稿'
          : '已载入个人草稿';
    });
  }

  @override
  void dispose() {
    link.removeListener(connectionChanged);
    timer?.cancel();
    title.dispose();
    content.dispose();
    summary.dispose();
    super.dispose();
  }

  /// 断线只暂停远端写入。重连核对草稿代次和正式修订，结果未知时仍需手动核对。
  Future<void> connectionChanged() async {
    if (!mounted) return;
    if (!link.available) timer?.cancel();
    setState(() {});
    if (link.value != LinkState.restored || !ready || denied || checking) {
      return;
    }
    setState(() => checking = true);
    try {
      await writing;
      if (!mounted || !link.available) return;
      final fresh = await EditSnapshot.read(notes, id);
      if (!mounted || !link.available) return;
      final draft = fresh.article.draftMeta;
      if (fresh.article.deletedAt != null) throw ApiException(404, '');
      if (paused ||
          busy ||
          fresh.article.currentRevisionId != snap.base ||
          draft?.id != meta?.id ||
          draft?.version != meta?.version) {
        paused = true;
        status = '请核对本机输入与服务器版本';
      } else {
        snap = fresh;
        status = dirty
            ? '待同步本机输入'
            : meta == null
            ? '编辑后自动保存个人草稿'
            : '草稿已同步';
      }
    } catch (e) {
      fail(e);
    } finally {
      if (mounted) setState(() => checking = false);
    }
    if (mounted && !busy && !paused && writable && dirty) await flush();
  }

  /// 先保存本人输入，延迟串行推送到服务器。
  void changed(String _) {
    generation++;
    dirty = true;
    timer?.cancel();
    final captured = generation;
    if (!paused) setState(() => status = writable ? '正在编辑' : '正在保存到本机…');
    notes
        .store(keyName, fields)
        .then((_) {
          if (mounted && !link.available && captured == generation && !paused) {
            setState(() => status = '已保存到本机，尚未同步');
          }
        })
        .catchError((Object e) {
          if (mounted) setState(() => status = '本机保存失败，请勿退出');
        });
    if (!paused && writable) {
      timer = Timer(const Duration(milliseconds: 950), flush);
    }
  }

  /// 即使在请求途中继续输入，下一次写入也使用上次返回的版本。
  Future<void> flush() async {
    while (writing != null) {
      await writing;
    }
    if (!mounted || paused || !dirty || !writable) return;
    writing = save();
    try {
      await writing;
    } finally {
      writing = null;
    }
  }

  /// 只有保存期间没有新输入才清除本机副本。
  Future<void> save() async {
    final captured = generation;
    final data = change;
    if (data.title.trim().isEmpty) {
      setState(() => status = '请填写标题');
      return;
    }
    setState(() => status = '正在保存…');
    try {
      meta = await notes.api
          .draftApiV1DocumentsIdDraftPut(
            id,
            '1',
            data,
            draftId: meta?.id,
            draftVersion: meta?.version,
            textOnly: true,
          )
          .requiredData;
      if (!mounted) return;
      if (captured == generation) {
        dirty = false;
        await notes.store(keyName, []);
      }
      if (mounted) {
        setState(() => status = dirty ? '还有新输入' : '草稿已同步 · v${meta!.version}');
      }
    } catch (e) {
      fail(e);
    }
  }

  /// 结果未知时要求回读，禁止将旧请求当成首次创建重发。
  void fail(Object e) {
    if (!mounted) return;
    timer?.cancel();
    setState(() {
      paused = true;
      denied = e is ApiException && [403, 404].contains(e.code);
      status = e is ApiException && e.code == 409
          ? ((e.message ?? '').contains('DRAFT_CONFLICT')
                ? '其他设备已变更草稿'
                : '正式文章版本已变化')
          : describeError(e);
    });
  }

  /// 允许用户比较三份内容，再明确选择保留文字或载入远端。
  Future<void> review() async {
    setState(() => busy = true);
    try {
      final fresh = await EditSnapshot.read(notes, id);
      if (!mounted) return;
      final a = fresh.article;
      final choice = await showAdaptiveDialog<int>(
        context: context,
        builder: (ctx) => platformAlert(
          ctx,
          title: const Text('核对版本'),
          content: SingleChildScrollView(
            child: SelectableText(
              [
                '本机输入\n${title.text}\n${formatChangeSummary(summary.text)}\n${content.text}',
                '正式 R${a.revisionNumber}\n${a.title}\n${formatChangeSummary(a.changeSummary)}\n${a.content}',
                if (a.draftMeta == null)
                  '服务器个人草稿\n无'
                else
                  [
                    '服务器个人草稿',
                    fresh.title,
                    formatChangeSummary(fresh.summary),
                    fresh.content,
                    if (fresh.extra.isNotEmpty) fresh.extra,
                  ].join('\n'),
                '选择保留本机文字后，将以最新正式修订为基准，下次保存会替换当前个人草稿。',
              ].join('\n\n'),
            ),
          ),
          actions: [
            DialogChoice(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('取消'),
            ),
            DialogChoice(
              onPressed: () => Navigator.pop(ctx, 1),
              child: const Text('采用服务器内容'),
            ),
            DialogChoice(
              primary: true,
              onPressed: () => Navigator.pop(ctx, 2),
              child: const Text('保留本机文字并重新核对'),
            ),
          ],
        ),
      );
      if (choice == null || !mounted) return;
      if (choice == 1) {
        title.text = fresh.title;
        content.text = fresh.content;
        summary.text = fresh.summary;
        dirty = false;
        paused = fresh.base != a.currentRevisionId;
        await notes.store(keyName, []);
      } else {
        if (fresh.raw['draft'] != null) {
          fresh.draft['base_revision_id'] = a.currentRevisionId;
        }
        dirty = true;
        paused = false;
        await notes.store(keyName, fields);
      }
      snap = fresh;
      meta = a.draftMeta;
      status = paused ? '基准已过期，请核对' : '已核对，请检查后保存';
    } catch (e) {
      fail(e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  /// 消费草稿后回读正式文章，不让迟到的防抖请求重新创建草稿。
  Future<void> submit() async {
    if (!writable) return;
    timer?.cancel();
    setState(() => busy = true);
    try {
      await flush();
      if (!mounted || paused || dirty || !writable) return;
      if (!await confirm(
        context,
        '提交共享文章修订？',
        '将更新「${title.text}」并消费当前个人草稿。${snap.extra.isEmpty ? "" : "\n以下草稿字段也会提交，请逐项核对。\n${snap.extra}"}',
        '提交修订',
      )) {
        return;
      }
      if (!mounted || paused || !writable) return;
      final result = await notes.api
          .updateApiV1DocumentsIdPatch(
            id,
            '1',
            change,
            draftId: meta?.id,
            draftVersion: meta?.version,
            textOnly: true,
          )
          .requiredData;
      final fresh = await EditSnapshot.read(notes, id);
      if (fresh.article.currentRevisionId != result.currentRevisionId ||
          fresh.article.draftMeta != null ||
          fresh.article.content != result.content ||
          fresh.article.title != result.title) {
        throw const FormatException();
      }
      await notes.store(keyName, []);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('已确认正式修订 R${fresh.article.revisionNumber}')),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      fail(e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  /// 关闭不消费服务器草稿，保留未确认输入。
  Future<void> leave() async {
    if (busy || !ready) return;
    setState(() => busy = true);
    timer?.cancel();
    try {
      await flush();
      if (!mounted) return;
      if (dirty) {
        await notes.store(keyName, fields);
        if (!mounted ||
            !await confirm(
              context,
              '保留本机输入？',
              '服务器尚未确认。下次用原账号打开此文章编辑器时可核对。',
              '保留并返回',
            )) {
          return;
        }
      }
      if (mounted) Navigator.pop(context, false);
    } catch (e) {
      fail(e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ios = Theme.of(context).platform == TargetPlatform.iOS;
    final compact =
        MediaQuery.sizeOf(context).width < 370 ||
        MediaQuery.textScalerOf(context).scale(16) > 20;
    final canSubmit = !busy && !paused && ready && writable;
    final actions = <Widget>[
      platformIcon(
        context,
        IconButton(
          tooltip: preview ? '编辑' : '预览',
          onPressed: !ready || denied || busy
              ? null
              : () => setState(() => preview = !preview),
          icon: Icon(preview ? Icons.edit : Icons.visibility_outlined),
        ),
        symbol: preview ? 'square.and.pencil' : 'eye',
      ),
      if (compact)
        platformIcon(
          context,
          IconButton(
            tooltip: '提交修订',
            onPressed: canSubmit ? submit : null,
            icon: const Icon(Icons.check_circle_outline),
          ),
          symbol: 'checkmark',
        )
      else
        ios
            ? IosGlassAction(
                label: '提交修订',
                width: 94,
                primary: true,
                onPressed: canSubmit ? submit : null,
              )
            : Padding(
                padding: const EdgeInsets.only(right: 12),
                child: FilledButton(
                  key: const Key('editor-submit'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(88, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onPressed: canSubmit ? submit : null,
                  child: const Text('提交修订'),
                ),
              ),
    ];
    final page = Scaffold(
      appBar: ios
          ? iosContentBar(context, '编辑文章', actions: actions, onBack: leave)
          : AppBar(
              title: const Text('编辑文章'),
              leading: BackButton(onPressed: leave),
              actions: actions,
            ),
      body: !ready
          ? const Center(child: CircularProgressIndicator.adaptive())
          : denied
          ? Center(child: Text(status))
          : SafeArea(
              child: Column(
                children: [
                  if (ios)
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 84),
                      child: IosSaveStatus(
                        message: checking ? '正在核对草稿…' : status,
                        paused: paused,
                        action: busy || !writable
                            ? null
                            : paused
                            ? review
                            : flush,
                      ),
                    )
                  else
                    ListTile(
                      title: Text(checking ? '正在核对草稿…' : status),
                      trailing: paused
                          ? TextButton(
                              onPressed: busy || !writable ? null : review,
                              child: const Text('核对版本'),
                            )
                          : OutlinedButton(
                              key: const Key('editor-save-draft'),
                              onPressed: busy || !writable || !dirty
                                  ? null
                                  : flush,
                              child: const Text('保存草稿'),
                            ),
                    ),
                  Expanded(
                    child: ListView(
                      keyboardDismissBehavior: ios
                          ? ScrollViewKeyboardDismissBehavior.onDrag
                          : ScrollViewKeyboardDismissBehavior.manual,
                      padding: const EdgeInsets.all(16),
                      children: preview
                          ? [
                              Text(
                                title.text,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall,
                              ),
                              ReadingBlocks(
                                doc: ReadingText(content.text),
                                notes: const [],
                                revision: '',
                                font: 16,
                                web: null,
                              ),
                            ]
                          : [
                              for (final pair in [
                                (title, '标题'),
                                (summary, '变更摘要'),
                                (content, 'Markdown 正文'),
                              ])
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: TextField(
                                    key: ValueKey(pair.$2),
                                    controller: pair.$1,
                                    readOnly: busy,
                                    onChanged: changed,
                                    minLines: pair.$1 == content ? 14 : 1,
                                    maxLines: pair.$1 == content ? null : 1,
                                    decoration: ios
                                        ? iosInputDecoration(
                                            context,
                                            label: pair.$2,
                                            hint: pair.$1 == summary
                                                ? '本次变更摘要（选填）'
                                                : null,
                                          )
                                        : InputDecoration(
                                            labelText: pair.$2,
                                            hintText: pair.$1 == summary
                                                ? '本次变更摘要（选填）'
                                                : null,
                                            floatingLabelBehavior:
                                                pair.$1 == summary
                                                ? FloatingLabelBehavior.always
                                                : null,
                                            alignLabelWithHint: true,
                                          ),
                                  ),
                                ),
                            ],
                    ),
                  ),
                ],
              ),
            ),
    );
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) leave();
      },
      child: ios ? IosEditorEdge(leave: leave, child: page) : page,
    );
  }
}
