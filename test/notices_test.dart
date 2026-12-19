/// 固定 SDK 文件名差异的回归样例，防止只在 Linux 发布时发现声明缺失。
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../tool/notices.dart' as notices;

void main() {
  late Directory sdk;
  late Directory fonts;

  setUp(() {
    sdk = Directory.systemTemp.createTempSync('knowtrace-fonts-');
    fonts = Directory.fromUri(
      sdk.uri.resolve('bin/cache/artifacts/material_fonts/'),
    )..createSync(recursive: true);
  });

  tearDown(() => sdk.deleteSync(recursive: true));

  for (final name in [
    'MaterialIcons_LICENSE.txt',
    'materialicons_license.txt',
  ]) {
    test('保留 $name 的完整许可原文', () {
      const text = 'Material Icons\nCopyright\n';
      File.fromUri(fonts.uri.resolve(name)).writeAsStringSync(text);
      expect(notices.materialIconsLicense(sdk), text);
    });
  }

  test('缺少 Material Icons 许可时停止生成，不能使用其他字体的许可', () {
    File.fromUri(fonts.uri.resolve('Roboto_LICENSE.txt'))
        .writeAsStringSync('Roboto');
    expect(
      () => notices.materialIconsLicense(sdk),
      throwsA(isA<FileSystemException>()),
    );
  });

  test('当前 Flutter SDK 可以提供 Material Icons 许可', () {
    final config = notices.read('.dart_tool/package_config.json');
    final installed = Directory.fromUri(Uri.parse(config['flutterRoot']));
    expect(notices.materialIconsLicense(installed).trim(), isNotEmpty);
  });
}
