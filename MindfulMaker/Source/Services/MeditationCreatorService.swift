//
//  MeditationCreatorService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation
import RealmSwift

class MeditationCreatorService {
    // We have only ONE MeditationCreatorService in the application. so it's okay to use the singleton pattern here
    static var main = MeditationCreatorService()
    
    private var sectionsCopy: [MeditationSection] = []
        
    var meditation: Meditation = Meditation.empty()
    var copyOfMeditation: Meditation = Meditation.empty()
    
    let repository = MeditationRepositoryImpl()
    
    private init() { }
    
    func delete(section: MeditationSection) {
        print(meditation.sections.count)
        
        meditation.sections.removeAll { s in
            s.id == section.id
        }
        
       // repository.deleteSectionFrom(meditation: meditation, section: section)
        
        print(meditation.sections.count)
    }
    
    func makeCopyOfMeditation() {
        copyOfMeditation = meditation.copy() as! Meditation
    }
    
    func resetMeditation() {
        meditation = copyOfMeditation
    }
    
    func updateMeditation() {
        guard meditation.isNotEmpty() else {
            fatalError("Meditation must not be empty")
        }
        
        repository.replace(meditation: meditation)
    }
    
    func createMeditation() {
        repository.create(meditation: meditation)
    }

    func insertSectionAt(_ section: MeditationSection, at: Int) {
        guard meditation.isNotEmpty() else {
            fatalError("Meditation must not be empty")
        }
        
        meditation.sections.insert(section, at: at)
    }
}
