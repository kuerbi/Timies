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
        
    // if this is nil we will create a new Meditation
    var meditation: Meditation?
    
    let repository = MeditationRepositoryImpl()
    
    var reason: MeditationReason?
    
    init(meditation: Meditation?) {
        self.meditation = meditation
        
        // convert to sections
        sections = []
    
        convertMeditationToSections()
    }
    
    func convertMeditationToSections() {
        guard let meditation else { return }
                
        sections = repository.getAllSections(meditation: meditation)
    }
    
    func makeCopyOfSections() {
        sectionsCopy = []
        
        if let meditation = meditation {
            meditation.sections.forEach { section in
                sectionsCopy.append(section)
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
        // TODO
//        do {
//            try realm.write {
//                // Delete old list
//                if let sectionObjects = meditationObject?.sectionObjects {
//                    realm.delete(sectionObjects)
//                }
//            }
//        } catch {
//
//        }
//
        convertMeditationToSections()
    }
//    
//    func addSection(section: MeditationSectionObject) {
//        sections.append(section)
//    }
}
