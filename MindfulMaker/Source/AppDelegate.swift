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
        
//        let sessionRepository = SessionRepositoryImpl()
//        
//        var date = Date.now
//        
//        if sessionRepository.count < 1000 {
//            for i in 1...15000 {
//                sessionRepository.save(
//                    meditationSession:
//                        MeditationSession(
//                            meditationId: "0",
//                            name: "Guter Start",
//                            startDate: date,
//                            endDate: date.addingTimeInterval(60*20),
//                            duration: Seconds(60*20),
//                            mood: Int.random(in: 0...8),
//                            notes: [],
//                            numPaused: 0,
//                            canceled: false,
//                            canceledReason: ""
//                        )
//                )
//                
//                date = date.addDays(-1)
//            }
//        }
        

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
        // TODO: Schöner machen
        let meditationService = container.resolve(MeditationService.self)!
        let meditations = meditationService.repository.getMeditations(isArchived: false)
        
        Task {
            meditations.forEach { meditation in
                meditation.sections.forEach { section in
                    if let cmd = section.command as? MeditationSectionCommandAudio {
                        cmd.preload()
                    }
                }
            }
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
            K.UserDefaults.preloading: true,
            K.UserDefaults.prepareDuration: 5,
        ]
        
        defaults.register(defaults: defaultValues)
    }
}

