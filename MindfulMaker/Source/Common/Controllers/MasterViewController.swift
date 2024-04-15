//
//  MasterViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 10.04.24.
//

import UIKit

class MasterViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Show WhatsNew one time (if user hadn't see it)
        if UserDefaults.standard.integer(forKey: K.UserDefaults.releaseNumber) < K.releaseNumber {
            let vc = AuthorViewController()
            vc.configure(title: "whats_new_title".localized(), body: "whats_new_body".localized())
            vc.show() {
                //UserDefaults.standard.setValue(K.releaseNumber, forKey: K.UserDefaults.releaseNumber)
            }
        }
        
        self.overrideUserInterfaceStyle = UIUserInterfaceStyle(safeRawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.interfaceStyle))
        
        NotificationCenter.default.addObserver(forName: K.Notifications.changeInterfaceNotification, object: nil, queue: nil) { notification in

            let interfaceStyle = notification.userInfo?["interfaceStyle"] as! UIUserInterfaceStyle
                        
            self.overrideUserInterfaceStyle = interfaceStyle
        }
    }
}
