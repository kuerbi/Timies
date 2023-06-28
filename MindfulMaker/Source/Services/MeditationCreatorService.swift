//
//  MeditationCreatorService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

class MeditationCreatorService {
    var sections: [MeditationSectionObject] = []
    
    // if this is nil we will create a new Meditation
    var meditationObject: MeditationObject?
    
    init(meditationObject: MeditationObject?) {
        self.meditationObject = meditationObject
        
        // convert to sections
        
        sections = []
        
        if let meditationObject = meditationObject {
            meditationObject.sectionObjects.forEach { sectionObject in
                sections.append(sectionObject)
                
                print(sectionObject)
            }
        }
        
        print("COUNT: \(sections.count)")
        print("LSKDJF \(meditationObject?.sectionObjects.count)")
    }
    
    var reason: MeditationReason?
    
    func reset() {
        reason = nil
    }
//    
//    func addSection(section: MeditationSectionObject) {
//        sections.append(section)
//    }
}
