//
//  AppDelegate.swift
//  MindfulMaker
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
        UNUserNotificationCenter.current().delegate = self
                
        #if DEBUG
        let defaultPath = Realm.Configuration.defaultConfiguration.fileURL?.path
        try! FileManager.default.removeItem(atPath: defaultPath!)
        #endif
    
        do {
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
        
        let meditationB = MeditationObject()
        meditationB.title = "Release Fear"
        meditationB.subtitle = "Nature"
        
        let sectionPrepare = MeditationSectionObject()
        sectionPrepare.type = .timer
        sectionPrepare.duration = 3
        
        let sectionMusic = MeditationSectionObject()
        sectionMusic.type = .music
        sectionMusic.path = "rain"
        sectionMusic.source = .local
        sectionMusic.duration = 0
        
        let sectionSound = MeditationSectionObject()
        sectionSound.type = .sound
        sectionSound.path = "boen-300g"
        sectionSound.source = .local
        sectionSound.duration = 0
        
        let sectionSound2 = MeditationSectionObject()
        sectionSound2.type = .sound
        sectionSound2.path = "boen-500g"
        sectionSound2.source = .local
        sectionSound2.duration = 0
        
        let sectionSound3 = MeditationSectionObject()
        sectionSound3.type = .sound
        sectionSound3.path = "boen-700g"
        sectionSound3.source = .local
        sectionSound3.duration = 0
        
        let sectionDuration = MeditationSectionObject()
        sectionDuration.type = .timer
        sectionDuration.duration = 5
        
        do {
            try realm.write {
                
                for _ in 1...50 {
                    let meditation = MeditationObject()
                    meditation.title = "Mindfullness"
                    meditation.subtitle = "Rain"
                    
                    realm.add(meditation)
                    
                    for _ in 1...10 {
                        meditation.sectionObjects.append(sectionPrepare)
                        meditation.sectionObjects.append(sectionDuration)
                        meditation.sectionObjects.append(sectionSound)
                        meditation.sectionObjects.append(sectionDuration)
                        meditation.sectionObjects.append(sectionSound2)
                        meditation.sectionObjects.append(sectionDuration)
                        meditation.sectionObjects.append(sectionSound2)
                        meditation.sectionObjects.append(sectionSound3)
                        meditation.sectionObjects.append(sectionPrepare)
                        meditation.sectionObjects.append(sectionSound)
                        meditation.sectionObjects.append(sectionMusic)
                        meditation.sectionObjects.append(sectionDuration)
                        meditation.sectionObjects.append(sectionSound3)
                        meditation.sectionObjects.append(sectionDuration)
                        meditation.sectionObjects.append(sectionSound)
                        meditation.sectionObjects.append(sectionDuration)
                        meditation.sectionObjects.append(sectionSound2)
                        meditation.sectionObjects.append(sectionDuration)
                        meditation.sectionObjects.append(sectionSound2)
                        meditation.sectionObjects.append(sectionSound3)
                        meditation.sectionObjects.append(sectionPrepare)
                        meditation.sectionObjects.append(sectionSound)
                        meditation.sectionObjects.append(sectionMusic)
                        meditation.sectionObjects.append(sectionDuration)
                        meditation.sectionObjects.append(sectionSound3)
                        meditation.sectionObjects.append(sectionDuration)
                        meditation.sectionObjects.append(sectionSound)
                    }
                   
    
                }
                
                meditationB.sectionObjects.append(sectionPrepare)
                meditationB.sectionObjects.append(sectionSound)
                meditationB.sectionObjects.append(sectionDuration)


                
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
