/// 固定生成器并在临时目录生成，避免将平台换行或额外模板写入应用。
library;

import 'dart:io';
import 'dart:convert';

import 'package:crypto/crypto.dart';

const generator = <String, String>{
  'version': '7.22.0',
  'name': 'dart',
  'pubName': 'knowtrace_api',
  'hideGenerationTimestamp': 'true',
  'jarSha256':
      '3f1e6ce5c6ad4f15242c6170ab43aad4bad771622617eeece4a7d4f72ffaf329',
};

/// 仅在显式生成时下载工具，校验通过后才运行。
Future<void> generate(File spec, {bool check = false}) async {
  final jar = File(
    Platform.environment['OPENAPI_JAR'] ?? 'build/generator.jar',
  );
  if (!jar.existsSync()) {
    jar.parent.createSync(recursive: true);
    final v = generator['version'];
    final client = HttpClient();
    try {
      final res = await (await client.getUrl(
        Uri.parse(
          'https://repo.maven.apache.org/maven2/org/openapitools/openapi-generator-cli/$v/openapi-generator-cli-$v.jar',
        ),
      )).close();
      if (res.statusCode != 200) throw StateError('生成器下载失败');
      await res.pipe(jar.openWrite());
    } finally {
      client.close();
    }
  }
  if (sha256.convert(jar.readAsBytesSync()).toString() !=
      generator['jarSha256']) {
    throw StateError('生成器摘要错误');
  }
  final tmp = Directory.systemTemp.createTempSync('kt_api');
  try {
    final run = await Process.run('java', [
      '-Dfile.encoding=UTF-8',
      '-jar',
      jar.absolute.path,
      'generate',
      '-g',
      generator['name']!,
      '-i',
      spec.absolute.path,
      '-o',
      tmp.path,
      '--additional-properties',
      'pubName=${generator["pubName"]},hideGenerationTimestamp=${generator["hideGenerationTimestamp"]}',
    ]);
    if (run.exitCode != 0) throw StateError(run.stderr.toString());
    final src = Directory('${tmp.path}/lib');
    final dest = Directory('lib/api/generated');
    final files = <String, String>{};
    for (final f in src.listSync(recursive: true).whereType<File>()) {
      final name = f.path.substring(src.path.length + 1).replaceAll('\\', '/');
      files[name] = f.readAsStringSync().replaceAll('\r\n', '\n');
    }
    if (!files.containsKey('api.dart')) throw StateError('未生成入口');
    if (dest.existsSync()) {
      for (final f in dest.listSync(recursive: true).whereType<File>()) {
        final name = f.path
            .substring(dest.path.length + 1)
            .replaceAll('\\', '/');
        if (!files.containsKey(name)) {
          if (check ||
              !name.endsWith('.dart') ||
              !f.readAsStringSync().contains('AUTO-GENERATED FILE')) {
            throw StateError('多余文件 $name');
          }
          f.deleteSync();
        }
      }
    }
    for (final e in files.entries) {
      final f = File('${dest.path}/${e.key}');
      if (check) {
        if (!f.existsSync() ||
            f.readAsStringSync().replaceAll('\r\n', '\n') != e.value) {
          throw StateError('生成内容不一致 ${e.key}');
        }
      } else {
        f.parent.createSync(recursive: true);
        f.writeAsStringSync(e.value);
      }
    }
    stdout.writeln('已核对 ${files.length} 个客户端文件');
  } finally {
    tmp.deleteSync(recursive: true);
  }
}

/// 校验已冻结副本，--check 不修改生成目录。
Future<void> main(List<String> args) async {
  final spec = File('api/openapi.json');
  final lock = jsonDecode(File('api/openapi.lock.json').readAsStringSync());
  if (lock['sha256'] != sha256.convert(spec.readAsBytesSync()).toString() ||
      jsonEncode(lock['generator']) != jsonEncode(generator)) {
    throw StateError('契约或生成参数与锁文件不一致');
  }
  await generate(spec, check: args.contains('--check'));
}
