import Flutter
import UIKit

/// 每个操作独立使用 UIKit 玻璃按钮，保留系统按压动画及辅助功能。
@available(iOS 26.0, *)
final class GlassReadingToolsFactory: NSObject, FlutterPlatformViewFactory {
  private let messenger: FlutterBinaryMessenger

  init(messenger: FlutterBinaryMessenger) {
    self.messenger = messenger
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }

  /// 同时存在多个阅读页面时，按平台视图编号隔离点击事件。
  func create(withFrame frame: CGRect, viewIdentifier id: Int64, arguments args: Any?)
    -> FlutterPlatformView
  {
    let channel = FlutterMethodChannel(
      name: "knowtrace/reading-tools/\(id)", binaryMessenger: messenger)
    return GlassReadingButton(
      frame: frame, options: args as? [String: Any] ?? [:], channel: channel)
  }
}

/// 使用系统符号、可访问名称和启用状态呈现导航或编辑操作。
@available(iOS 26.0, *)
private final class GlassReadingButton: NSObject, FlutterPlatformView {
  private let button: UIButton

  init(frame: CGRect, options: [String: Any], channel: FlutterMethodChannel) {
    let primary = options["primary"] as? Bool == true
    let dark = options["dark"] as? Bool == true
    let rgb = options["color"] as? Int ?? 0x087963
    let tint = UIColor(
      red: CGFloat((rgb >> 16) & 255) / 255,
      green: CGFloat((rgb >> 8) & 255) / 255,
      blue: CGFloat(rgb & 255) / 255, alpha: 1)
    var style: UIButton.Configuration = primary ? .prominentGlass() : .glass()
    style.cornerStyle = .capsule
    let label = options["label"] as? String
    style.title = options["iconOnly"] as? Bool == true ? nil : label
    if let symbol = options["symbol"] as? String {
      style.image = UIImage(systemName: symbol)
    }
    style.imagePadding = 7
    style.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 6, bottom: 0, trailing: 6)
    let foreground = primary ? (dark ? UIColor.black : UIColor.white) : tint
    style.baseForegroundColor = foreground
    style.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { source in
      var attributes = source
      attributes.foregroundColor = foreground
      return attributes
    }
    style.imageColorTransformer = UIConfigurationColorTransformer { _ in foreground }
    if primary { style.baseBackgroundColor = tint }
    button = UIButton(
      configuration: style,
      primaryAction: UIAction { _ in
        channel.invokeMethod("press", arguments: nil)
      })
    super.init()
    button.frame = frame
    button.tintColor = tint
    button.overrideUserInterfaceStyle = dark ? .dark : .light
    button.isEnabled = options["enabled"] as? Bool ?? true
    button.accessibilityIdentifier = options["identifier"] as? String
    button.accessibilityLabel = label
  }

  func view() -> UIView { button }
}
