//
//  AppDelegate.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import UIKit
import RealmSwift

@main
class AppDelegate: UIResponder, UIApplicationDelegate {


    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        
        NotificationManager().requestAuthorization()
        
        do {
            _ = try Realm()
            fillTestData()
        } catch {
            print("Error initialiing new realm, \(error)")
        }
        
        return true
    }
    
    func fillTestData() {
        let realm = try! Realm()
        let meditations = realm.objects(MeditationDTO.self)
        
        let meditationA = MeditationDTO()
        meditationA.title = "Achtsamkeit"
        meditationA.subtitle = "Silent"
        
        let meditationB = MeditationDTO()
        meditationB.title = "Angstlösen"
        meditationB.subtitle = "Nature"
        
        let sectionA = MeditationSectionDTO()
        sectionA.duration = 60.0 * 5
        
        let sectionB = MeditationSectionDTO()
        sectionB.duration = 60.0 * 10
        
        meditationA.meditationSectionsDTO.append(sectionA)
        meditationB.meditationSectionsDTO.append(sectionB)


        do {
            try realm.write {
                realm.deleteAll()
                
                realm.add(meditationA)
                realm.add(meditationB)

            }
        } catch {
            print("Error saving category \(error)")
        }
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
}

