//
//  MeditationCreatorService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation
import RealmSwift

class MeditationCreatorService {
    var sections: [MeditationSection] = []
    private var sectionsCopy: [MeditationSection] = []
    
    let realm: Realm
    
    // if this is nil we will create a new Meditation
    var meditationObject: MeditationObject?
    
    var reason: MeditationReason?
    

    init(meditationObject: MeditationObject?) {
        self.meditationObject = meditationObject
        
        // convert to sections
        sections = []
        
        // Init Realm
        do {
            realm = try Realm()
        } catch {
            fatalError("Failed to initialize Realm: \(error)")
        }
        
        convertMeditationObjectSectionsToSections()
    }
    
    func convertMeditationObjectSectionsToSections() {
        sections = []
        
        if let meditationObject = meditationObject {
            meditationObject.sectionObjects.forEach { sectionObject in
                sections.append(sectionObject.toMeditationSection())
            }
        }

    }
    
    func makeCopyOfSections() {
        sectionsCopy = []
        
        if let meditationObject = meditationObject {
            meditationObject.sectionObjects.forEach { sectionObject in
              sectionsCopy.append(sectionObject.toMeditationSection())
            }
        }
    }
    
    func resetSectionsToPreviousState() {
        sections = sectionsCopy
    }
    
    func reset() {
        reason = nil
    }
    
    func saveMeditation() {
        do {
            try realm.write {
                // Delete old list
                if let sectionObjects = meditationObject?.sectionObjects {
                    realm.delete(sectionObjects)
                }
            }
        } catch {
            
        }
        
        convertMeditationObjectSectionsToSections()
    }
//    
//    func addSection(section: MeditationSectionObject) {
//        sections.append(section)
//    }
}
