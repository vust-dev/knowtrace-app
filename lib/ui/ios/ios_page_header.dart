/// 首页和个人中心共享的单行折叠标题。
library;

import 'package:material_ui/material_ui.dart';

import '../shared/library_title.dart';
import '../../core/server_link.dart';

/// 首页随滚动折叠品牌与操作，其他页面沿用纯文字标题。
class IosPageHeader extends SliverPersistentHeaderDelegate {
  IosPageHeader({
    required this.title,
    required this.top,
    this.searchAction,
    this.link,
    this.background,
  });
  final String title;
  final Color? background;

  final Widget? searchAction;
  final ServerLink? link;
  final double top;

  @override
  double get minExtent => top + 50;
  @override
  double get maxExtent => top + 72;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final progress = (1 - shrinkOffset / (maxExtent - minExtent)).clamp(
      0.0,
      1.0,
    );
    final size = 28 + 10 * progress;
    final colors = Theme.of(context).colorScheme;
    return ColoredBox(
      color: background ?? colors.surface,
      child: SizedBox.expand(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, top, 8, 0),
          child: Row(
            children: [
              if (link case final server?)
                Expanded(
                  child: LibraryTitle(
                    link: server,
                    logoSize: size,
                    fontSize: 20 + 10 * progress,
                  ),
                )
              else
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        title,
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontSize: 20 + 10 * progress,
                          fontWeight: FontWeight.bold,
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
              ?searchAction,
            ],
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(IosPageHeader oldDelegate) =>
      top != oldDelegate.top ||
      searchAction != oldDelegate.searchAction ||
      link != oldDelegate.link ||
      title != oldDelegate.title ||
      background != oldDelegate.background;
}
