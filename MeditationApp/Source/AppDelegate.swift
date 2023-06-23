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
            print(defaultPath)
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
        sectionA.type = .duration
        sectionA.duration = 3
        
        let sectionB = MeditationSectionObject()
        sectionB.type = .music
        sectionB.soundPath = "rain"
        sectionB.source = .local
        sectionB.duration = 0
        
        let sectionC = MeditationSectionObject()
        sectionC.type = .sound
        sectionC.soundPath = "boen-300g"
        sectionC.source = .local
        sectionC.duration = 0
        
        let sectionD = MeditationSectionObject()
        sectionD.type = .duration
        sectionD.soundPath = "nilllll"
        sectionD.duration = 120
        
        let sectionE = MeditationSectionObject()
        sectionE.type = .sound
        sectionE.soundPath = "prepare"
        sectionE.source = .local
        sectionE.duration = 0
        
        let sectionF = MeditationSectionObject()
        sectionF.type = .duration
        sectionF.soundPath = "nilllll"
        sectionF.duration = 120
        
        
        
        do {
            try realm.write {
                
                realm.add(meditationA)
                
                meditationA.sectionObjects.append(sectionA)
                meditationA.sectionObjects.append(sectionC)
                meditationA.sectionObjects.append(sectionB)
                meditationA.sectionObjects.append(sectionD)
                meditationA.sectionObjects.append(sectionE)
                meditationA.sectionObjects.append(sectionF)
                
                realm.add(meditationB)
            }
        } catch {
            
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

