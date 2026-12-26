/// 多图阅读使用内存会话记录实际请求，测试不访问远程站点。
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/core/connection.dart';
import 'package:knowtrace_app/data/article_images.dart';
import 'package:knowtrace_app/features/reader/anchors.dart';
import 'package:knowtrace_app/features/reader/blocks.dart';
import 'package:knowtrace_app/features/reader/private_image.dart';

/// 生成与标准 Markdown 引用一致的演示路径。
String pictureId(int index) =>
    '$index'
    '1111111-1111-1111-1111-111111111111';

/// 以替代文字检查语义和连续图片的顺序。
String picture(int i) => '![示例$i](/api/v1/attachments/${pictureId(i)}/content)';

/// 支持首张返回错误，后续请求恢复正常。
class PictureClient extends SessionClient {
  PictureClient() : super(serviceUri('https://example.invalid/base'));
  final seen = <Uri>[];
  int status = 200;
  final data = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAQAAAAECAIAAAAmkwkpAAAACXBIWXMAAAABAAAAAQBPJcTWAAAAEElEQVR4nGNgYPiHhIjiAACNIw/hUmVovQAAAABJRU5ErkJggg==',
  );

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    seen.add(request.url);
    return http.StreamedResponse(
      Stream.value(Uint8List.fromList(data)),
      status,
      headers: {'content-type': 'image/png'},
    );
  }
}

/// 覆盖图文混排、嵌套表格、图片缺失及视口恢复。
void main() {
  testWidgets('保留 GIF 动画帧且不写入全局图片缓存', (tester) async {
    // 两帧黑白像素，每帧 50 毫秒。
    final animated = PrivateImage(
      base64Decode(
        'R0lGODlhAQABAIAAAAAAAP///yH5BAAFAAAALAAAAAABAAEAAAICRAEAIfkEAAUAAAAsAAAAAAEAAQAAAgJMAQA7',
      ),
      width: 640,
    );
    final stream = animated.resolve(ImageConfiguration.empty);
    var frames = 0;
    final listener = ImageStreamListener((image, _) {
      frames++;
      image.dispose();
    });
    stream.addListener(listener);
    try {
      for (var i = 0; i < 25 && frames < 2; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(frames, 2);
      expect(imageCache.containsKey(animated), isFalse);
    } finally {
      stream.removeListener(listener);
    }
  });

  test('行内、连续和表格图片不会改变文字偏移，外链和代码不加载', () {
    final text = ReadingText(
      '甲😀${picture(1)}${picture(2)}乙\n\n'
      '| 图 | 文字 |\n|---|---|\n| ${picture(3)} | 丙 |\n\n'
      '![外部](https://example.org/a.png)\n\n`${picture(4)}`',
      imageSizes: {
        pictureId(1): [1536, 1024],
        pictureId(3): [0, 10],
      },
    );
    expect(text.pictures.map((p) => p.id), [
      pictureId(1),
      pictureId(2),
      pictureId(3),
      null,
    ]);
    expect(text.pictures.first.alt, '示例1');
    expect(text.pictures.first.ratio, 1.5);
    expect(text.pictures[2].ratio, isNull);
    expect(text.pictures[1].offset, text.pictures.first.offset);
    expect(
      text.blocks
          .singleWhere((b) => b.rows != null)
          .rows!
          .last
          .first
          .images
          .single
          .index,
      2,
    );
    expect(compact(text.text), '甲😀乙图文字丙${picture(4)}');
    expect(
      text.selection(const TextSelection(baseOffset: 3, extentOffset: 4)),
      (quote: '乙', start: 2),
    );
  });

  for (final width in [360.0, 760.0]) {
    testWidgets('首屏按档位加载，快速滚动跳过远图并释放旧帧 $width', (tester) async {
      final client = PictureClient();
      final source = ArticleImages(client, 'one');
      final controller = ScrollController();
      addTearDown(client.close);
      addTearDown(controller.dispose);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 600);
      addTearDown(tester.view.reset);
      final doc = ReadingText(
        List.generate(6, picture).join('\n\n'),
        imageSizes: {
          for (var i = 0; i < 6; i++) pictureId(i): [1, 3],
        },
      );
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              controller: controller,
              child: ReadingBlocks(
                doc: doc,
                notes: const [],
                revision: 'snapshot',
                font: 16,
                web: null,
                images: source,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        client.seen.single.queryParameters['preview'],
        width < 640 ? '640' : '1080',
      );
      expect(client.seen.single.path, contains(pictureId(0)));
      final extent = controller.position.maxScrollExtent;
      controller.jumpTo(extent);
      await tester.pumpAndSettle();
      expect(client.seen, hasLength(2));
      expect(client.seen.last.path, contains(pictureId(5)));
      expect(controller.position.maxScrollExtent, extent);
      expect(find.byType(Image), findsOneWidget);
      expect(
        tester.widget<Image>(find.byType(Image)).image,
        isA<PrivateImage>(),
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('仅改变阅读栏宽度时按物理像素双向切档，同档不重发且远图不加载', (tester) async {
    final client = PictureClient();
    final source = ArticleImages(client, 'one');
    final width = ValueNotifier(320.0);
    addTearDown(client.close);
    addTearDown(width.dispose);
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = const Size(1600, 1200);
    addTearDown(tester.view.reset);

    // 复用同一棵阅读子树，模拟分栏拖动时只有父约束变化的情况。
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Align(
            child: ValueListenableBuilder<double>(
              valueListenable: width,
              builder: (_, value, child) =>
                  SizedBox(width: value, child: child),
              child: SingleChildScrollView(
                child: ReadingBlocks(
                  doc: ReadingText(
                    '${picture(0)}\n\n${picture(1)}',
                    imageSizes: {
                      pictureId(0): [1, 3],
                      pictureId(1): [1, 3],
                    },
                  ),
                  notes: const [],
                  revision: 'r',
                  font: 16,
                  web: null,
                  images: source,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(client.seen.single.queryParameters['preview'], '640');
    width.value = 321;
    await tester.pumpAndSettle();
    expect(client.seen.last.queryParameters['preview'], '1080');
    width.value = 496;
    await tester.pumpAndSettle();
    expect(client.seen, hasLength(2));
    width.value = 320;
    await tester.pumpAndSettle();
    expect(client.seen.map((uri) => uri.queryParameters['preview']), [
      '640',
      '1080',
      '640',
    ]);
    expect(client.seen.every((uri) => uri.path.contains(pictureId(0))), isTrue);
    expect(tester.takeException(), isNull);
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform 点击才获取原图，双击缩放，撤权隐藏并返回', (tester) async {
      final client = PictureClient();
      final source = ArticleImages(client, 'test');
      addTearDown(client.close);
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: platform),
          home: Scaffold(
            body: SingleChildScrollView(
              child: ReadingBlocks(
                doc: ReadingText(picture(0)),
                notes: const [],
                revision: 'r',
                font: 16,
                web: null,
                images: source,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      // 真正等到引擎解码出首帧再点按，避免只验证 Image 控件存在。
      for (var i = 0; i < 20; i++) {
        if (tester.widget<RawImage>(find.byType(RawImage)).image != null) break;
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 15)),
        );
        await tester.pump();
      }
      expect(client.seen.single.hasQuery, isTrue);
      await tester.tap(find.byType(Image));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      for (
        var i = 0;
        i < 20 && find.byType(CircularProgressIndicator).evaluate().isNotEmpty;
        i++
      ) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 15)),
        );
        await tester.pump();
      }
      expect(client.seen, hasLength(2));
      expect(client.seen.last.hasQuery, isFalse);
      expect(find.byKey(const Key('article-original')), findsOneWidget);
      final viewer = find.byType(InteractiveViewer);
      await tester.tap(viewer);
      await tester.pump(const Duration(milliseconds: 70));
      await tester.tap(viewer);
      await tester.pump();
      expect(
        tester
            .widget<InteractiveViewer>(viewer)
            .transformationController!
            .value
            .getMaxScaleOnAxis(),
        3,
      );
      source.revoke([pictureId(0)]);
      await tester.pumpAndSettle();
      expect(find.byType(Image), findsNothing);
      await tester.tap(find.byKey(const Key('image-close')));
      await tester.pumpAndSettle();
      expect(find.byType(ReadingBlocks), findsOneWidget);
      expect(find.byType(Image), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('缺少尺寸时仍按需请求；失效图片可单独重试', (tester) async {
    final client = PictureClient()..status = 404;
    final source = ArticleImages(client, 'one');
    addTearDown(client.close);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: ReadingBlocks(
              doc: ReadingText(picture(0)),
              notes: const [],
              revision: 's',
              font: 16,
              web: null,
              images: source,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(client.seen, hasLength(1));
    client.status = 200;
    await tester.tap(find.byKey(const Key('image-retry-0')));
    await tester.pumpAndSettle();
    expect(client.seen, hasLength(2));
    expect(find.byType(Image), findsOneWidget);
    source.revoke([pictureId(0)]);
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
