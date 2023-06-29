//
//  MeditationCreatorService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

class MeditationCreatorService {
    var sections: [MeditationSection] = []
    
    // if this is nil we will create a new Meditation
    var meditationObject: MeditationObject?
    
    var reason: MeditationReason?
    
    init(meditationObject: MeditationObject?) {
        self.meditationObject = meditationObject
        
        // convert to sections
        
        sections = []
        
        if let meditationObject = meditationObject {
            meditationObject.sectionObjects.forEach { sectionObject in
                sections.append(sectionObject.toMeditationSection())
            }
        }
    }
    
    
    func reset() {
        reason = nil
    }
//    
//    func addSection(section: MeditationSectionObject) {
//        sections.append(section)
//    }
}
