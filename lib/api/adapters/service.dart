/// 对生成的接口统一施加会话和非空响应约束。
library;

import '../generated/api.dart';
import '../../core/connection.dart';
import '../../data/article_images.dart';

/// 空响应不能被解释为成功或空列表。
extension RequiredResponse<T extends Object> on Future<T?> {
  Future<T> get requiredData async =>
      await this ?? (throw const FormatException('缺少响应'));
}

/// 一个实例只绑定一个服务器，登录后才允许进入业务页面。
class Service {
  Service(this.client)
    : api = DefaultApi(
        ApiClient(basePath: client.base.toString())..client = client,
      );
  final SessionClient client;
  final DefaultApi api;
  late ServerCapabilities capabilities;
  late Account account;
  ArticleImages? _images;

  /// 只在阅读带图片的文章时创建缓存，账号变化时销毁旧请求和内容。
  ArticleImages get images {
    if (_images?.accountId != account.id) {
      _images?.close();
      _images = ArticleImages(client, account.id);
    }
    return _images!;
  }

  /// 先确认协议版本，再发送账号资料。
  Future<void> probe() async {
    capabilities = await api.getCapabilities().requiredData;
    if (capabilities.apiVersion != 'v1') throw UnsupportedError('api');
  }

  /// 用同一 Cookie 回读身份，防止登录响应成功但会话不可用。
  Future<void> login(String user, String password) async {
    final logged = await api
        .loginApiV1AuthLoginPost(
          '1',
          Credentials(username: user, password: password),
        )
        .requiredData;
    await restore(logged.id);
  }

  /// 只恢复原不可变账号的会话。
  Future<void> restore(String id) async {
    if (client.cookie == null) throw ApiException(401, '');
    final current = await api.profileApiV1AuthMeGet().requiredData;
    if (current.id != id) {
      client.expire();
      client.close();
      throw ApiException(401, '');
    }
    account = current;
  }
}
