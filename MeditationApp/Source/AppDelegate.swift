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
        //MARK: - Authorization
        NotificationManager().requestAuthorization()
        
        do {
            #if DEBUG
            let defaultPath = Realm.Configuration.defaultConfiguration.fileURL?.path
            do {
                try FileManager.default.removeItem(atPath: defaultPath!)
            } catch {
                
            }
            #endif
            
            _ = try Realm()
            fillTestData()
        } catch {
            print("Error initializing new realm, \(error)")
        }
        
        return true
    }
    
    func fillTestData() {
        let realm = try! Realm()
                        
        do {
            try realm.write {
                realm.deleteAll()
            }
        } catch {
            print("Error saving category \(error)")
        }
        
        let meditationA = MeditationObject()
        meditationA.title = "Achtsamkeit"
        meditationA.subtitle = "Silent"
        
        let meditationB = MeditationObject()
        meditationB.title = "Angstlösen"
        meditationB.subtitle = "Nature"
        
        let sectionA = MeditationSectionObject()
        sectionA.duration = 60 * 5
        
        let sectionC = MeditationSectionObject()
        sectionC.type = .sound
        sectionC.soundPath = "boen-300g"
        sectionC.source = .local
        sectionC.duration = 10
        
        let sectionD = MeditationSectionObject()
        sectionD.type = .sound
        sectionD.soundPath = "boen-500g"
        sectionD.source = .local
        sectionD.duration = 15
        
        let sectionE = MeditationSectionObject()
        sectionD.type = .sound
        sectionD.soundPath = "prepare"
        sectionD.source = .local
        sectionD.duration = 15
        
        let sectionB = MeditationSectionObject()
        sectionB.duration = 10

        meditationA.sectionObjects.append(sectionA)
        meditationA.sectionObjects.append(sectionD)
        meditationA.sectionObjects.append(sectionB)
        meditationA.sectionObjects.append(sectionD)
        meditationA.sectionObjects.append(sectionD)
        meditationA.sectionObjects.append(sectionE)
        meditationA.sectionObjects.append(sectionC)

        do {
            try realm.write {
                realm.add(meditationA)
                realm.add(meditationB)
            }
        } catch {
            print("Error saving \(error)")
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

