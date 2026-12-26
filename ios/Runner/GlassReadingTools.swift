import Flutter
import UIKit

/// 每个操作独立使用 UIKit 按钮，保留系统按压动画及辅助功能。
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
  private let content: UIView

  init(frame: CGRect, options: [String: Any], channel: FlutterMethodChannel) {
    let diameter = options["diameter"] as? CGFloat
    let enabled = options["enabled"] as? Bool ?? true
    let primary = options["primary"] as? Bool == true
    let iconOnly = options["iconOnly"] as? Bool == true
    let plain = options["plain"] as? Bool == true
    let dark = options["dark"] as? Bool == true
    let rgb = options["color"] as? Int ?? 0x087963
    let tint = UIColor(
      red: CGFloat((rgb >> 16) & 255) / 255,
      green: CGFloat((rgb >> 8) & 255) / 255,
      blue: CGFloat(rgb & 255) / 255, alpha: 1)
    var style: UIButton.Configuration = plain ? .plain() : (primary ? .prominentGlass() : .glass())
    style.cornerStyle = .capsule
    let label = options["label"] as? String
    style.title = iconOnly ? nil : label
    if let symbol = options["symbol"] as? String {
      style.image = UIImage(systemName: symbol)
    }
    if let size = options["symbolSize"] as? CGFloat {
      style.preferredSymbolConfigurationForImage = .init(pointSize: size, weight: .regular)
    }
    style.imagePadding = 7
    style.contentInsets =
      iconOnly ? .zero : NSDirectionalEdgeInsets(top: 0, leading: 6, bottom: 0, trailing: 6)
    let foreground =
      iconOnly && !enabled
      ? UIColor.tertiaryLabel : (primary ? (dark ? UIColor.black : UIColor.white) : tint)
    style.baseForegroundColor = foreground
    style.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { source in
      var attributes = source
      attributes.foregroundColor = foreground
      return attributes
    }
    style.imageColorTransformer = UIConfigurationColorTransformer { _ in foreground }
    if primary { style.baseBackgroundColor = tint }
    let action = UIAction { _ in
      channel.invokeMethod("press", arguments: nil)
    }
    let button =
      diameter != nil
      ? CompactGlassButton(configuration: style, primaryAction: action)
      : UIButton(configuration: style, primaryAction: action)
    if let diameter {
      let container = UIView(frame: frame)
      container.addSubview(button)
      button.translatesAutoresizingMaskIntoConstraints = false
      NSLayoutConstraint.activate([
        button.widthAnchor.constraint(equalToConstant: diameter),
        button.heightAnchor.constraint(equalToConstant: diameter),
        button.centerXAnchor.constraint(equalTo: container.centerXAnchor),
        button.centerYAnchor.constraint(equalTo: container.centerYAnchor),
      ])
      content = container
    } else {
      button.frame = frame
      content = button
    }
    super.init()
    button.tintColor = tint
    button.overrideUserInterfaceStyle = dark ? .dark : .light
    button.isEnabled = enabled
    button.accessibilityIdentifier = options["identifier"] as? String
    button.accessibilityLabel = label
  }

  func view() -> UIView { content }
}

/// 让玻璃圆面外的留白也能接收触摸，边界由 44 pt 的父视图限定。
private final class CompactGlassButton: UIButton {
  override func point(inside point: CGPoint, with event: UIEvent?) -> Bool {
    guard let parent = superview else { return super.point(inside: point, with: event) }
    return parent.bounds.contains(convert(point, to: parent))
  }
}
