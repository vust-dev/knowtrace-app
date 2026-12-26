# Changelog

本文记录知迹移动端（KnowTrace App）各版本中值得关注的变化。

日志格式遵循 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)，版本号遵循[语义化版本规范（Semantic Versioning）](https://semver.org/lang/zh-CN/)。

## [Unreleased]

### Added

- **文章配图**　阅读文章和历史修订时，附近的配图会按需加载预览。调整窗口或分栏宽度后，预览清晰度会自动适配。点按可查看原图，支持双击缩放、双指缩放和拖动。图片加载失败时可单独重试。[#1](https://github.com/vust-dev/knowtrace-app/issues/1)

### Changed

- iOS「我的批注」页的翻页按钮更小，与底部导航之间留出更多间距。点击范围保持不变，无法翻页时箭头显示为灰色。

## [0.1.0](https://github.com/vust-dev/knowtrace-app/releases/tag/v0.1.0) - 2026-12-20

知迹 Android 首版支持在手机和平板上访问自托管的 KnowTrace 知识库。

### Added

- **知识库浏览与检索**　按工作空间、项目和多级目录浏览文章，查看最近更新，支持项目内全文搜索。
- **文章阅读**　支持 Markdown、表格和 Mermaid 图表。可从阅读历史回到上次读到的位置。
- **版本追溯**　查看文章的历次修订、变更摘要和适用的产品版本，回看任一修订的完整正文。
- **个人批注**　为选中文字或整篇文章记录仅自己可见的想法，跨项目管理批注，回溯批注时的原文。支持离线记录和跨端同步。
- **协作编辑**　有编辑权限的成员可修改已有文章，跨设备续写个人草稿，填写变更摘要并提交新修订。
