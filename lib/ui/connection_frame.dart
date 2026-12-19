/// 常驻状态条位于根导航器上方，路由和弹窗切换时始终保留当前页面。
library;

import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:material_ui/material_ui.dart';

import 'ios/ios_actions.dart';

import '../core/server_link.dart';

/// 登录成功才绑定会话。登录前的探测和其他服务器的请求不影响当前状态。
class ConnectionFrame extends StatefulWidget {
  const ConnectionFrame({super.key, required this.child});
  final Widget child;
  static void attach(BuildContext context, ServerLink? link) {
    context.findAncestorStateOfType<_FrameState>()?.bind(link);
  }

  /// 仅当前会话的首页可接管状态栏，旧路由的延迟通知不影响新会话。
  static void showInHeader(BuildContext context, ServerLink link, bool show) {
    final frame = context.findAncestorStateOfType<_FrameState>();
    if (frame == null || frame.link != link || frame.inHeader == show) return;
    frame.setHeader(show);
  }

  @override
  State<ConnectionFrame> createState() => _FrameState();
}

/// 只改变顶部预留空间，不更换 Navigator 或覆盖阅读选区。
class _FrameState extends State<ConnectionFrame> {
  ServerLink? link;
  bool inHeader = false;
  void setHeader(bool show) => setState(() => inHeader = show);

  void bind(ServerLink? next) {
    link?.removeListener(update);
    if (link != next) inHeader = false;
    link = next;
    link?.addListener(update);
    update();
  }

  void update() => setState(() {});
  @override
  void dispose() {
    link?.removeListener(update);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = link?.value ?? LinkState.online;
    final visible = !inHeader && state != LinkState.online;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = Theme.of(context).colorScheme;
    final (bg, fg, icon) = switch (state) {
      LinkState.restored => (
        colors.primaryContainer,
        colors.onPrimaryContainer,
        Icons.cloud_done_outlined,
      ),
      LinkState.certificate => (
        colors.errorContainer,
        colors.onErrorContainer,
        Icons.gpp_bad_outlined,
      ),
      _ => (
        Color(dark ? 0xff533512 : 0xffffedd1),
        Color(dark ? 0xffffdfac : 0xff854400),
        state == LinkState.offline
            ? Icons.wifi_off_rounded
            : Icons.cloud_off_outlined,
      ),
    };
    return Column(
      children: [
        if (visible)
          Material(
            key: const Key('connection-banner'),
            color: bg,
            child: SafeArea(
              bottom: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        if (state == LinkState.checking)
                          SizedBox.square(
                            dimension: 18,
                            child:
                                Theme.of(context).platform == TargetPlatform.iOS
                                ? cu.CupertinoActivityIndicator(
                                    radius: 9,
                                    color: fg,
                                  )
                                : CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: fg,
                                  ),
                          )
                        else
                          Icon(icon, color: fg, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Semantics(
                            liveRegion: true,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Text(
                                state.label,
                                style: TextStyle(
                                  color: fg,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (!state.available && state != LinkState.checking)
                          platformText(
                            context,
                            TextButton(
                              key: const Key('connection-retry'),
                              onPressed: link!.check,
                              style: TextButton.styleFrom(foregroundColor: fg),
                              child: const Text('重试'),
                            ),
                            color: fg,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        Expanded(
          key: const Key('session-navigation'),
          child: MediaQuery.removePadding(
            context: context,
            removeTop: visible,
            child: widget.child,
          ),
        ),
      ],
    );
  }
}
