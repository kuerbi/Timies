//
//  MyTabBarController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit
import IQKeyboardManagerSwift

class MyTabBarController: UITabBarController {
    let settingsService = SettingsService()

    override func viewDidLoad() {
        super.viewDidLoad()

        tabBar.tintColor = K.Colors.tintColor
        overrideUserInterfaceStyle = settingsService.interfaceStyle
        
        NotificationCenter.default.addObserver(forName: K.Notifications.changeInterfaceNotification, object: nil, queue: nil) { notification in

            let interfaceStyle = notification.userInfo?["interfaceStyle"] as! UIUserInterfaceStyle
            
            self.overrideUserInterfaceStyle = interfaceStyle
        }
    }
}
