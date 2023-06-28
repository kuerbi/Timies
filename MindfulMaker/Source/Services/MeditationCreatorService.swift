//
//  MeditationCreatorService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

class MeditationCreatorService {
    var sections: [MeditationSection] = []
    
    var meditationObject: MeditationObject?
    
    init(meditationObject: MeditationObject?) {
        self.meditationObject = meditationObject
    }
    
    var reason: MeditationReason?
    
    func reset() {
        reason = nil
    }
}
