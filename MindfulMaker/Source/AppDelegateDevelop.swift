//
//  AppDelegateDevelop.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 03.07.23.
//

import Foundation
import RealmSwift

class Develop {
    static func deleteAll() {
        let realm = try! Realm()
        
        do {
            try realm.write {
                realm.deleteAll()
            }
        } catch {
            print("Error saving category \(error)")
        }
    }
    
    static func fillTestData() {
        #if DEBUG
        let defaultPath = Realm.Configuration.defaultConfiguration.fileURL?.path

        do {
           try FileManager.default.removeItem(atPath: defaultPath!)
        } catch {
           
        }
        #endif
        
        let realm = try! Realm()
    
        let meditationB = MeditationObject()
        meditationB.title = "Release Fear"
        meditationB.subtitle = "Nature"
        
        let sectionPause = MeditationSectionObject()
        sectionPause.type = .pause
        sectionPause.duration = 5
        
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
                for i in 1...4 {
                    let meditationB = MeditationObject()
                    meditationB.title = "Release Fear"
                    meditationB.subtitle = "Nature"
                    
                    meditationB.sectionObjects.append(sectionPause)
                    meditationB.sectionObjects.append(sectionSound)
                    meditationB.sectionObjects.append(sectionDuration)
                    meditationB.sectionObjects.append(sectionPause)

                    realm.add(meditationB)
                }
              
            }
        } catch {
            
        }
    }
}
