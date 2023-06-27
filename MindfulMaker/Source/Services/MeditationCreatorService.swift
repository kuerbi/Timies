//
//  MeditationCreatorService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

class MeditationCreatorService {
    static var main = MeditationCreatorService()
    
    private init() {}
    
    var reason: MeditationReason?
    
    func reset() {
        reason = nil
    }
}
