/// 在独立路由内查询当前项目，返回时目录和宽屏阅读区保留原状态。
part of 'library_page.dart';

/// 查询模型不写入首页的工作空间、文章选择或滚动位置。
class _ProjectSearch extends StatefulWidget {
  const _ProjectSearch({
    required this.repo,
    required this.projectId,
    required this.projectName,
    required this.link,
  });
  final LibraryRepository repo;
  final String projectId, projectName;
  final ServerLink link;

  @override
  State<_ProjectSearch> createState() => _ProjectSearchState();
}

class _ProjectSearchState extends State<_ProjectSearch> {
  final input = TextEditingController();
  final focus = FocusNode();
  late final model = LibraryModel(widget.repo);

  @override
  void initState() {
    super.initState();
    widget.link.addListener(reconnect);
  }

  @override
  void dispose() {
    widget.link.removeListener(reconnect);
    input.dispose();
    focus.dispose();
    model.dispose();
    super.dispose();
  }

  /// 连接恢复时只重试仍与输入一致的失败查询。
  void reconnect() {
    if (widget.link.value == LinkState.restored &&
        model.error != null &&
        !model.loading) {
      submit(input.text);
    }
  }

  /// 输入变化后不再展示或追加上一关键词的结果。
  void changed(String text) {
    if (text.trim() != model.query && model.query.isNotEmpty) {
      model.clearSearch();
    }
  }

  void clear() {
    input.clear();
    model.clearSearch();
    focus.requestFocus();
  }

  /// 保持原先按键盘搜索键提交的行为。
  void submit(String text) {
    if (text.trim().isEmpty) return clear();
    model.load(projectId: widget.projectId, filter: text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ios = theme.platform == TargetPlatform.iOS;
    const hint = '搜索当前项目的知识';
    final field = ios
        ? CupertinoSearchTextField(
            key: const Key('library-search'),
            autofocus: true,
            focusNode: focus,
            controller: input,
            placeholder: hint,
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: const Icon(Icons.cancel_rounded),
            onSuffixTap: clear,
            borderRadius: BorderRadius.circular(36),
            padding: const EdgeInsetsDirectional.fromSTEB(6, 12, 8, 12),
            onSubmitted: submit,
            onChanged: changed,
          )
        : TextField(
            key: const Key('library-search'),
            autofocus: true,
            focusNode: focus,
            controller: input,
            textInputAction: TextInputAction.search,
            onSubmitted: submit,
            onChanged: changed,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: theme.colorScheme.surfaceContainer,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(40),
              ),
              prefixIcon: const Icon(Icons.search),
              suffixIcon: ValueListenableBuilder(
                valueListenable: input,
                builder: (_, value, _) => value.text.isEmpty
                    ? const SizedBox.shrink()
                    : IconButton(
                        tooltip: '清空搜索',
                        onPressed: clear,
                        icon: const Icon(Icons.clear),
                      ),
              ),
            ),
          );
    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 8, 6, 4),
                  child: Row(
                    children: [
                      Expanded(child: field),
                      platformText(
                        context,
                        TextButton(
                          key: const Key('library-cancel-search'),
                          onPressed: () => Navigator.pop(context),
                          child: const Text('取消'),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListenableBuilder(
                    listenable: model,
                    builder: (context, _) => ListView(
                      key: ValueKey(model.query),
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 12,
                          ),
                          child: Text(
                            '项目 · ${widget.projectName}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelLarge,
                          ),
                        ),
                        for (final row in model.rows)
                          ListTile(
                            key: ValueKey(row.id),
                            leading: const ContentIcon(ContentKind.article),
                            title: Text(row.title),
                            onTap: () => Navigator.pop(context, row.id),
                          ),
                        if (model.loading)
                          const LinearProgressIndicator()
                        else if (model.error != null)
                          platformText(
                            context,
                            TextButton(
                              onPressed: () => submit(input.text),
                              child: Text('${model.error} · 重试'),
                            ),
                          )
                        else if (model.query.isNotEmpty && model.rows.isEmpty)
                          const ListTile(title: Text('没有找到匹配的文章'))
                        else if (model.more)
                          platformText(
                            context,
                            TextButton(
                              onPressed: () => model.load(
                                projectId: widget.projectId,
                                filter: model.query,
                                append: true,
                              ),
                              child: const Text('加载更多'),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
