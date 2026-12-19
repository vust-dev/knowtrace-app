<p align="center">
  <img src="assets/brand.png" width="96" height="96" alt="知迹 · 折页成迹">
</p>

<h1 align="center">知迹 · KnowTrace App</h1>

<p align="center">
  <strong>让每一次思考都有迹可循。</strong>
</p>

<p align="center">
  自托管知识库 KnowTrace 的移动客户端，目前仅发布 Android 安装包（APK）。
</p>

<p align="center">
  <a href="#界面预览">界面预览</a> ·
  <a href="#开始使用">开始使用</a> ·
  <a href="#从源码构建">从源码构建</a> ·
  <a href="LICENSE">MIT 许可证</a>
</p>

在手机上读到一句值得推敲的话，选中原文就能写下个人批注。即使团队后来修改了文章，你仍可以从批注回到当时的修订，查看这句话原来的上下文。

## 主要功能

- **浏览与搜索**　切换工作空间和项目，按目录浏览、搜索当前项目，或从阅读历史回到上次读到的位置。
- **阅读与回溯**　阅读 Markdown 文章和表格，点按放大 Mermaid 图表，查看文章作者、产品版本与历史修订。
- **个人批注**　为选中的文字添加批注，或用「全文想法」记录对整篇文章的理解。个人记录不会改变共享正文。
- **协作编辑**　有编辑权限时，可以修改已有文章。编辑中的内容自动保存为个人草稿，提交修订后才会更新共享文章。
- **断网与同步**　连接中断时，已打开的文章仍可阅读。新批注先保存在本机，恢复连接后再同步。可在「我的」中查看待同步记录。

## 界面预览

### Android

|                              知识目录                               |                              文章阅读                              |                               个人批注                                |
| :-----------------------------------------------------------------: | :----------------------------------------------------------------: | :-------------------------------------------------------------------: |
| ![Android 项目切换与知识目录](docs/screenshots/android-library.png) | ![Android 文章信息与正文阅读](docs/screenshots/android-reader.png) | ![Android 个人批注与原文修订入口](docs/screenshots/android-notes.png) |

### iOS 界面预览

|                              知识目录                               |                               文章阅读                               |                                 个人批注                                  |
| :-----------------------------------------------------------------: | :------------------------------------------------------------------: | :-----------------------------------------------------------------------: |
| ![按项目浏览目录与文章](docs/screenshots/iphone-17-pro-library.png) | ![阅读正文与添加全文想法](docs/screenshots/iphone-17-pro-reader.png) | ![查看个人批注与对应的原文版本](docs/screenshots/iphone-17-pro-notes.png) |

#### iPhone Duo

<p align="center">
  <img src="docs/screenshots/iphone-duo-closed.png" width="31%" alt="iPhone Duo 合拢，外屏单栏阅读">
  <img src="docs/screenshots/iphone-duo-open.png" width="64%" alt="iPhone Duo 横向展开，目录与正文并排显示">
</p>

## 开始使用

你需要一个手机能够访问的 KnowTrace 服务地址，以及该服务上的用户账号。

1. 打开知迹，输入服务器地址，例如 `https://kb.example.com`。如果服务部署在子路径下，请保留路径，例如 `https://example.com/knowtrace`。
2. 点击「连接服务器」，使用该实例的用户名和密码登录。
3. 点击知识库顶部的工作空间和项目名称，选择要浏览的项目。点击右上角的搜索图标可以查找文章。
4. 打开文章，选中文字后点击「添加批注」。之后可以从底部「我的批注」回看记录，或通过「阅读历史」继续阅读。

可见的工作空间、项目和编辑入口取决于账号权限。个人批注、用户卡片和勋章等功能还取决于服务端版本与配置。

## 从源码构建

构建 Android 应用需要 [Flutter](https://flutter.dev/)、Android SDK 和 JDK。Flutter 版本由 [`.fvmrc`](.fvmrc) 固定，项目的自动构建使用 JDK 21。

在仓库根目录执行以下命令，检查开发环境并安装锁定的依赖。

```sh
flutter doctor
flutter pub get --enforce-lockfile
flutter devices
```

连接设备或启动模拟器后，执行 `flutter run`。有多个设备时，使用 `flutter run -d <设备ID>` 指定目标。

| 任务                | 命令                                 |
| ------------------- | ------------------------------------ |
| 静态分析            | `flutter analyze --no-pub`           |
| 运行测试            | `flutter test --no-pub`              |
| 构建 Android 调试包 | `flutter build apk --debug --no-pub` |

Android 调试包位于 `build/app/outputs/flutter-apk/app-debug.apk`。

仓库已包含[固定的 OpenAPI 契约](api/openapi.lock.json)和[生成的 Dart 客户端](lib/api/generated/)，日常构建无需连接服务端或重新生成客户端。

## 开源许可

知迹移动客户端采用 [MIT 许可证](LICENSE)。第三方组件、字体和其他资源遵循各自的许可。可在应用内打开「关于知迹 → 开源软件声明」，离线查看组件版本、许可原文和致谢信息。
