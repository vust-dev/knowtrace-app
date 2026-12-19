/// iOS 登录和连接共用分组表单，输入状态由会话入口持有。
library;

import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:material_ui/material_ui.dart';

/// 根据当前连接阶段切换字段，键盘弹出时允许整体滚动。
class IosAuthForm extends StatelessWidget {
  const IosAuthForm({
    super.key,
    required this.address,
    required this.user,
    required this.password,
    required this.busy,
    required this.error,
    required this.submit,
    required this.changeServer,
    required this.about,
  });

  final TextEditingController address, user, password;
  final bool busy;
  final String? error;
  final VoidCallback submit, about;
  final VoidCallback? changeServer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final login = changeServer != null;

    /// 仅用户名使用下一项，地址和密码由键盘直接提交。
    Widget field(
      String key,
      String label,
      IconData icon,
      TextEditingController controller,
    ) {
      final secret = controller == password;
      final next = controller == user;
      return cu.CupertinoTextField(
        key: Key(key),
        controller: controller,
        enabled: !busy,
        placeholder: label,
        decoration: null,
        padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 12),
        prefix: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Icon(icon, size: 21, color: colors.primary),
        ),
        style: TextStyle(color: colors.onSurface, fontSize: 17),
        cursorColor: colors.primary,
        obscureText: secret,
        enableSuggestions: false,
        autocorrect: false,
        keyboardType: login ? TextInputType.text : TextInputType.url,
        textInputAction: next ? TextInputAction.next : TextInputAction.done,
        onSubmitted: next || busy ? null : (_) => submit(),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 410),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(13),
                        child: Image.asset(
                          'assets/brand.png',
                          width: 52,
                          height: 52,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '知迹 KnowTrace',
                            maxLines: 1,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 36),
                  if (login)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
                      child: Text(
                        address.text,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.onSurface.withValues(alpha: .065),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        if (!login)
                          field(
                            'server-url',
                            '服务器地址',
                            Icons.dns_outlined,
                            address,
                          )
                        else ...[
                          field('username', '用户名', Icons.person_outline, user),
                          const Divider(height: 1, indent: 48),
                          field('password', '密码', Icons.lock_outline, password),
                        ],
                      ],
                    ),
                  ),
                  if (error != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                      child: Semantics(
                        liveRegion: true,
                        child: Text(
                          error!,
                          style: TextStyle(color: colors.error),
                        ),
                      ),
                    ),
                  const SizedBox(height: 22),
                  cu.CupertinoButton(
                    key: const Key('auth-submit'),
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(40),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    onPressed: busy ? null : submit,
                    child: Text(
                      busy
                          ? '正在验证…'
                          : login
                          ? '登录'
                          : '连接服务器',
                      style: TextStyle(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (login)
                    cu.CupertinoButton(
                      key: const Key('auth-change-server'),
                      onPressed: busy ? null : changeServer,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(
                        '更换服务器并清除信任设置',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: colors.primary, fontSize: 15),
                      ),
                    ),
                  cu.CupertinoButton(
                    key: const Key('auth-about'),
                    onPressed: about,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      '关于知迹',
                      style: TextStyle(
                        color: colors.onSurfaceVariant,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
