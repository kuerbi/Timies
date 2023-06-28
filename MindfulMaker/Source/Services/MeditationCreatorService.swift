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
    
    init(meditationObject: MeditationObject?) {
        self.meditationObject = meditationObject
        
        // convert to sections
        if let meditationObject = meditationObject {
            meditationObject.sectionObjects.forEach { sectionObject in
                sections.append(sectionObject.toMeditationSection())
            }
        }
    }
    
    var reason: MeditationReason?
    
    func reset() {
        reason = nil
    }
    
    func addSection(section: MeditationSection) {
        sections.append(section)
    }
}
