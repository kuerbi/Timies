//
//  MeditationSession.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

enum MeditationSectionType {
    case duration
    case sound
}

class MeditationSection {
    typealias Seconds = Int
    
    let name: String
    let duration: Seconds
    let soundUrl: URL?
    let type: MeditationSectionType
    
    private var hasExecuted = false
    
    init(name: String, duration: Seconds = 0, soundUrl: URL? = nil, type: MeditationSectionType) {
        self.name = name
        self.duration = duration
        self.soundUrl = soundUrl
        self.type = type
    }
    
    func executeOnce() {
        if !hasExecuted {
            print("Execute section \(name)")
            hasExecuted = true
        }
    }
    
    func hasNotExecuted() -> Bool {
        return !hasExecuted
    }
}
