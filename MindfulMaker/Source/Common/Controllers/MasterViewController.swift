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
        
        self.overrideUserInterfaceStyle = UIUserInterfaceStyle(safeRawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.interfaceStyle))
        
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: K.Colors.myBlack]
        
        navigationController?.navigationBar.largeTitleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        
        NotificationCenter.default.addObserver(forName: K.Notifications.changeInterfaceNotification, object: nil, queue: nil) { notification in

            let interfaceStyle = notification.userInfo?["interfaceStyle"] as! UIUserInterfaceStyle
            
            self.overrideUserInterfaceStyle = interfaceStyle
        }
    
    }
}
