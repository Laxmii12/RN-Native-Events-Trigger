import UIKit
import React
import React_RCTAppDelegate
import ReactAppDependencyProvider
import Smartech
import SmartPush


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
    UNUserNotificationCenter.current().delegate = self
    SmartPush.sharedInstance().registerForPushNotificationWithDefaultAuthorizationOptions()
    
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
  
  func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
    SmartPush.sharedInstance().didRegisterForRemoteNotifications(withDeviceToken: deviceToken)
  }

  func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
    SmartPush.sharedInstance().didFailToRegisterForRemoteNotificationsWithError(error)
  }
  //MARK:- UNUserNotificationCenterDelegate Methods
  func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
    SmartPush.sharedInstance().willPresentForegroundNotification(notification)
    completionHandler([.alert, .badge, .sound])
  }
      
  func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
      SmartPush.sharedInstance().didReceive(response)
    }
    
    completionHandler()
  }
  func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
      SmartPush.sharedInstance().didReceiveRemoteNotification(userInfo, withCompletionHandler: completionHandler)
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
}
