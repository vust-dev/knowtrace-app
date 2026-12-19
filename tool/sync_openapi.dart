/// 用法：dart run tool/sync_openapi.dart 契约URL [已审查的摘要] [服务端提交]
library;

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

import 'generate_api.dart' show generate, generator;

/// 只对对象排序，数组中的定义顺序保持不变。
Object? canonical(Object? value) {
  if (value is List) return value.map(canonical).toList();
  if (value is Map<String, dynamic>) {
    return {
      for (final k in value.keys.toList()..sort()) k: canonical(value[k]),
    };
  }
  return value;
}

/// 首次调用保留候选文件，用户核对差异并给出摘要后才替换。
Future<void> main(List<String> args) async {
  if (args.isEmpty) throw ArgumentError('需要指定 OpenAPI URL');
  final response = await http
      .get(Uri.parse(args.first))
      .timeout(const Duration(seconds: 30));
  if (response.statusCode != 200) {
    throw StateError('HTTP ${response.statusCode}');
  }
  final data = jsonDecode(utf8.decode(response.bodyBytes));
  if (data['paths']['/api/v1/capabilities'] == null) {
    throw FormatException('缺少服务探测');
  }
  final bytes = utf8.encode('${jsonEncode(canonical(data))}\n');
  final digest = sha256.convert(bytes).toString();
  final file = File('build/openapi.candidate.json');
  file.parent.createSync(recursive: true);
  file.writeAsBytesSync(bytes);
  stdout.writeln('候选文件 build/openapi.candidate.json SHA-256 $digest');
  if (args.length < 2) return;
  if (args[1] != digest) throw StateError('摘要已变更，请重新审查');
  await generate(file);
  Directory('api').createSync();
  file.copySync('api/openapi.json');
  final lock = {
    'source': 'backend/openapi.json',
    'commit': args.length > 2 ? args[2] : null,
    'infoVersion': data['info']['version'],
    'openapi': data['openapi'],
    'sha256': digest,
    'configVersion': 1,
    'generator': generator,
  };
  File(
    'api/openapi.lock.json',
  ).writeAsStringSync('${const JsonEncoder.withIndent("  ").convert(lock)}\n');
}
