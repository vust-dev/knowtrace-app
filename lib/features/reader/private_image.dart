/// 私有图片只在当前组件树解码，不写入 Flutter 全局 ImageCache。
library;

import 'dart:async';
import 'dart:collection';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// 每次解析均来自已验证的字节，保留框架的动画帧调度。
class PrivateImage extends ImageProvider<PrivateImage> {
  const PrivateImage(this.bytes, {this.width});

  final Uint8List bytes;
  final int? width;

  @override
  Future<PrivateImage> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  /// 直接绑定当前图片流，避免在账号失效后命中解码缓存。
  @override
  void resolveStreamForKey(
    ImageConfiguration configuration,
    ImageStream stream,
    PrivateImage key,
    ImageErrorListener handleError,
  ) {
    if (stream.completer != null) return;
    stream.setCompleter(
      MultiFrameImageStreamCompleter(codec: _codec(), scale: 1),
    );
  }

  /// 预览即使收到原件也按显示档位缩小。超大原图设置独立的解码保护。
  Future<ui.Codec> _codec() async {
    final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
    final codec = await ui.instantiateImageCodecWithSize(
      buffer,
      getTargetSize: (w, h) {
        final preview = width;
        final scale = preview == null
            ? math.min(
                1.0,
                math.min(8192 / math.max(w, h), math.sqrt(16777216 / (w * h))),
              )
            : math.min(1.0, math.min(preview / w, 2 * preview / h));
        return ui.TargetImageSize(
          width: math.max(1, (w * scale).round()),
          height: math.max(1, (h * scale).round()),
        );
      },
    );
    return _LimitedCodec(codec);
  }
}

/// 动画与静态图片共享两个解码名额，已销毁的排队帧不再进入引擎。
class _LimitedCodec implements ui.Codec {
  _LimitedCodec(this.inner);
  final ui.Codec inner;
  static final _queue = Queue<Completer<void>>();
  static int _active = 0;
  bool _disposed = false;

  @override
  int get frameCount => inner.frameCount;
  @override
  int get repetitionCount => inner.repetitionCount;

  @override
  Future<ui.FrameInfo> getNextFrame() async {
    if (_active == 2) {
      final ready = Completer<void>();
      _queue.add(ready);
      await ready.future;
    } else {
      _active++;
    }
    try {
      if (_disposed) throw StateError('图片已释放');
      return await inner.getNextFrame();
    } finally {
      if (_queue.isEmpty) {
        _active--;
      } else {
        _queue.removeFirst().complete();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    inner.dispose();
  }
}
