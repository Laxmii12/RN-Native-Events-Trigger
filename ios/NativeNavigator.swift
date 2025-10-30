//
//  NativeNavigator.swift
//  rntestevents
//
//  Created by Laxmee Medli on 26/10/25.
//

import Foundation
import UIKit

@objc(NativeNavigator)
class NativeNavigator: NSObject {

  @objc
  func navigateToNativeScreen() {
    DispatchQueue.main.async {
      // Create your Swift view controller
      let nativeVC = NativeViewController()

      // Get the top-most view controller
      if let rootVC = UIApplication.shared.delegate?.window??.rootViewController {
        // Present the native view controller
        rootVC.present(nativeVC, animated: true, completion: nil)
      }
    }
  }
}
