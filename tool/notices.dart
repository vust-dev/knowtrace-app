/// 由 Gradle 和 Xcode 在打包时调用。只读取本机已解析的依赖，不访问网络。
library;

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:yaml/yaml.dart';

/// 锁文件给出版本，实际包目录提供版权原文，文本池仅合并逐字相同的内容。
final _texts = <String, int>{};
final _items = <String, Map<String, dynamic>>{};

/// 无法确定授权关系时保留上游原文，避免推断多重许可的含义。
String identify(String text) {
  if (text.contains('Apache License') && text.contains('Version 2.0')) {
    return 'Apache-2.0';
  }
  if (text.contains('Permission is hereby granted, free of charge') &&
      text.contains('THE SOFTWARE IS PROVIDED')) {
    return 'MIT';
  }
  if (text.contains('Redistribution and use in source and binary forms')) {
    if (text.toLowerCase().contains('neither the name')) return 'BSD-3-Clause';
    if (text.contains('THIS SOFTWARE IS PROVIDED') &&
        !text.contains('endorse')) {
      return 'BSD-2-Clause';
    }
  }
  return '待核实';
}

/// 保持不同版本独立，对同一制品的多份声明取并集。
void add(
  String name,
  String version,
  String group,
  String? url,
  Iterable<String> texts, {
  String? license,
}) {
  final docs = texts.where((s) => s.trim().isNotEmpty).toList();
  final ids = docs.map(identify).where((id) => id != '待核实').toSet();
  final entry = _items.putIfAbsent(
    '$group:$name@$version',
    () => <String, dynamic>{
      'name': name,
      'version': version,
      'group': group,
      'url': url,
      'license': license ?? (ids.length == 1 ? ids.single : '待核实'),
      'texts': <int>[],
    },
  );
  for (final text in docs) {
    final index = _texts.putIfAbsent(text, () => _texts.length);
    if (!entry['texts'].contains(index)) entry['texts'].add(index);
  }
}

/// LICENSE 和 NOTICE 各自保留，附加声明不能被标准许可替代。
List<String> materials(Directory dir) {
  final files =
      dir
          .listSync()
          .whereType<File>()
          .where(
            (f) => RegExp(
              r'^(license|licence|copying|notice|copyright|authors)([._-].*)?$',
              caseSensitive: false,
            ).hasMatch(f.uri.pathSegments.last),
          )
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));
  return files.map((f) => f.readAsStringSync()).toList();
}

dynamic read(String path) => jsonDecode(File(path).readAsStringSync());

/// 从应用生产依赖遍历，过滤未在目标端注册的联邦插件与测试依赖。
void packages(String target, Map config, Directory sdk, String flutterVersion) {
  final lock = loadYaml(File('pubspec.lock').readAsStringSync())['packages'];
  final graph = {
    for (final p in read('.dart_tool/package_graph.json')['packages'])
      p['name']: p,
  };
  final roots = {
    for (final p in config['packages'])
      p['name']: Directory.fromUri(
        File('.dart_tool/package_config.json').absolute.uri
            .resolve(p['rootUri']),
      ),
  };
  final plugins = read('.flutter-plugins-dependencies')['plugins'];
  final selected = <String>{
    for (final p in plugins[target])
      if (p['dev_dependency'] != true) p['name'],
  };
  final seen = <String>{};
  void visit(String name) {
    if (!seen.add(name) ||
        name == 'sky_engine' ||
        name == 'flutter_web_plugins') {
      return;
    }
    final dir = roots[name]!;
    final spec = loadYaml(
      File.fromUri(dir.uri.resolve('pubspec.yaml')).readAsStringSync(),
    );
    final platforms = spec['flutter']?['plugin']?['platforms'];
    if (platforms != null &&
        !platforms.containsKey(target) &&
        !selected.contains(name)) {
      return;
    }
    final node = graph[name]!;
    if (name != 'knowtrace_app') {
      final fromSdk = lock[name]['source'] == 'sdk';
      final version = lock[name]['version'].toString();
      if (version != node['version']) {
        throw StateError('请重新执行 flutter pub get 核对 $name');
      }
      final docs = materials(dir);
      if (fromSdk && docs.isEmpty) {
        docs.add(File.fromUri(sdk.uri.resolve('LICENSE')).readAsStringSync());
      }
      add(
        name,
        fromSdk ? flutterVersion : version,
        fromSdk
            ? 'Flutter'
            : selected.contains(name)
            ? (target == 'ios' ? 'iOS' : 'Android')
            : 'Dart',
        fromSdk
            ? 'https://github.com/flutter/flutter'
            : spec['repository'] ??
                  spec['homepage'] ??
                  'https://pub.dev/packages/$name',
        docs,
      );
    }
    for (final dep in node['dependencies']) {
      // NetworkManager 仅由 connectivity_plus 的 Linux 实现使用。
      if (name == 'connectivity_plus' && dep == 'nm') continue;
      visit(dep);
    }
  }

  visit('knowtrace_app');
  // 即便 Dart 包仅由其他平台引入，原生注册表仍可能编入对应插件。
  selected.forEach(visit);
}

/// 使用随构建解析的 Maven 原文和许可元数据，保留同一库的附加声明。
void android(String file) {
  final apache = File('tool/licenses/Apache-2.0.txt').readAsStringSync();
  for (final module in read(file)) {
    final name = module['name'] as String;
    final labels = List<String>.from(module['labels']);
    final texts = List<String>.from(module['texts']);
    // listenablefuture 1.0 的授权继承自 guava-parent 26.0-android。
    if (name == 'com.google.guava:listenablefuture' &&
        module['version'] == '1.0' &&
        labels.isEmpty) {
      labels.add('Apache-2.0');
    }
    String? id;
    if (labels.length == 1 && RegExp(r'Apache.*2\.0').hasMatch(labels.single)) {
      id = 'Apache-2.0';
      if (!texts.any((t) => identify(t) == id)) texts.add(apache);
    } else if (labels.isNotEmpty) {
      id = labels.length == 1 ? labels.single : '待核实 · ${labels.join('、')}';
    }
    final url = module['url'] as String?;
    add(
      name,
      module['version'],
      'Android',
      url?.replaceFirst('http://', 'https://') ??
          'https://central.sonatype.com/artifact/${name.replaceAll(':', '/')}/${module['version']}',
      texts,
      license: id,
    );
  }
}

/// 本地 Swift 插件已随包清单收集，另补充 SwiftPM 锁定的远程依赖。
void swift(String checkout) {
  final pins = File(
    'ios/Runner.xcworkspace/xcshareddata/swiftpm/Package.resolved',
  );
  if (!pins.existsSync()) return;
  for (final p in read(pins.path)['pins']) {
    final name = p['identity'] as String;
    final source = Directory('$checkout/$name');
    add(
      name,
      p['state']['version'] ?? p['state']['revision'],
      'iOS',
      p['location'],
      source.existsSync() ? materials(source) : [],
    );
  }
}

/// 这些原文来自对应 npm 包，regenerator 采用脚本注明的 babel-helpers 许可。
/// 仅适用于核对过的 Mermaid 制品，换包时避免将旧版署名套到新版。
void bundledNotices(String js) {
  final hash = sha256
      .convert(utf8.encode(js.replaceAll('\r\n', '\n')))
      .toString();
  if (hash !=
      '9b5293fd4b93ee841010d1089147c585d2a29a7f9605070d2a0d8d3c32f90820') {
    add(
      'Mermaid 内嵌组件',
      '待核实',
      '资源',
      'https://github.com/mermaid-js/mermaid',
      [],
    );
    return;
  }
  String material(String file) =>
      File('tool/licenses/$file.txt').readAsStringSync();
  add('DOMPurify', '3.4.17', '资源', 'https://github.com/cure53/DOMPurify', [
    'Copyright (c) Cure53 and other contributors',
    material('dompurify-MPL'),
    material('Apache-2.0'),
  ], license: 'MPL-2.0 OR Apache-2.0');
  add('lodash-es', '4.18.1', '资源', 'https://github.com/lodash/lodash', [
    material('lodash-es'),
  ], license: 'MIT');
  add(
    'Cytoscape.js',
    '3.34.0',
    '资源',
    'https://github.com/cytoscape/cytoscape.js',
    [material('cytoscape')],
    license: 'MIT',
  );
  add(
    'regenerator-runtime',
    '内嵌版本待核实',
    '资源',
    'https://github.com/babel/babel/tree/main/packages/babel-helpers',
    [material('regenerator')],
    license: 'MIT',
  );
}

/// Linux SDK 保留原始大小写，部分 SDK 缓存将字体许可文件名转成了小写。
String materialIconsLicense(Directory sdk) {
  final fonts = sdk.uri.resolve('bin/cache/artifacts/material_fonts/');
  const name = 'MaterialIcons_LICENSE.txt';
  final original = File.fromUri(fonts.resolve(name));
  if (original.existsSync()) return original.readAsStringSync();
  final lowercase = File.fromUri(fonts.resolve(name.toLowerCase()));
  if (lowercase.existsSync()) return lowercase.readAsStringSync();
  throw FileSystemException('找不到 Material Icons 许可原文', original.path);
}

/// 资源版本取自随包文件，字体子集无独立发行版本。
void assets(Directory sdk) {
  final js = File('assets/mermaid/mermaid.min.js').readAsStringSync();
  final version = RegExp(
    r'version:"(\d+\.\d+\.\d+)"\},\w+=\w+\(\(\)=>\w+\.version,"getVersion"',
  ).firstMatch(js)?.group(1);
  final start = js.lastIndexOf('/*! Bundled license information:');
  add(
    'Mermaid',
    version ?? '待核实',
    '资源',
    'https://github.com/mermaid-js/mermaid',
    [
      File('assets/mermaid/LICENSE').readAsStringSync(),
      if (start >= 0) js.substring(start, js.indexOf('*/', start) + 2),
    ],
    license: 'MIT',
  );
  bundledNotices(js);
  add(
    'Noto Serif SC',
    '启动页字形子集',
    '资源',
    'https://fonts.google.com/noto/specimen/Noto+Serif+SC',
    [File('assets/launch/OFL.txt').readAsStringSync()],
    license: 'OFL-1.1',
  );
  add(
    'Material Icons',
    'Flutter SDK 配套',
    '资源',
    'https://github.com/google/material-design-icons',
    [materialIconsLicense(sdk)],
    license: 'CC-BY-4.0',
  );
}

/// 只有受版本控制且干净的构建才可以声称对应具体提交。
String? git(List<String> args) {
  try {
    // Windows Gradle 可能丢弃空字符串环境变量。保留宿主 Git 配置的顺序与空值。
    final env = Platform.environment;
    final count = int.tryParse(env['GIT_CONFIG_COUNT'] ?? '') ?? 0;
    final r = Process.runSync(
      'git',
      args,
      environment: {
        for (var i = 0; i < count; i++)
          if (env.containsKey('GIT_CONFIG_KEY_$i') &&
              !env.containsKey('GIT_CONFIG_VALUE_$i'))
            'GIT_CONFIG_VALUE_$i': '',
      },
    );
    if (r.exitCode != 0) stderr.writeln('无法核实源码状态：${r.stderr}');
    return r.exitCode == 0 ? r.stdout.toString().trim() : null;
  } on ProcessException catch (error) {
    stderr.writeln('Git 不可用：$error');
    return null;
  }
}

/// 五个参数依次为平台、输出路径、版本、构建号和原生依赖来源。
void main(List<String> args) {
  final [target, output, version, number, native] = args;
  final config = read('.dart_tool/package_config.json');
  final sdk = Directory.fromUri(Uri.parse(config['flutterRoot']));
  final flutterVersion = config['flutterVersion'] as String;
  packages(target, config, sdk, flutterVersion);
  add(
    'Dart',
    config['generatorVersion'],
    'Flutter',
    'https://github.com/dart-lang/sdk',
    [
      File.fromUri(sdk.uri.resolve('bin/cache/dart-sdk/LICENSE'))
          .readAsStringSync(),
    ],
  );
  assets(sdk);
  if (target == 'android') {
    android(native);
  } else if (target == 'ios') {
    swift(native);
  } else {
    throw ArgumentError(target);
  }
  final status = git(['status', '--porcelain']);
  final data = {
    'version': version,
    'number': number,
    'platform': target,
    'commit': git(['rev-parse', 'HEAD']),
    'dirty': status?.isNotEmpty,
    'items': _items.values.toList(),
    'texts': _texts.keys.toList(),
  };
  final out = File(output);
  out.parent.createSync(recursive: true);
  out.writeAsStringSync(jsonEncode(data));
  for (final item in _items.values) {
    if (item['texts'].isEmpty ||
        item['license'].contains('待核实') ||
        item['version'].contains('待核实')) {
      stderr.writeln('开源声明待核实 ${item['name']}');
    }
  }
}
