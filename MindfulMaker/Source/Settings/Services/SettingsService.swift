//
//  SettingsService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 22.12.23.
//

import Foundation
import UIKit

struct SettingsService {
    static var shared = SettingsService()

    var interfaceStyle: UIUserInterfaceStyle {
        didSet {
            UserDefaults.standard.set(interfaceStyle.rawValue, forKey: K.UserDefaults.interfaceStyle)
            if let scene = UIApplication.shared.connectedScenes.first,
                let sceneDelegate = scene.delegate as? SceneDelegate,
                let rootViewController = sceneDelegate.window?.rootViewController {
                rootViewController.overrideUserInterfaceStyle = interfaceStyle
            }
        }
    }
    
    var notificationOn: Bool {
        didSet {
            UserDefaults.standard.setValue(notificationOn, forKey: K.UserDefaults.notification)
            
//            NotificationCenter.default.post(name: K.Notifications.changeNotificationNotification, object: nil, userInfo: ["interfaceStyle": interfaceStyle])
        }
    }
    
    var language: Locale? {
        didSet {
            guard let language = language else { return }
            
            UserDefaults.standard.setValue(language.identifier, forKey: K.UserDefaults.language)
            
            Bundle.setLanguage(language.identifier)
            let storyboard = UIStoryboard.init(name: "Main", bundle: nil)
            let vc = storyboard.instantiateInitialViewController() as! MyTabBarController
            
            vc.selectedIndex = 3
            
            UIApplication.shared.keyWindow?.rootViewController = vc
             
            NotificationCenter.default.post(name: K.Notifications.changeLanguageNotification, object: nil, userInfo: ["language": language.identifier])
        }
    }
        
    init() {
        let defaultLangCode = Locale.current.identifier
        
        self.interfaceStyle = UIUserInterfaceStyle.init(safeRawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.interfaceStyle))
        self.notificationOn = UserDefaults.standard.bool(forKey: K.UserDefaults.notification)
        self.language = Locale(identifier: UserDefaults.standard.string(forKey: K.UserDefaults.language) ?? defaultLangCode)
    }
}
