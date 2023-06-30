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
        
        guard let meditation else { return }
        
        sections = meditation.sections
        
        // TODO: Use the following method when we do BIG-REFACTOR M
        //repository.getAllSectionsFrom(meditation: meditation)
    }
    
    func makeCopyOfSections() {
        guard let meditation else { return }
        sectionsCopy = meditation.sections
    }
    
    func resetSectionsToPreviousState() {
        sections = sectionsCopy
    }
    
    func reset() {
        reason = nil
    }
    
    func saveMeditation() {
        guard let meditation else { return }
        
        
        repository.replaceSections(meditation: meditation, sections: sections)
        
        // reload meditation TODO: This is maybe not the best solution
        MeditationService.main.loadMeditationFrom(selectedMeditation: meditation)
    }
//    
//    func addSection(section: MeditationSectionObject) {
//        sections.append(section)
//    }
}
