/// 正文配图在布局后判断视口，离开预加载区域即释放请求和解码帧。
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../data/article_images.dart';
import 'anchors.dart';
import 'private_image.dart';

/// 只给视口附近的站内附件请求预览。表格还需核对横向裁剪。
class ArticleImage extends StatefulWidget {
  const ArticleImage({
    super.key,
    required this.figure,
    required this.source,
    required this.allowed,
    this.onOpen,
  });
  final ReadingImage figure;
  final ArticleImages source;
  final bool allowed;
  final ValueChanged<PrivateImage>? onOpen;

  @override
  State<ArticleImage> createState() => _ArticleImageState();
}

/// 同一修订中的每个引用独立维护占位和失败状态。
class _ArticleImageState extends State<ArticleImage> {
  ScrollableState? _vertical, _horizontal;
  final _positions = <ScrollPosition>[];
  StreamSubscription<String?>? _revocation;
  ImageLease? _lease;
  PrivateImage? _image;
  int? _width;
  bool _failed = false, _queued = false, _visible = false;
  double _density = 1;
  bool _current = true;

  @override
  void initState() {
    super.initState();
    _subscribe();
  }

  /// 拒绝访问时立即清除已有预览，即使是其他引用触发的鉴权失败。
  void _subscribe() {
    _revocation = widget.source.invalidated.listen((id) {
      if (mounted && (id == null || id == widget.figure.id)) {
        setState(() {
          final width = _width;
          _reset();
          _width = width;
          _failed = true;
        });
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _detach();
    _density = MediaQuery.devicePixelRatioOf(context);
    _current = ModalRoute.isCurrentOf(context) ?? true;
    _vertical = Scrollable.maybeOf(context, axis: Axis.vertical);
    _horizontal = Scrollable.maybeOf(context, axis: Axis.horizontal);
    for (final state in [_vertical, _horizontal].nonNulls) {
      _positions.add(state.position);
      state.position.addListener(_schedule);
    }
    _schedule();
  }

  @override
  void didUpdateWidget(ArticleImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.source != widget.source) {
      _revocation?.cancel();
      _subscribe();
    }
    if (oldWidget.source != widget.source ||
        oldWidget.figure.id != widget.figure.id ||
        oldWidget.allowed != widget.allowed) {
      _reset();
    }
    _schedule();
  }

  /// 每帧只读取一次最终布局，恢复阅读位置时不会先请求文章开头的图片。
  void _schedule() {
    if (_queued) return;
    _queued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _queued = false;
      if (mounted) _measure();
    });
  }

  /// 纵向使用阅读区域而非屏幕高度，平板分栏与嵌套表格共用此判断。
  void _measure() {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize || !box.attached) return;
    bool intersects(double margin) {
      for (final ancestor in [_vertical, _horizontal].nonNulls) {
        final view = ancestor.context.findRenderObject() as RenderBox;
        final rect = box.localToGlobal(Offset.zero, ancestor: view) & box.size;
        if (!rect.overlaps((Offset.zero & view.size).inflate(margin))) {
          return false;
        }
      }
      return true;
    }

    final near = widget.allowed && intersects(240);
    if (!near || !_current && _image == null) {
      if (_width != null || _lease != null) setState(_reset);
      return;
    }
    final width = box.size.width * _density <= 640 ? 640 : 1080;
    final visible = intersects(0);
    if (_visible != visible) {
      _lease?.visible = visible;
      setState(() => _visible = visible);
    }
    if (width == _width || !_current) return;
    setState(_reset);
    _width = width;
    unawaited(_load());
  }

  /// 异步回调只更新原始租约，忽略快速滚动或切换修订后的旧结果。
  Future<void> _load() async {
    final width = _width;
    if (width == null || !widget.allowed) return;
    ImageLease? lease;
    try {
      lease = widget.source.load(
        widget.figure.id!,
        width: width,
        visible: _visible,
      );
      _lease = lease;
      final bytes = await lease.bytes;
      if (!mounted || _lease != lease || bytes == null) return;
      setState(() => _image = PrivateImage(bytes, width: width));
    } catch (_) {
      if (mounted && _lease == lease) setState(() => _failed = true);
    }
  }

  /// 释放当前消费者，其他可见位置的相同附件继续传输。
  void _reset() {
    _lease?.release();
    _lease = null;
    _width = null;
    _image = null;
    _failed = false;
  }

  /// 重试前丢弃可能损坏的响应，避免重复命中旧验证器。
  void _retry() {
    if (_width == null || !widget.allowed) return;
    widget.source.forget(widget.figure.id!, _width!);
    setState(_reset);
    _schedule();
  }

  /// 旋转或重建滚动面时解绑原控制器。
  void _detach() {
    for (final p in _positions) {
      p.removeListener(_schedule);
    }
    _positions.clear();
  }

  @override
  void dispose() {
    _detach();
    _revocation?.cancel();
    _reset();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final image = _image;
    final alt = widget.figure.alt.isEmpty ? '文章配图' : widget.figure.alt;
    Widget fallback() => Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: TextButton.icon(
          key: ValueKey('image-retry-${widget.figure.index}'),
          onPressed: widget.allowed ? _retry : null,
          icon: const Icon(Icons.broken_image_outlined),
          label: Text(widget.allowed ? '图片加载失败 · 重试' : '连接恢复后加载图片'),
        ),
      ),
    );
    final picture = Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: ColoredBox(
          color: colors.surfaceContainerLow,
          child: AspectRatio(
            aspectRatio: (widget.figure.ratio ?? 16 / 9).clamp(0.08, 12.0),
            child: !widget.allowed || _failed
                ? fallback()
                : image == null
                ? Center(
                    child: Icon(Icons.image_outlined, color: colors.outline),
                  )
                : TickerMode(
                    enabled: _visible && _current,
                    child: Image(
                      image: image,
                      fit: BoxFit.contain,
                      semanticLabel: alt,
                      errorBuilder: (_, _, _) => fallback(),
                      frameBuilder: (_, child, frame, _) =>
                          frame == null || widget.onOpen == null
                          ? child
                          : Semantics(
                              button: true,
                              hint: '查看原图',
                              child: GestureDetector(
                                onTap: () => widget.onOpen!(image),
                                child: child,
                              ),
                            ),
                    ),
                  ),
          ),
        ),
      ),
    );
    // 分栏宽度可以只改变布局约束，不触发组件更新或滚动。等本帧布局结束再选档。
    return NotificationListener<SizeChangedLayoutNotification>(
      onNotification: (_) {
        _schedule();
        return false;
      },
      child: SizeChangedLayoutNotifier(child: picture),
    );
  }
}
