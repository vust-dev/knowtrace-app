/// 正文附件的会话级调度与私有预览缓存。原件只交给当前查看器。
library;

import 'dart:async';
import 'dart:typed_data';

import '../api/generated/api.dart' show ApiException;
import '../core/connection.dart';

/// 仅接受服务端生成的规范附件 ID，禁止正文拼接其他 API 路径。
final attachmentId = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
);

typedef _Key = ({String id, int? width});
typedef _Entry = ({String etag, Uint8List bytes});

/// 同一图片多处引用共享网络任务，最后一处离开后才取消。
class ImageLease {
  ImageLease._(this._job, this._release, this.visible);
  final _Job _job;
  final void Function(ImageLease) _release;
  bool visible;
  Future<Uint8List?> get bytes => _job.result.future;

  /// 调用方释放后仍需忽略迟到的共享结果。
  void release() => _release(this);
}

/// 排队期间按照当前可见性选择任务，原图由用户主动请求，优先级最高。
class _Job {
  _Job(this.key, this.request);
  final _Key key;
  final AttachmentRequest request;
  final leases = <ImageLease>{};
  final result = Completer<Uint8List?>();
  bool running = false;
  int get priority => key.width == null
      ? 2
      : leases.any((l) => l.visible)
      ? 1
      : 0;
}

/// 每个实例仅归属于指定基础地址和不可变账号的一次登录，不使用全局缓存。
class ArticleImages {
  ArticleImages(
    this.client,
    this.accountId, {
    this.capacity = 32 * 1024 * 1024,
  }) {
    client.onSessionEnd = close;
  }

  final SessionClient client;
  final String accountId;
  final int capacity;
  final _cache = <_Key, _Entry>{};
  final _jobs = <_Key, _Job>{};
  final _invalidated = StreamController<String?>.broadcast();
  Stream<String?> get invalidated => _invalidated.stream;
  int _size = 0, _running = 0;
  bool _closed = false;

  /// 从已确认的基础路径构造地址，原图与两档预览分别合并。
  ImageLease load(String id, {int? width, bool visible = true}) {
    if (!attachmentId.hasMatch(id) ||
        width != null && width != 640 && width != 1080) {
      throw ArgumentError('无效的附件或档位');
    }
    if (_closed || client.blocked || !client.link.available) {
      throw StateError('无法验证图片权限');
    }
    final key = (id: id, width: width);
    final job = _jobs.putIfAbsent(key, () {
      final url = Uri.parse('${client.base}/api/v1/attachments/$id/content');
      return _Job(
        key,
        AttachmentRequest(
          width == null
              ? url
              : url.replace(queryParameters: {'preview': '$width'}),
        ),
      );
    });
    final lease = ImageLease._(job, _release, visible);
    job.leases.add(lease);
    scheduleMicrotask(_pump);
    return lease;
  }

  /// 已结束的任务不能影响同键的新请求。
  void _release(ImageLease lease) {
    final job = lease._job;
    job.leases.remove(lease);
    if (job.leases.isEmpty && _jobs[job.key] == job) _cancel(job);
  }

  /// 取消时立即解绑，后续即使网络成功返回也不能写回缓存。
  void _cancel(_Job job) {
    _jobs.remove(job.key);
    job.request.cancel();
    job.result.complete(null);
  }

  /// 仅在有并发名额时开始网络传输。
  void _pump() {
    while (_running < 3) {
      _Job? next;
      for (final job in _jobs.values) {
        if (!job.running && (next == null || job.priority > next.priority)) {
          next = job;
        }
      }
      if (next == null) return;
      next.running = true;
      _running++;
      unawaited(_run(next));
    }
  }

  /// 缓存命中也必须先向当前会话的服务端重新验证。
  Future<void> _run(_Job job) async {
    final key = job.key;
    try {
      final old = _cache[key];
      if (old != null) job.request.headers['If-None-Match'] = old.etag;
      final response = await client.send(job.request);
      if (job.request.cancelled) return;
      final code = response.statusCode;
      if (code != 200 && code != 304) {
        if (code == 403 || code == 404) {
          _invalidate(key.id, except: job);
        }
        throw ApiException(code, '');
      }
      final data = await response.stream.first;
      if (job.request.cancelled) return;
      if (code == 304 &&
          (old == null || response.headers['etag'] != old.etag)) {
        _remove(key);
        throw const FormatException('预览验证结果不匹配');
      }
      if (code == 200 &&
          (data.isEmpty ||
              !(response.headers['content-type'] ?? '').startsWith('image/'))) {
        throw const FormatException('附件不是图片');
      }
      final bytes = code == 304
          ? old!.bytes
          : data is Uint8List
          ? data
          : Uint8List.fromList(data);
      final etag = response.headers['etag'];
      final policy = response.headers['cache-control']?.toLowerCase() ?? '';
      _remove(key);
      if (key.width != null &&
          etag != null &&
          etag.isNotEmpty &&
          policy.contains('private') &&
          !policy.contains('no-store') &&
          bytes.length <= capacity) {
        while (_size + bytes.length > capacity) {
          _remove(_cache.keys.first);
        }
        _cache[key] = (etag: etag, bytes: bytes);
        _size += bytes.length;
      }
      job.result.complete(bytes);
    } catch (e, stack) {
      if (!job.result.isCompleted) job.result.completeError(e, stack);
    } finally {
      if (_jobs[key] == job) _jobs.remove(key);
      _running--;
      _pump();
    }
  }

  /// 损坏的响应不能在下次重试时通过 304 重复返回。
  void forget(String id, int width) => _remove((id: id, width: width));

  /// 同步维护实际压缩字节总数。
  void _remove(_Key key) {
    _size -= _cache.remove(key)?.bytes.length ?? 0;
  }

  /// 撤权时同时清理两个档位、原图任务和正在展示的内容。
  void _invalidate(String id, {_Job? except}) {
    for (final key in _cache.keys.where((k) => k.id == id).toList()) {
      _remove(key);
    }
    for (final job in _jobs.values.toList()) {
      if (job.key.id == id && job != except) _cancel(job);
    }
    _invalidated.add(id);
  }

  /// 文章或项目不可见时一并撤销该阅读面所有图片。
  void revoke(Iterable<String> ids) {
    if (_closed) return;
    for (final id in ids.toSet()) {
      _invalidate(id);
    }
  }

  /// 登录失效、退出及更换服务都不能复用旧内容。
  void close() {
    if (_closed) return;
    _closed = true;
    for (final job in _jobs.values.toList()) {
      _cancel(job);
    }
    _cache.clear();
    _size = 0;
    _invalidated.add(null);
    _invalidated.close();
  }
}
