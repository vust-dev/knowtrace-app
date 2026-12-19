import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if #available(iOS 26.0, *),
      let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "KnowTraceGlassTabs")
    {
      #if compiler(>=6.4)
      if #available(iOS 27.1, *) { _ = DuoNavigation(registrar: registrar) }
      #endif
      _ = GlassTabBarFactory(registrar: registrar)
      registrar.register(
        GlassReadingToolsFactory(messenger: registrar.messenger()),
        withId: "knowtrace/reading-tools")
    }
  }
}
