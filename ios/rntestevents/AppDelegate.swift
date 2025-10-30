import UIKit
import React
import React_RCTAppDelegate
import ReactAppDependencyProvider
import Smartech

@main
class AppDelegate: UIResponder, UIApplicationDelegate, SmartechDelegate, UNUserNotificationCenterDelegate {
  var window: UIWindow?

  var reactNativeDelegate: ReactNativeDelegate?
  var reactNativeFactory: RCTReactNativeFactory?
  let payloadDictionary = [
                  "product_id" : "1329",
                  "product_name" : "T-shirt",
                  "brand" : "Polo"]


  func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
  ) -> Bool {
    let delegate = ReactNativeDelegate()
    let factory = RCTReactNativeFactory(delegate: delegate)
    delegate.dependencyProvider = RCTAppDependencyProvider()
    Smartech.sharedInstance().initSDK(with: self, withLaunchOptions: launchOptions)
    Smartech.sharedInstance().setDebugLevel(.verbose)
//    UNUserNotificationCenter.current().delegate = self
//    Smartech.sharedInstance().trackEvent("Product Viewed", andPayload:payloadDictionary)



    reactNativeDelegate = delegate
    reactNativeFactory = factory

    window = UIWindow(frame: UIScreen.main.bounds)

    factory.startReactNative(
      withModuleName: "rntestevents",
      in: window,
      launchOptions: launchOptions
    )

    return true
  }
}

class ReactNativeDelegate: RCTDefaultReactNativeFactoryDelegate {
  override func sourceURL(for bridge: RCTBridge) -> URL? {
    self.bundleURL()
  }
  override func bundleURL() -> URL? {
  #if DEBUG
//    let url = RCTBundleURLProvider.sharedSettings().jsBundleURL(forBundleRoot: "index")
    
//    return URL(string: "http://172.16.20.234:8081/index.bundle?platform=ios&dev=true")
    //192.168.0.106

  return URL(string: "http://192.168.0.106:8081/index.bundle?platform=ios&dev=true")
  #else
//    let url = Bundle.main.url(forResource: "main", withExtension: "jsbundle")
//    print("RELEASE bundle URL: \(url?.absoluteString ?? "nil")")
//    return url
    return Bundle.main.url(forResource: "main", withExtension: "jsbundle")

  #endif
  }


//  override func bundleURL() -> URL? {
//#if DEBUG
//    RCTBundleURLProvider.sharedSettings().jsBundleURL(forBundleRoot: "index")
//#else
//    Bundle.main.url(forResource: "main", withExtension: "jsbundle")
//#endif
//  }
}
