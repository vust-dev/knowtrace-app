import Flutter
import UIKit

/// 仅在系统具备原生玻璃标签栏时注册，旧系统继续由 Flutter 绘制。
@available(iOS 26.0, *)
final class GlassTabBarFactory: NSObject, FlutterPlatformViewFactory {
  private let messenger: FlutterBinaryMessenger

  /// 按引擎注册能力查询，预览与未注册的引擎可安全回退。
  init(registrar: FlutterPluginRegistrar) {
    messenger = registrar.messenger()
    super.init()
    let capability = FlutterMethodChannel(name: "knowtrace/tabs", binaryMessenger: messenger)
    capability.setMethodCallHandler { call, result in
      guard call.method == "available" else { return result(FlutterMethodNotImplemented) }
      result(true)
    }
    registrar.register(self, withId: "knowtrace/tabs")
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }

  /// 每个视图用独立通道，避免路由切换时事件发往旧页面。
  func create(withFrame frame: CGRect, viewIdentifier id: Int64, arguments args: Any?)
    -> FlutterPlatformView
  {
    let channel = FlutterMethodChannel(name: "knowtrace/tabs/\(id)", binaryMessenger: messenger)
    return GlassTabBar(frame: frame, channel: channel, options: args as? [String: Any] ?? [:])
  }
}

/// 让 UIKit 负责折射、选中动画和辅助功能，页面状态始终来自 Flutter。
@available(iOS 26.0, *)
private final class GlassTabBar: NSObject, FlutterPlatformView, UITabBarDelegate {
  private let bar: UITabBar
  private let channel: FlutterMethodChannel

  init(frame: CGRect, channel: FlutterMethodChannel, options: [String: Any]) {
    self.channel = channel
    bar = UITabBar(frame: frame)
    super.init()
    // iPad 默认把标签居中聚集，让四个入口均分 Flutter 提供的可用宽度。
    if UIDevice.current.userInterfaceIdiom == .pad { bar.itemPositioning = .fill }
    let symbols = [
      "navigation-library": "books.vertical",
      "navigation-annotations": "square.and.pencil",
      "navigation-history": "clock.arrow.circlepath",
      "navigation-profile": "person",
    ]
    let labels = options["labels"] as? [String] ?? []
    let keys = options["keys"] as? [String] ?? []
    bar.items = zip(labels, keys).enumerated().map { index, pair in
      let item = UITabBarItem(
        title: pair.0, image: UIImage(systemName: symbols[pair.1] ?? "circle"), tag: index)
      item.accessibilityIdentifier = pair.1
      item.accessibilityLabel = pair.0
      return item
    }
    bar.delegate = self
    apply(options)
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "update", let options = call.arguments as? [String: Any] else {
        return result(FlutterMethodNotImplemented)
      }
      self?.apply(options)
      result(nil)
    }
  }

  deinit { channel.setMethodCallHandler(nil) }

  /// 同步应用内明暗偏好和品牌色，系统仍可按辅助功能设置调整材质。
  private func apply(_ options: [String: Any]) {
    bar.overrideUserInterfaceStyle = options["dark"] as? Bool == true ? .dark : .light
    if let rgb = options["color"] as? Int {
      bar.tintColor = UIColor(
        red: CGFloat((rgb >> 16) & 255) / 255,
        green: CGFloat((rgb >> 8) & 255) / 255,
        blue: CGFloat(rgb & 255) / 255, alpha: 1)
    }
    if let index = options["index"] as? Int, let items = bar.items,
      items.indices.contains(index), bar.selectedItem !== items[index]
    {
      bar.selectedItem = items[index]
    }
  }

  func view() -> UIView { bar }

  /// 用户点按才回传，外部快捷入口切换不会产生重复事件。
  func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {
    channel.invokeMethod("select", arguments: item.tag)
  }
}
