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
    var copyOfMeditation: Meditation = Meditation.empty()
    
    let repository = MeditationRepositoryImpl()
    
    func makeCopyOfMeditation() {
        copyOfMeditation = meditation.copy() as! Meditation
    }
    
    func resetMeditation() {
        meditation = copyOfMeditation
    }
    
    func saveMeditation() {
        guard meditation.isNotEmpty() else {
            fatalError("Meditation must not be empty")
        }
        
        repository.replaceSections(meditation: meditation, sections: meditation.sections)
    }

    func addSection(section: MeditationSection) {
        guard meditation.isNotEmpty() else {
            fatalError("Meditation must not be empty")
        }
        
        meditation.sections.append(section)
    }
}
