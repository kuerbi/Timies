//
//  AppDelegate.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.06.23.
//

import UIKit
import RealmSwift
import Swinject
import SwinjectStoryboard
import IQKeyboardManagerSwift
import StoreKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {  
    var container = SwinjectStoryboard.defaultContainer
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
 
        RealmRepository.setVariables()
        RealmRepository.initRealm()
        
        setUserDefaults()
            
        if let realmURL = Realm.Configuration.defaultConfiguration.fileURL {
            print("Realm-Datenbankpfad: \(realmURL.path)")
        }
        
        // KeyboardManager Setup
        let iqKeyboardManager = IQKeyboardManager.shared
        
        iqKeyboardManager.enable = true
        
        // In-App Purchases
        let iap = InAppPurchaseManager.shared
        
        iap.fetchProducts()
        iap.verifyPurchases()
        
        // Preload Audio
        NotificationCenter.default.addObserver(forName: K.Notifications.preloadFiles, object: nil, queue: nil) { notification in
            self.preloadFiles()
        }
        
        if UserDefaults.standard.bool(forKey: K.UserDefaults.preloading) {
            self.preloadFiles()
        }

        return true
    }
    
    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
       
    }
    func applicationWillTerminate(_ application: UIApplication) {
       // Remove the observer.
        SKPaymentQueue.default().remove(InAppPurchaseManager.shared)
    }
    
    private func preloadFiles() {
        print("Preload Audio Files")
        
        let meditationService = container.resolve(MeditationService.self)!
        let meditations = meditationService.repository.getMeditations(isArchived: false)
        
        Task {
            print("start preloading...")
            meditations.forEach { meditation in
                meditation.sections.forEach { section in
                    if let cmd = section.command as? MeditationSectionCommandAudio {
                        cmd.preload()
                    }
                }
            }
            print("finish preloading...")
        }
 

        
    }
    
    private func setUserDefaults() {
        let defaults = UserDefaults.standard
        
        // Default Englisch
        var locale: Locale?
        let preferredLanguages = Locale.preferredLanguages
        
        if let firstLanguage = preferredLanguages.first {
            locale = Locale(identifier: firstLanguage)
        }
        
        let defaultValues: [String: Any] = [
            K.UserDefaults.language: locale?.identifier ?? "en",
            K.UserDefaults.notification: false,
            K.UserDefaults.interfaceStyle: 0,
            K.UserDefaults.firstStart: false,
            K.UserDefaults.releaseNumber: 2,
            K.UserDefaults.timerType: TimerType.total.rawValue,
            K.UserDefaults.mood: 0,
            K.UserDefaults.preloading: true
        ]
        
        defaults.register(defaults: defaultValues)
        
        #if DEBUG
//            UserDefaults.standard.setValue(2, forKey: K.UserDefaults.releaseNumber)
//            UserDefaults.standard.setValue(false, forKey: K.UserDefaults.shareMeditationDialogShown)
        #endif
    }
}

