import Foundation
import UIKit
import Smartech

class NativeViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBlue

        let label = UILabel(frame: view.bounds)
        label.text = "This is a Native Swift Screen"
        label.textAlignment = .center
        label.textColor = .white
        view.addSubview(label)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        let payloadDictionary = [
            "product_id": "1329",
            "product_name": "T-shirt",
            "brand": "Polo"
        ]

      Smartech.sharedInstance().trackEvent("Product_Viewed_Swift", andPayload:payloadDictionary)
            print("Smartech event triggered in viewDidAppear")
        
    }
}
