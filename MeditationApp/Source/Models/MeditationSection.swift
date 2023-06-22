//
//  MeditationSession.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

typealias Seconds = Int

enum MeditationSectionType {
    case duration
    case sound
}

class MeditationSection {
    let title: String
    let instruction: String?
    let duration: Seconds
    let soundName: String?
    let type: MeditationSectionType
        
    init(title: String, instruction: String?, duration: Seconds = 0, soundName: String?, type: MeditationSectionType) {
        self.title = title
        self.instruction = instruction
        self.duration = duration
        self.soundName = soundName
        self.type = type
    }
    
    // Creates a Sound Section
    static func soundSection(soundName: String) {
        
    }
    
    static func prepareSection(duration: Int) -> MeditationSection {
        return MeditationSection(title: "Warm Up", instruction: "Take a comfortable position", duration: duration, soundName: "prepare", type: .duration)
    }
    
    static func finalSection() -> MeditationSection {
        return MeditationSection(title: "Finish", instruction: "", soundName: nil, type: .duration)
    }
}
