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

@main
class AppDelegate: UIResponder, UIApplicationDelegate {  
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        //MARK: - Authorization
        NotificationManager().requestAuthorization()
        UNUserNotificationCenter.current().delegate = self
        
        setUserDefaults()
        
//        DevelopHelpers.resetRealm()
//        DevelopHelpers.createRandomMeditations(num: 30)

    
        if let realmURL = Realm.Configuration.defaultConfiguration.fileURL {
            print("Realm-Datenbankpfad: \(realmURL.path)")
        }
        
        let processInfo = ProcessInfo.processInfo
        let launchArguments = processInfo.arguments
                
        if launchArguments.contains("no-meditations") {
            DevelopHelpers.resetRealm()
        }
        
        if launchArguments.contains("3-meditations") {
            DevelopHelpers.resetRealm()
            DevelopHelpers.createRandomMeditations(num: 30)
        }
        
        // DevelopHelpers.resetRealm()
        // DevelopHelpers.createRandomMeditations(num: 5)
        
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
            K.UserDefaults.interfaceStyle: 0
        ]
        
        defaults.register(defaults: defaultValues)
    }
}

extension AppDelegate: UNUserNotificationCenterDelegate {
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
         // Handle the notification response here
         let notification = response.notification
         // Extract relevant information from the notification and perform the desired action
        
        print("YEAH NOTIFICATION")
        
         // Call the completion handler when you're finished handling the notification
         completionHandler()
     }
}
