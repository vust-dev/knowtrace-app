import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {

}

#if compiler(>=6.4)
  /// 只在系统提供铰链或垂直栏时接入。普通 iPhone 和 iPad 保持原有根控制器。
  @available(iOS 27.1, *)
  @MainActor
  final class DuoNavigation: NSObject, UITabBarControllerDelegate {
    private let channel: FlutterMethodChannel
    private weak var flutter: UIViewController?
    private weak var window: UIWindow?
    private weak var barLayer: DuoBarLayer?
    private var tabs: DuoTabs?
    private var pages: [UINavigationController] = []
    private var lastEdge = ""
    private var partial = false
    private var lastPartial = false
    private var lastDivision: CGFloat = 0

    init(registrar: FlutterPluginRegistrar) {
      channel = FlutterMethodChannel(name: "knowtrace/duo", binaryMessenger: registrar.messenger())
      super.init()
      channel.setMethodCallHandler { [self] call, result in
        switch call.method {
        case "attach":
          if let controller = registrar.viewController, let window = controller.view.window {
            observe(controller, window)
          }
          result(tabs != nil ? state : nil)
        case "sync":
          if let args = call.arguments as? [String: Any] { sync(args) }
          result(nil)
        default: result(FlutterMethodNotImplemented)
        }
      }
    }

    /// 初次在内屏竖向启动时，系统可能没有垂直栏，仍需监听后续开合。
    private func observe(_ controller: UIViewController, _ window: UIWindow) {
      guard self.window !== window else { return }
      self.window = window
      flutter = controller
      window.addInteraction(
        UIHingeInteraction { [weak self] _, update in
          guard let self, let hinge = update.hinge else { return }
          partial = hinge.status == .partiallyOpen
          DispatchQueue.main.async { [weak self] in self?.install() }
        })
      if window.traitCollection.verticalBarEdge != .unspecified { install() }
    }

    /// 用系统容器排列栏位，正文继续交由原有 Flutter 页面渲染。
    private func install() {
      guard tabs == nil else {
        publish()
        return
      }
      guard let window, let flutter, window.rootViewController === flutter else { return }
      let root = DuoTabs()
      tabs = root
      root.delegate = self
      root.mode = .tabBar
      pages = ["books.vertical", "clock.arrow.circlepath", "square.and.pencil", "person"].map {
        symbol in
        let page = UINavigationController(rootViewController: UIViewController())
        page.view.backgroundColor = .clear
        page.topViewController?.view.backgroundColor = .clear
        page.setNavigationBarHidden(true, animated: false)
        page.tabBarItem = UITabBarItem(title: nil, image: UIImage(systemName: symbol), tag: 0)
        return page
      }
      root.setViewControllers(pages, animated: false)
      root.setTabBarHidden(true, animated: false)
      root.layoutChanged = { [weak self] in self?.publish() }
      // Flutter 必须保持原有的窗口和渲染生命周期，系统容器仅承载栏位。
      let layer = DuoBarLayer(frame: flutter.view.bounds)
      barLayer = layer
      layer.autoresizingMask = [.flexibleWidth, .flexibleHeight]
      flutter.addChild(root)
      flutter.view.addSubview(layer)
      root.view.frame = layer.bounds
      root.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
      root.view.backgroundColor = .clear
      layer.addSubview(root.view)
      root.didMove(toParent: flutter)
      publish()
    }

    private var edge: String {
      switch window?.traitCollection.verticalBarEdge {
      case .leading: return "leading"
      case .trailing: return "trailing"
      default: return "horizontal"
      }
    }
    /// 系统折线使用窗口坐标，不能按扣除侧栏后的剩余宽度居中。
    private var division: CGFloat {
      guard partial, let window else { return 0 }
      return window.reservedRegions(kind: .division).first {
        $0.isActive && $0.frame.height > $0.frame.width
      }?.frame.midX ?? window.bounds.midX
    }
    private var state: [String: Any] { ["edge": edge, "partial": partial, "division": division] }

    /// 只回传发生变化的系统布局，避免旋转过程中反复重建 Flutter 页面。
    private func publish() {
      guard lastEdge != edge || lastPartial != partial || lastDivision != division else { return }
      lastEdge = edge
      lastPartial = partial
      lastDivision = division
      channel.invokeMethod("layout", arguments: state)
    }

    /// 只有 Flutter 确认选择之后才切换内容，避免重复处理点击。
    func tabBarController(
      _ tabBarController: UITabBarController, shouldSelect viewController: UIViewController
    ) -> Bool {
      if let index = pages.firstIndex(where: { $0 === viewController }) {
        channel.invokeMethod("select", arguments: index)
      }
      return false
    }

    /// 系统负责垂直排列、空间不足时的收纳和安全区变化。
    private func sync(_ args: [String: Any]) {
      guard let tabs, let index = args["index"] as? Int, pages.indices.contains(index) else {
        return
      }
      let visible = args["visible"] as? Bool == true
      let dark = args["dark"] as? Bool == true
      tabs.overrideUserInterfaceStyle = dark ? .dark : .light
      tabs.view.tintColor =
        dark
        ? UIColor(red: 0.46, green: 0.84, blue: 0.73, alpha: 1)
        : UIColor(red: 0.031, green: 0.475, blue: 0.388, alpha: 1)
      if let labels = args["labels"] as? [String], let keys = args["keys"] as? [String] {
        for i in pages.indices where labels.indices.contains(i) && keys.indices.contains(i) {
          pages[i].tabBarItem.title = labels[i]
          pages[i].tabBarItem.accessibilityIdentifier = keys[i]
        }
      }
      if tabs.selectedIndex != index {
        tabs.selectedIndex = index
      }
      barLayer?.isHidden = !visible
      tabs.setTabBarHidden(!visible, animated: false)
      let nav = pages[index]
      let tools = visible ? args["tools"] as? [String] ?? [] : []
      let item = nav.topViewController?.navigationItem
      let symbols = [
        "返回": "chevron.backward", "个人批注": "text.bubble", "全文想法": "plus.bubble",
        "编辑文章": "square.and.pencil", "历史修订": "clock.arrow.circlepath",
      ]
      func action(_ label: String) -> UIBarButtonItem {
        let button = UIBarButtonItem(
          primaryAction: UIAction(
            title: label, image: UIImage(systemName: symbols[label] ?? "ellipsis")
          ) { [weak self] _ in
            self?.channel.invokeMethod("action", arguments: label)
          })
        button.accessibilityLabel = label
        return button
      }
      item?.leftBarButtonItem = tools.contains("返回") ? action("返回") : nil
      item?.rightBarButtonItems = tools.filter { $0 != "返回" }.map(action)
      nav.setNavigationBarHidden(tools.isEmpty, animated: false)
    }
  }

  /// 非栏位区域由底层 Flutter 响应，包括原生嵌入的玻璃按钮。
  @available(iOS 27.1, *)
  private final class DuoBarLayer: UIView {
    // 系统垂直栏的内部视图不一定是 UIControl，只在系统预留边缘内响应。
    override func point(inside point: CGPoint, with event: UIEvent?) -> Bool {
      let reserved = window?.safeAreaInsets ?? safeAreaInsets
      switch traitCollection.verticalBarEdge {
      case .leading: return point.x < reserved.left
      case .trailing: return point.x >= bounds.width - reserved.right
      default: return false
      }
    }
  }

  /// 在系统重新确定垂直栏方向后通知页面。
  @available(iOS 27.1, *)
  private final class DuoTabs: UITabBarController {
    var layoutChanged: (() -> Void)?
    override func viewDidLayoutSubviews() {
      super.viewDidLayoutSubviews()
      layoutChanged?()
    }
  }
#endif
