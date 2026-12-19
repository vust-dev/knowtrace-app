/// iPhone 和 iPad 共用的目录外观，数据、查询和滚动内容仍由首页提供。
library;

import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoSliverRefreshControl;
import 'package:material_ui/material_ui.dart';

import '../../core/server_link.dart';
import 'ios_page_header.dart';

/// 标题随目录收起，底部留白随宿主标签栏变化，避免重复计算安全区。
class IosLibrary extends StatelessWidget {
  const IosLibrary({
    super.key,
    required this.searchAction,
    required this.link,
    required this.workspace,
    required this.project,
    required this.switchProject,
    required this.refresh,
    required this.children,
  });

  final Widget searchAction;
  final ServerLink link;
  final String? workspace, project;
  final VoidCallback switchProject;
  final Future<void> Function() refresh;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Material(
      color: colors.surface,
      child: SafeArea(
        top: false,
        bottom: false,
        child: CustomScrollView(
          key: const PageStorageKey('ios-library-scroll'),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: IosPageHeader(
                title: '知迹',
                searchAction: searchAction,
                link: link,
                top: MediaQuery.paddingOf(context).top,
              ),
            ),
            CupertinoSliverRefreshControl(onRefresh: refresh),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, bottom + 16),
              sliver: SliverList.list(
                children: [
                  Material(
                    color: colors.primary.withValues(alpha: .08),
                    borderRadius: BorderRadius.circular(20),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      key: const Key('project-switch'),
                      onTap: switchProject,
                      title: Text(
                        '工作空间  ·  ${workspace ?? "请选择"}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.primary,
                        ),
                      ),
                      subtitle: Text(
                        project == null ? '选择项目' : '项目  ·  $project',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.onSurface,
                        ),
                      ),
                      trailing: Icon(
                        Icons.unfold_more_rounded,
                        color: colors.primary,
                      ),
                    ),
                  ),
                  ...children,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
