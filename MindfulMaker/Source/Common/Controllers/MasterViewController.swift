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
        
        print("1: \(UserDefaults.standard.integer(forKey: K.UserDefaults.releaseNumber))")
        print("2: \(K.releaseNumber)")
        
        // Show WhatsNew one time (if user hadn't see it)
        if UserDefaults.standard.integer(forKey: K.UserDefaults.releaseNumber) < K.releaseNumber {
            let vc = WhatsNewViewController()
            vc.show()
        }
        
        self.overrideUserInterfaceStyle = UIUserInterfaceStyle(safeRawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.interfaceStyle))
        
        NotificationCenter.default.addObserver(forName: K.Notifications.changeInterfaceNotification, object: nil, queue: nil) { notification in

            let interfaceStyle = notification.userInfo?["interfaceStyle"] as! UIUserInterfaceStyle
            
            print("HOOO???")
            
            self.overrideUserInterfaceStyle = interfaceStyle
        }
    }
}
