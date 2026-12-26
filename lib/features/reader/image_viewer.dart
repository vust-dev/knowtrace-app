/// 全屏查看用当前预览衔接原件首帧，不把原件写入私有预览缓存。
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../data/article_images.dart';
import 'private_image.dart';

/// 原图只在用户点击后请求，返回时释放网络和缩放状态。
class ImageViewer extends StatefulWidget {
  const ImageViewer({
    super.key,
    required this.source,
    required this.id,
    required this.preview,
    required this.alt,
  });
  final ArticleImages source;
  final String id, alt;
  final PrivateImage preview;

  @override
  State<ImageViewer> createState() => _ImageViewerState();
}

/// 双击以手指落点为中心缩放，拖动和双指缩放沿用平台手势。
class _ImageViewerState extends State<ImageViewer> {
  final _transform = TransformationController();
  late final StreamSubscription<String?> _revocation;
  ImageLease? _lease;
  PrivateImage? _original;
  bool _failed = false, _revoked = false;
  Offset _focus = Offset.zero;

  @override
  void initState() {
    super.initState();
    _revocation = widget.source.invalidated.listen((id) {
      if (id == null || id == widget.id) _hide();
    });
    widget.source.client.link.addListener(_check);
    _load();
  }

  /// 重连后须先回到原文重新验证来源，不直接恢复旧图。
  void _check() {
    if (!widget.source.client.link.available) _hide();
  }

  /// 权限失效时禁止继续显示作为过渡的预览。
  void _hide() {
    if (!mounted || _revoked) return;
    _lease?.release();
    _lease = null;
    setState(() {
      _original = null;
      _revoked = true;
    });
  }

  /// 不带预览参数；单张加载失败可以保留已获授权的预览并重试。
  Future<void> _load() async {
    _lease?.release();
    _lease = null;
    setState(() {
      _failed = false;
      _original = null;
    });
    try {
      final lease = widget.source.load(widget.id);
      _lease = lease;
      final bytes = await lease.bytes;
      if (!mounted || lease != _lease || bytes == null || _revoked) return;
      setState(() => _original = PrivateImage(bytes));
    } catch (_) {
      if (mounted && !_revoked) setState(() => _failed = true);
    }
  }

  /// 以当前视口坐标为锚点，二次双击回到适屏比例。
  void _zoom() {
    _transform.value = _transform.value.getMaxScaleOnAxis() > 1.01
        ? Matrix4.identity()
        : (Matrix4.identity()
            ..translateByDouble(-2 * _focus.dx, -2 * _focus.dy, 0, 1)
            ..scaleByDouble(3, 3, 1, 1));
  }

  @override
  void dispose() {
    widget.source.client.link.removeListener(_check);
    _lease?.release();
    _revocation.cancel();
    _transform.dispose();
    super.dispose();
  }

  /// 原件失败及等待期间均保留同一缩放矩阵。
  Widget _placeholder({required bool failed}) => Stack(
    fit: StackFit.expand,
    children: [
      Image(
        image: widget.preview,
        fit: BoxFit.contain,
        semanticLabel: widget.alt,
        errorBuilder: (_, _, _) => const SizedBox.shrink(),
      ),
      Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: failed
              ? FilledButton.tonalIcon(
                  key: const Key('original-retry'),
                  onPressed: _load,
                  icon: const Icon(Icons.refresh),
                  label: const Text('原图加载失败 · 重试'),
                )
              : const CircularProgressIndicator.adaptive(
                  semanticsLabel: '正在加载原图',
                ),
        ),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final original = _original;
    return Scaffold(
      key: const Key('article-image-viewer'),
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (_revoked)
              const Center(
                child: Text(
                  '图片已不可用，请返回文章',
                  style: TextStyle(color: Colors.white),
                ),
              )
            else
              GestureDetector(
                onDoubleTapDown: (d) => _focus = d.localPosition,
                onDoubleTap: _zoom,
                child: InteractiveViewer(
                  transformationController: _transform,
                  maxScale: 16,
                  child: original == null
                      ? _placeholder(failed: _failed)
                      : Image(
                          key: const Key('article-original'),
                          image: original,
                          fit: BoxFit.contain,
                          semanticLabel: widget.alt,
                          frameBuilder: (_, child, frame, _) => frame == null
                              ? _placeholder(failed: false)
                              : child,
                          errorBuilder: (_, _, _) => _placeholder(failed: true),
                        ),
                ),
              ),
            Positioned(
              top: 8,
              left: 8,
              child: IconButton.filled(
                key: const Key('image-close'),
                tooltip: '关闭',
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black54,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.maybePop(context),
                icon: const Icon(Icons.close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
