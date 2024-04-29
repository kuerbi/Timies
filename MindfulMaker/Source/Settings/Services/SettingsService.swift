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
        set {
            UserDefaults.standard.set(newValue.rawValue, forKey: K.UserDefaults.interfaceStyle)
            
            NotificationCenter.default.post(name: K.Notifications.changeInterfaceNotification, object: nil, userInfo: ["interfaceStyle": interfaceStyle])
        }
        
        get {
            UIUserInterfaceStyle.init(safeRawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.interfaceStyle))
        }
    }
    
    var preloading: Bool {
        set {
            UserDefaults.standard.setValue(newValue, forKey: K.UserDefaults.preloading)
            
            if newValue {
                NotificationCenter.default.post(name: K.Notifications.preloadFiles, object: nil, userInfo: nil)
            }
        }
        
        get {
            UserDefaults.standard.bool(forKey: K.UserDefaults.preloading)
        }
    }
    
    var beginsDark: Bool {
        set {
            UserDefaults.standard.setValue(newValue, forKey: K.UserDefaults.beginnsDark)
        }
        
        get {
            UserDefaults.standard.bool(forKey: K.UserDefaults.beginnsDark)
        }
    }
    
    var notificationOn: Bool {
        set {
            UserDefaults.standard.setValue(newValue, forKey: K.UserDefaults.notification)
        }
        
        get {
            UserDefaults.standard.bool(forKey: K.UserDefaults.notification)
        }
    }
    
    var language: Locale? {
        didSet {
            guard let language = language else { return }
            
            UserDefaults.standard.setValue(language.identifier, forKey: K.UserDefaults.language)
            
            Bundle.setLanguage(language.identifier)
            let storyboard = UIStoryboard.init(name: "Main", bundle: nil)
            let vc = storyboard.instantiateInitialViewController() as! RootViewController
            
            vc.selectedIndex = 3
            
            UIApplication.shared.keyWindow?.rootViewController = vc
             
            NotificationCenter.default.post(name: K.Notifications.changeLanguageNotification, object: nil, userInfo: ["language": language.identifier])
        }
    }
        
    init() {
        let defaultLangCode = Locale.current.identifier
                
        self.language = Locale(identifier: UserDefaults.standard.string(forKey: K.UserDefaults.language) ?? defaultLangCode)
    }
}
