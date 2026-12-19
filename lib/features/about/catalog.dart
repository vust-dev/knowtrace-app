/// 只读取随安装包交付的构建信息和声明。页面不需要登录会话。
library;

import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const projectUrl = 'https://github.com/vust-dev/knowtrace-app';

/// 借助清单中的名称关联用途，升级依赖时不重复维护版本和授权。
const thanks = {
  'flutter': '让手机和平板上的阅读、编辑和批注保持一致。',
  'markdown': '把 Markdown 文字排成标题、列表和表格。',
  'Mermaid': '把文章中的图表代码绘制成流程图和时序图。',
  'sqflite': '在本机保存阅读记录和等待同步的批注。',
  'flutter_secure_storage': '借助系统安全存储保护登录会话。',
  'Noto Serif SC': '为启动页的「知迹」与短句提供宋体字形。',
};

/// 同名组件按版本和平台保留，详情直接引用原始声明。
class Component {
  const Component(
    this.name,
    this.version,
    this.group,
    this.license,
    this.url,
    this.texts,
  );
  final String name, version, group, license;
  final String? url;
  final List<String> texts;
  String get displayName => name == 'flutter' ? 'Flutter' : name;
  String? get purpose => thanks[name];
  bool matches(String query) {
    final alias =
        const {
          'OFL-1.1': 'SIL Open Font License',
          'Apache-2.0': 'Apache License 2.0',
          'BSD-3-Clause': 'BSD 3-Clause',
          'BSD-2-Clause': 'BSD 2-Clause',
          'CC-BY-4.0': 'Creative Commons Attribution 4.0',
        }[license] ??
        '';
    final extra = license.contains('MPL-2.0')
        ? 'Mozilla Public License 2.0 Apache License 2.0'
        : '';
    return '$name $license $alias $extra'.toLowerCase().contains(
      query.trim().toLowerCase(),
    );
  }
}

/// 从同一构建读取版本、源码基准和平台组件，避免将未提交内容等同于仓库提交。
class Catalog {
  Catalog.fromJson(Map<String, dynamic> data)
    : version = data['version'],
      number = data['number'],
      commit = data['commit'],
      dirty = data['dirty'] {
    final pool = List<String>.from(data['texts']);
    for (final row in data['items']) {
      items.add(
        Component(
          row['name'],
          row['version'],
          row['group'],
          row['license'],
          row['url'],
          [for (final index in row['texts']) pool[index]],
        ),
      );
    }
    items.sort((a, b) {
      final order = compareAsciiLowerCaseNatural(a.name, b.name);
      return order == 0 ? compareNatural(a.version, b.version) : order;
    });
  }
  final String version, number;
  final String? commit;
  final bool? dirty;
  final items = <Component>[];
  bool get exact => dirty == false && commit != null;
  String get source => exact ? '$projectUrl/tree/$commit' : projectUrl;
  String get sourceNote => exact
      ? '提交 ${commit!.substring(0, 7)}'
      : dirty == true
      ? '本地构建含未提交改动，仅提供项目仓库'
      : '无法定位当前提交，仅提供项目仓库';

  /// Flutter 在 Gradle 合并资源和 Xcode 嵌入框架时收到同名文件。
  static Future<Catalog> load() async => Catalog.fromJson(
    jsonDecode(await rootBundle.loadString('knowtrace.json')),
  );

  /// 按完整署名组合汇总。不同组合不拆分，避免错配作者和附加条款。
  static Future<List<Component>> registry() async {
    final groups = <String, List<String>>{};
    await for (final entry in LicenseRegistry.licenses) {
      final text = entry is LicenseEntryWithLineBreaks
          ? entry.text
          : entry.paragraphs.map((e) => e.text).join('\n\n');
      final names = entry.packages.join('、');
      (groups[names.isEmpty ? '未标注组件' : names] ??= []).add(text);
    }
    final result = [
      for (final entry in groups.entries)
        Component(
          entry.key,
          '${entry.value.length} 份声明',
          'Flutter',
          '许可见原文',
          null,
          entry.value,
        ),
    ];
    result.sort((a, b) => compareAsciiLowerCaseNatural(a.name, b.name));
    return result;
  }
}
