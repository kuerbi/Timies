//
//  MeditationCreatorService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation
import RealmSwift

class MeditationCreatorService {
    private var sectionsCopy: [MeditationSection] = []
        
    var meditation: Meditation = Meditation.empty()
    let repository = MeditationRepositoryImpl()
    
    func makeCopyOfSections() {
        sectionsCopy = meditation.sections
    }
    
    func resetSectionsToPreviousState() {
        meditation.sections = sectionsCopy
    }
    
    func saveMeditation() {
        guard meditation.id != "0" else {
            fatalError("Meditation must not be empty")
        }
        
        repository.replaceSections(meditation: meditation, sections: meditation.sections)
        
        // reload meditation TODO: This is maybe not the best solution
        MeditationService.main.meditation = meditation
    }

    func addSection(section: MeditationSection) {
        guard meditation.id != "0" else {
            fatalError("Meditation must not be empty")
        }
        
        meditation.sections.append(section)
    }
}
